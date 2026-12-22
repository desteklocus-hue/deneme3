extends Node

# Native Godot istemcisi ile KO_Tracker arasinda telemetri ve komut koprusu.
# Ham payload, yalnizca aktif oyun oturumunda Net.send_raw() yoluna devredilir.

const BRIDGE_URL := "http://127.0.0.1:8766/bridge"
const COMMANDS_URL := "http://127.0.0.1:8766/commands"

# Tracker analyzer'in kullandigi opcode'lar. 66/68 kapsayici paketleri korur.
const TRACKED_OPCODES := [6, 14, 34, 43, 49, 66, 68, 74, 0x23, 0x24, 0x26]

const MAX_QUEUE_RECORDS := 2048
const MAX_QUEUE_BASE64_CHARS := 2 * 1024 * 1024
const MAX_PAYLOAD_BYTES := 64 * 1024

const MAX_BATCH_RECORDS := 32
const MAX_BATCH_BASE64_CHARS := 128 * 1024
const MAX_RETRIES := 2
const COMMAND_POLL_INTERVAL := 0.1

var _http: HTTPRequest
var _commands_http: HTTPRequest
var _result_http: HTTPRequest

var _queue: Array[Dictionary] = []
var _queued_chars := 0
var _in_flight: Array[Dictionary] = []
var _busy := false
var _retry_count := 0
var _retry_wait := 0.0

var _commands_busy := false
var _command_poll_wait := 0.0
var _result_queue: Array[Dictionary] = []
var _result_busy := false
var _result_retry_wait := 0.0
var _result_retry_count := 0
var _result_in_flight: Dictionary = {}
var _pending_automation_settings: Dictionary = {}

var _client_id := ""

var dropped_records := 0


func _ready() -> void:
	_client_id = "godot-" + str(OS.get_process_id())

	_http = HTTPRequest.new()
	_http.use_threads = true
	_http.timeout = 2.0
	_http.body_size_limit = 16 * 1024
	add_child(_http)
	_http.request_completed.connect(_on_request_completed)

	# Komut polling'i telemetri isteğinden ayrı tutulur.
	_commands_http = HTTPRequest.new()
	_commands_http.use_threads = true
	_commands_http.timeout = 3.0
	_commands_http.body_size_limit = 64 * 1024
	add_child(_commands_http)
	_commands_http.request_completed.connect(_on_commands_completed)

	# Komut sonuçları da ayrı HTTPRequest ile gönderilir.
	_result_http = HTTPRequest.new()
	_result_http.use_threads = true
	_result_http.timeout = 3.0
	_result_http.body_size_limit = 16 * 1024
	add_child(_result_http)
	_result_http.request_completed.connect(_on_result_completed)

	# Her Godot sureci Tracker'da kendi oturumunu acsin.
	_result_queue.append({
		"type": "client_hello",
		"client_id": _client_id,
		"name": "Godot " + str(OS.get_process_id()),
		"metadata": {"process_id": OS.get_process_id()}
	})


# Net tarafindan cagrilir. Orijinal oyun payload'ini degistirmez.
func observe_payload(direction: String, payload: PackedByteArray) -> void:
	if payload.is_empty():
		return
	if direction != "GELEN" and direction != "GIDEN":
		return
	# Analyzer'in tanimadigi paketleri base64 ve HTTP kuyruguna alma.
	if not TRACKED_OPCODES.has(int(payload[0])):
		return
	if payload.size() > MAX_PAYLOAD_BYTES:
		dropped_records += 1
		return

	var encoded := Marshalls.raw_to_base64(payload)
	var record := {
		"direction": direction,
		"payload_base64": encoded,
		"timestamp": Time.get_datetime_string_from_system(true)
	}
	var chars := encoded.length()
	if chars > MAX_QUEUE_BASE64_CHARS:
		dropped_records += 1
		return

	while not _queue.is_empty() and (
		_queue.size() >= MAX_QUEUE_RECORDS
		or _queued_chars + chars > MAX_QUEUE_BASE64_CHARS
	):
		var dropped: Dictionary = _queue.pop_front()
		_queued_chars -= String(dropped.get("payload_base64", "")).length()
		dropped_records += 1

	_queue.append(record)
	_queued_chars += chars


func _process(delta: float) -> void:
	# Komut polling'i ve sonuç gönderimi snapshot/state aktarimindan bagimsizdir.
	_tick_command_bridge(delta)
	_try_apply_pending_automation_settings()

	if _retry_wait > 0.0:
		_retry_wait = maxf(0.0, _retry_wait - delta)
		return
	if _busy or _queue.is_empty():
		return
	_send_batch()


func _try_apply_pending_automation_settings() -> void:
	if _pending_automation_settings.is_empty():
		return
	var scene := get_tree().current_scene
	if scene == null or scene.scene_file_path != "res://scenes/ingame/ingame.tscn":
		return
	if not scene.has_method("tracker_set_automation") or not scene.has_method("tracker_set_support_automation"):
		return
	var payload := _pending_automation_settings
	var mode := str(payload.get("mode", "pve"))
	if mode != "pve" and mode != "pvp":
		mode = "pve"
	var target_names: Variant = payload.get("target_names", [])
	var attack_skills: Variant = payload.get("attack_skills", [])
	var timed_skills: Variant = payload.get("timed_skills", [])
	var party_settings: Variant = payload.get("party_settings", {})
	var survival_settings: Variant = payload.get("survival_settings", {})
	if not target_names is Array or not attack_skills is Array or not timed_skills is Array:
		_pending_automation_settings.clear()
		push_warning("KO_Tracker bekleyen otomasyon ayarlari gecersiz hedef/beceri listesi.")
		return
	if not party_settings is Dictionary or not survival_settings is Dictionary:
		_pending_automation_settings.clear()
		push_warning("KO_Tracker bekleyen destek ayarlari gecersiz.")
		return
	var combat_result: Variant = scene.call(
		"tracker_set_automation",
		bool(payload.get("enabled", false)),
		bool(payload.get("stay_in_place", false)),
		mode,
		clampi(int(payload.get("attack_distance", 50)), 0, 999999),
		target_names,
		attack_skills,
		timed_skills,
		clampi(int(payload.get("attack_skill_interval_ms", 800)), 100, 5000),
		bool(payload.get("area_enabled", false)),
		float(payload.get("area_x", 0.0)),
		float(payload.get("area_z", 0.0)),
		bool(payload.get("timed_skills_enabled", false)),
		bool(payload.get("r_attack", false)),
		bool(payload.get("follow_leader", false))
	)
	if not combat_result is Dictionary:
		return
	var support_result: Variant = scene.call("tracker_set_support_automation", party_settings, survival_settings)
	if not support_result is Dictionary:
		return
	_pending_automation_settings.clear()


func _bridge_headers() -> PackedStringArray:
	var headers := PackedStringArray(["Content-Type: application/json"])
	var token := OS.get_environment("KO_BRIDGE_TOKEN")
	if not token.is_empty():
		headers.append("X-KO-Token: " + token)
	return headers


func _tick_command_bridge(delta: float) -> void:
	if _result_retry_wait > 0.0:
		_result_retry_wait = maxf(0.0, _result_retry_wait - delta)
	if _command_poll_wait > 0.0:
		_command_poll_wait = maxf(0.0, _command_poll_wait - delta)
	elif not _commands_busy:
		_poll_commands()

	if not _result_busy and not _result_queue.is_empty() and _result_retry_wait <= 0.0:
		_send_next_command_result()


func _poll_commands() -> void:
	_commands_busy = true
	_command_poll_wait = COMMAND_POLL_INTERVAL
	var error := _commands_http.request(
		COMMANDS_URL + "?client_id=" + _client_id,
		_bridge_headers(),
		HTTPClient.METHOD_GET
	)
	if error != OK:
		_commands_busy = false
		push_warning("KO_Tracker komut polling baslatilamadi: %s" % error)


func _on_commands_completed(
	result: int,
	response_code: int,
	_headers: PackedStringArray,
	body: PackedByteArray
) -> void:
	_commands_busy = false
	if result != HTTPRequest.RESULT_SUCCESS or response_code < 200 or response_code >= 300:
		push_warning("KO_Tracker /commands hatasi. HTTP=%s result=%s" % [response_code, result])
		return

	var parsed: Variant = JSON.parse_string(body.get_string_from_utf8())
	if not parsed is Dictionary:
		push_warning("KO_Tracker /commands gecersiz JSON dondu.")
		return

	var commands: Variant = parsed.get("commands", [])
	if not commands is Array:
		push_warning("KO_Tracker /commands yanitinda commands dizisi yok.")
		return

	for item in commands:
		if not item is Dictionary:
			continue
		var command: Dictionary = item
		var command_id := str(command.get("id", ""))
		if command_id.is_empty():
			continue

		var command_type := str(command.get("type", ""))
		var success := false
		var detail := ""
		var details: Dictionary = {}

		if command_type == "bridge_ping":
			success = true
			detail = "Godot native bridge ping alindi."
		elif command_type == "automation_settings":
			var payload: Variant = command.get("payload", {})
			if not payload is Dictionary:
				detail = "Gecersiz automation_settings payload."
			else:
				var enabled := bool(payload.get("enabled", false))
				var stay_in_place := bool(payload.get("stay_in_place", false))
				var mode := str(payload.get("mode", "pve"))
				var attack_distance := clampi(int(payload.get("attack_distance", 50)), 0, 999999)
				var target_names: Variant = payload.get("target_names", [])
				var attack_skills: Variant = payload.get("attack_skills", [])
				var timed_skills: Variant = payload.get("timed_skills", [])
				var attack_skill_interval_ms := clampi(int(payload.get("attack_skill_interval_ms", 800)), 100, 5000)
				var area_enabled := bool(payload.get("area_enabled", false))
				var area_x := float(payload.get("area_x", 0.0))
				var area_z := float(payload.get("area_z", 0.0))
				var timed_skills_enabled := bool(payload.get("timed_skills_enabled", false))
				var r_attack := bool(payload.get("r_attack", false))
				var follow_leader := bool(payload.get("follow_leader", false))
				if mode != "pve" and mode != "pvp":
					mode = "pve"
				if not target_names is Array or not attack_skills is Array or not timed_skills is Array:
					detail = "Gecersiz hedef veya beceri listesi."
				else:
					var scene := get_tree().current_scene
					if scene == null or scene.scene_file_path != "res://scenes/ingame/ingame.tscn":
						_pending_automation_settings = payload.duplicate(true)
						success = true
						details = {"pending_until_ingame": true}
						detail = "Otomasyon ayarlari kaydedildi; InGame sahnesi acilinca uygulanacak."
					elif not scene.has_method("tracker_set_automation"):
						detail = "tracker_set_automation metodu bulunamadi."
					else:
						var settings_result: Variant = scene.call(
							"tracker_set_automation", enabled, stay_in_place, mode,
							attack_distance, target_names, attack_skills, timed_skills,
							attack_skill_interval_ms, area_enabled, area_x, area_z,
							timed_skills_enabled, r_attack,
							follow_leader
						)
						if settings_result is Dictionary:
							var party_settings: Variant = payload.get("party_settings", {})
							var survival_settings: Variant = payload.get("survival_settings", {})
							if not party_settings is Dictionary or not survival_settings is Dictionary:
								detail = "Parti veya survival otomasyon ayarlari gecersiz."
							elif not scene.has_method("tracker_set_support_automation"):
								detail = "tracker_set_support_automation metodu bulunamadi."
							else:
								var support_result: Variant = scene.call("tracker_set_support_automation", party_settings, survival_settings)
								if support_result is Dictionary:
									_pending_automation_settings.clear()
									details = settings_result
									details["support"] = support_result
									success = true
									detail = "%s ve yerel destek otomasyon ayarlari uygulandi." % mode.to_upper()
								else:
									detail = "Yerel destek otomasyon ayarlari uygulanamadi."
						else:
							detail = "Otomasyon ayarlari gecersiz sonuc dondurmedi."
		elif command_type == "area_anchor_current":
			var scene := get_tree().current_scene
			if scene == null or scene.scene_file_path != "res://scenes/ingame/ingame.tscn":
				detail = "InGame sahnesi aktif degil."
			elif not scene.has_method("tracker_set_area_anchor_current"):
				detail = "tracker_set_area_anchor_current metodu bulunamadi."
			else:
				var anchor_result: Variant = scene.call("tracker_set_area_anchor_current")
				if anchor_result is Dictionary:
					details = anchor_result
					success = bool(anchor_result.get("valid", false))
					detail = "Alan merkezi istemcinin guncel konumuna ayarlandi." if success else str(anchor_result.get("reason", "Karakter konumu kullanilamiyor."))
				else:
					detail = "Alan merkezi sonucu gecersiz."
		elif command_type == "target_catalog":
			var payload: Variant = command.get("payload", {})
			if not payload is Dictionary:
				detail = "Gecersiz target_catalog payload."
			else:
				var mode := str(payload.get("mode", ""))
				if mode != "npc" and mode != "player" and mode != "current":
					detail = "Gecersiz hedef listeleme modu."
				else:
					var scene := get_tree().current_scene
					if scene == null or scene.scene_file_path != "res://scenes/ingame/ingame.tscn":
						detail = "InGame sahnesi aktif degil."
					elif not scene.has_method("tracker_target_catalog"):
						detail = "tracker_target_catalog metodu bulunamadi."
					else:
						var catalog_result: Variant = scene.call("tracker_target_catalog", mode)
						if catalog_result is Dictionary:
							details = catalog_result
							success = true
							detail = "Hedef isim listesi alindi."
						else:
							detail = "Hedef isim listesi gecersiz sonuc dondurdu."
		elif command_type == "stage3_use":
			var payload: Variant = command.get("payload", {})
			if not payload is Dictionary:
				detail = "Gecersiz stage3_use payload."
			else:
				var skill_id := int(payload.get("skill_id", 0))
				var target_id := int(payload.get("target_id", -1))
				var scene := get_tree().current_scene
				if scene == null or scene.scene_file_path != "res://scenes/ingame/ingame.tscn":
					detail = "InGame sahnesi aktif degil."
				elif not scene.has_method("tracker_send_stage3"):
					detail = "tracker_send_stage3 metodu bulunamadi."
				else:
					var stage3_result: Variant = scene.call("tracker_send_stage3", skill_id, target_id)
					if stage3_result is Dictionary:
						details = stage3_result
						success = bool(stage3_result.get("accepted", false))
						detail = str(stage3_result.get("reason", "Stage 3 istegi tamamlandi."))
					else:
						detail = "Stage 3 istegi gecersiz sonuc dondurdu."
		elif command_type == "skill_use":
			var payload: Variant = command.get("payload", {})
			if not payload is Dictionary:
				detail = "Gecersiz skill_use payload."
			else:
				var skill_id := int(payload.get("skill_id", 0))
				var target_id := int(payload.get("target_id", -1))
				var scene := get_tree().current_scene
				if scene == null or scene.scene_file_path != "res://scenes/ingame/ingame.tscn":
					detail = "InGame sahnesi aktif degil."
				elif not scene.has_method("tracker_use_skill"):
					detail = "tracker_use_skill metodu bulunamadi."
				else:
					var skill_result: Variant = scene.call("tracker_use_skill", skill_id, target_id)
					if skill_result is Dictionary:
						details = skill_result
						success = bool(skill_result.get("accepted", false))
						detail = str(skill_result.get("reason", "Beceri eylemi kuyruga alindi."))
					else:
						detail = "Beceri kuyruk istegi gecersiz sonuc dondurdu."
		elif command_type == "tracker_use_item":
			var payload: Variant = command.get("payload", {})
			if not payload is Dictionary:
				detail = "Gecersiz tracker_use_item payload."
			else:
				var item_id := int(payload.get("item_id", 0))
				var scene := get_tree().current_scene
				if scene == null or scene.scene_file_path != "res://scenes/ingame/ingame.tscn":
					detail = "InGame sahnesi aktif degil."
				elif not scene.has_method("tracker_use_item"):
					detail = "tracker_use_item metodu bulunamadi."
				else:
					var item_result: Variant = scene.call("tracker_use_item", item_id)
					if item_result is Dictionary:
						details = item_result
						success = bool(item_result.get("accepted", false))
						detail = str(item_result.get("reason", "Esya kullanma istegi islendi."))
					else:
						detail = "Esya kullanma istegi gecersiz sonuc dondurdu."
		elif command_type == "raw_packet":
			var payload: Variant = command.get("payload", {})
			if not payload is Dictionary:
				detail = "Gecersiz raw_packet payload."
			else:
				var payload_base64 := str(payload.get("payload_base64", ""))
				var max_base64_chars := int(ceil(float(MAX_PAYLOAD_BYTES) / 3.0)) * 4
				if payload_base64.is_empty():
					detail = "payload_base64 bos."
				elif payload_base64.length() > max_base64_chars:
					detail = "Ham payload boyut sinirini asiyor."
				else:
					var raw_payload: PackedByteArray = Marshalls.base64_to_raw(payload_base64)
					if raw_payload.is_empty():
						detail = "Base64 verisi cozumlenemedi veya bos payload."
					elif raw_payload.size() > MAX_PAYLOAD_BYTES:
						detail = "Ham payload 64 KB sinirini asiyor."
					elif Marshalls.raw_to_base64(raw_payload) != payload_base64:
						detail = "Base64 bicimi gecersiz veya canonical degil."
					elif not Net.has_method("send_raw"):
						detail = "Net.send_raw metodu bulunamadi."
					elif Net.send_raw(raw_payload):
						success = true
						detail = "Ham payload aktif oyun oturumunun Net/KoConnection yoluna verildi."
						details = {"bytes": raw_payload.size(), "opcode": int(raw_payload[0])}
					else:
						detail = "Ham payload gonderilmedi: aktif oyun baglantisi hazir degil."

		elif command_type == "loot_action":
			var payload: Variant = command.get("payload", {})
			if not payload is Dictionary:
				detail = "Gecersiz loot_action payload."
			else:
				var action := str(payload.get("action", ""))
				var bundle_id := int(payload.get("bundle_id", 0))
				var mob_id := int(payload.get("mob_id", 0))
				var item_id := int(payload.get("item_id", 0))
				var slot := int(payload.get("slot", -1))
				var allow_approach := bool(payload.get("allow_approach", true))
				var scene := get_tree().current_scene
				if scene == null or scene.scene_file_path != "res://scenes/ingame/ingame.tscn":
					detail = "InGame sahnesi aktif degil."
				elif not scene.has_method("tracker_loot_action"):
					detail = "tracker_loot_action metodu bulunamadi."
				else:
					var loot_result: Variant = scene.call(
						"tracker_loot_action", action, bundle_id, mob_id, item_id, slot,
						allow_approach
					)
					if loot_result is Dictionary:
						details = loot_result
						success = bool(loot_result.get("accepted", false))
						detail = str(loot_result.get("reason", "Loot eylemi istemciye devredildi."))
					else:
						detail = "Loot eylemi gecersiz sonuc dondurdu."

		else:
			detail = "Desteklenmeyen komut; calistirilmadi: " + command_type

		var result_message := {
			"type": "command_result",
			"client_id": _client_id,
			"command_id": command_id,
			"command_type": command_type,
			"success": success,
			"message": detail,
			"details": details
		}
		_result_queue.append(result_message)



func _send_next_command_result() -> void:
	if _result_queue.is_empty():
		return
	_result_in_flight = _result_queue.pop_front()
	var body := JSON.stringify(_result_in_flight)
	_result_busy = true
	var error := _result_http.request(
		BRIDGE_URL,
		_bridge_headers(),
		HTTPClient.METHOD_POST,
		body
	)
	if error != OK:
		_result_busy = false
		_retry_command_result()


func _on_result_completed(
	result: int,
	response_code: int,
	_headers: PackedStringArray,
	_body: PackedByteArray
) -> void:
	_result_busy = false
	if result == HTTPRequest.RESULT_SUCCESS and response_code >= 200 and response_code < 300:
		_result_in_flight.clear()
		_result_retry_count = 0
		_result_retry_wait = 0.0
		return
	_retry_command_result()


func _retry_command_result() -> void:
	if _result_retry_count < MAX_RETRIES:
		_result_retry_count += 1
		_result_retry_wait = minf(2.0, 0.25 * pow(2.0, float(_result_retry_count - 1)))
		if not _result_in_flight.is_empty():
			_result_queue.push_front(_result_in_flight)
	else:
		push_warning("KO_Tracker komut sonucu gonderilemedi; command_id=%s" % str(_result_in_flight.get("command_id", "")))
	_result_in_flight.clear()
	_result_retry_count = 0 if _result_queue.is_empty() else _result_retry_count


func _send_batch() -> void:
	_in_flight.clear()
	var batch_chars := 0
	while not _queue.is_empty() and _in_flight.size() < MAX_BATCH_RECORDS:
		var next: Dictionary = _queue[0]
		var next_chars := String(next.get("payload_base64", "")).length()
		if not _in_flight.is_empty() and batch_chars + next_chars > MAX_BATCH_BASE64_CHARS:
			break
		var record: Dictionary = _queue.pop_front()
		_queued_chars -= String(record.get("payload_base64", "")).length()
		_in_flight.append(record)
		batch_chars += next_chars

	if _in_flight.is_empty():
		return
	var message := {
		"type": "native_telemetry",
		"client_id": _client_id,
		"source": "godot_native",
		"records": _in_flight
	}
	_busy = true
	var error := _http.request(
		BRIDGE_URL,
		_bridge_headers(),
		HTTPClient.METHOD_POST,
		JSON.stringify(message)
	)
	if error != OK:
		_busy = false
		_handle_failure()


func _on_request_completed(
	result: int,
	response_code: int,
	_headers: PackedStringArray,
	_body: PackedByteArray
) -> void:
	_busy = false
	if result == HTTPRequest.RESULT_SUCCESS and response_code >= 200 and response_code < 300:
		_in_flight.clear()
		_retry_count = 0
		_retry_wait = 0.0
		return
	_handle_failure()


func _handle_failure() -> void:
	if _retry_count < MAX_RETRIES:
		_retry_count += 1
		_retry_wait = minf(2.0, 0.25 * pow(2.0, float(_retry_count - 1)))
		for index in range(_in_flight.size() - 1, -1, -1):
			var record: Dictionary = _in_flight[index]
			var chars := String(record.get("payload_base64", "")).length()
			while not _queue.is_empty() and (
				_queue.size() >= MAX_QUEUE_RECORDS
				or _queued_chars + chars > MAX_QUEUE_BASE64_CHARS
			):
				var dropped: Dictionary = _queue.pop_back()
				_queued_chars -= String(dropped.get("payload_base64", "")).length()
				dropped_records += 1
			if _queue.size() < MAX_QUEUE_RECORDS and _queued_chars + chars <= MAX_QUEUE_BASE64_CHARS:
				_queue.push_front(record)
				_queued_chars += chars
			else:
				dropped_records += 1
	else:
		dropped_records += _in_flight.size()
	_in_flight.clear()
	_retry_count = 0
