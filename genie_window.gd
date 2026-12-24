class_name KoGenieWindow
extends KoWindow

















const FORM_PATH: = "ui_us/co_genie_us"
const TAB_COUNT: = 6
const TAB_ATTACK: = 1
const TAB_SUPPORT: = 3
const TAB_TARGET: = 5


const NOTE_FIRST: = 13741
const NOTE_LAST: = 13750



const OTHER_TICKS: = 7
const RETIRED_OTHER_LINE: = "Use a new Spirit of Genie"


signal settings_changed

signal drop_refused


var settings: Dictionary = KoGenieRules.default_settings()


var accepts: Callable

var hotkey_skill_of: Callable

var bag_skill_of: Callable


var party_applies: Callable


var transform_pick: Callable


var transform_unfit: Callable

var _tab: = TAB_ATTACK


var _in_sight: Array[String] = []
var _target_rows: Array[String] = []


const TARGET_TICKED_COLOR: = Color8(255, 255, 128)
const TARGET_SEEN_COLOR: = Color8(154, 154, 154)

var _groups: Array = []
var _scroll_note: KoUifScrollBar


const SLIDERS: = {
	"recover_percent": ["recover_percent", 0, KoGenieRules.PERCENT_MAX, "%"], 
	"attack_range": ["attack_range", KoGenieRules.RANGE_MIN, KoGenieRules.RANGE_MAX, "M"], 
	"activity_range": ["activity_range", KoGenieRules.RANGE_MIN, KoGenieRules.RANGE_MAX, "M"], 
	"hp_potion_percent": ["hp_potion_percent", 0, KoGenieRules.PERCENT_MAX, "%"], 
	"mp_potion_percent": ["mp_potion_percent", 0, KoGenieRules.PERCENT_MAX, "%"], 
}


const SWITCHES: = {
	"attack": KoGenieRules.SWITCH_ATTACK, 
	"recovery": KoGenieRules.SWITCH_RECOVERY, 
	"hp_potion": KoGenieRules.SWITCH_HP_POTION, 
	"mp_potion": KoGenieRules.SWITCH_MP_POTION, 
	"support": KoGenieRules.SWITCH_SUPPORT, 
	"targets": KoGenieRules.SWITCH_TARGETS, 
	"basic_attack": KoGenieRules.SWITCH_SKILLS_ONLY, 
}

const INVERTED_SWITCHES: Array[String] = ["basic_attack"]



const MOVEMENTS: = {
	"stay": KoGenieRules.MOVEMENT_STAY, 
	"follow": KoGenieRules.MOVEMENT_FOLLOW, 
}

static func create(nation: int) -> KoGenieWindow:
	return KoWindow.make_path(KoGenieWindow, nation, FORM_PATH, "GenieWindow") as KoGenieWindow

func _build_widgets() -> void :
	_connect("btn_close", close)

	for index in TAB_COUNT:
		_connect("btn_tab_%d" % index, select_tab.bind(index))

	for name: String in SWITCHES:
		_connect("btn_%s_on" % name, _set_switch.bind(name, true))
		_connect("btn_%s_off" % name, _set_switch.bind(name, false))
	for name: String in MOVEMENTS:
		_connect("btn_%s_on" % name, _set_movement.bind(name, true))
		_connect("btn_%s_off" % name, _set_movement.bind(name, false))

	for name: String in SLIDERS:
		var bar: = _node("scroll_" + name) as KoUifScrollBar
		if bar != null and bar.track != null:
			var spec: Array = SLIDERS[name]
			bar.line_size = 1
			bar.track.page_size = 10
			bar.track.set_range(int(spec[1]), int(spec[2]))
			bar.position_changed.connect(_on_slider.bind(name))

	for index in KoGenieRules.SUPPORT_SLOTS:
		_connect("btn_party_%d" % index, _toggle_party.bind(index))
	for index in OTHER_TICKS:
		_connect("btn_other_%d" % index, _toggle_other.bind(index))
	_hide_retired_other()
	for index in KoGenieRules.TARGET_SLOTS:
		_connect("btn_target_%d" % index, _toggle_target.bind(index))

	for key: String in ["hp_potion_min", "mp_potion_min"]:
		var edit: = _node("edit_" + key) as LineEdit
		if edit != null:
			edit.max_length = 2
			edit.text_changed.connect(_on_minimum_typed.bind(key))


	_add_group("attack", KoGenieRules.SLOT_ATTACK, "attack_", KoGenieRules.ATTACK_SLOTS, 1)
	_add_group("recover", KoGenieRules.SLOT_RECOVER, "recover_", KoGenieRules.RECOVER_SLOTS, 1)
	_add_group("support", KoGenieRules.SLOT_SUPPORT, "support_", KoGenieRules.SUPPORT_SLOTS, TAB_SUPPORT)
	_add_single("hp_potion", KoGenieRules.SLOT_HP_POTION, 2)
	_add_single("mp_potion", KoGenieRules.SLOT_MP_POTION, 2)

	var note: = _label("str_note")
	_scroll_note = _node("scroll_note") as KoUifScrollBar
	if note != null:
		var lines: = PackedStringArray()
		for text_id in range(NOTE_FIRST, NOTE_LAST + 1):
			lines.append(GameData.text(text_id))
		note.lines_skipped = 0
		note.text = "\n\n".join(lines)
		if _scroll_note != null:
			_scroll_note.follow_lines(note, maxi(1, int(note.size.y / note.get_line_height())))
			_scroll_note.refresh_lines_range()

	select_tab(_tab)
	_refresh()

	visibility_changed.connect( func() -> void :
		if visible:
			_refresh())






static func slot_icon(skill_id: int) -> Texture2D:
	if KoTransformRules.is_disguise_family(skill_id):
		skill_id = KoTransformRules.opener_of(skill_id)
	return GameData.hotkey_icon(skill_id) if skill_id > 0 else null

func _page(index: int) -> Control:
	return _node("page_%d" % index) as Control

func _add_group(key: String, kind: int, prefix: String, count: int, page: int) -> void :
	var parent: = _page(page)
	if parent == null:
		parent = form
	var icons: = KoItemGrid.create_icons_at(parent, KoItemGrid.load_named_areas(form_path, prefix, count))
	_bind_icons(key, icons)
	_groups.append([key, kind, icons, page])

func _add_single(key: String, kind: int, page: int) -> void :
	var parent: = _page(page)
	if parent == null:
		parent = form
	var rects: Array[Rect2] = [KoItemGrid.area_by_id(form_path, key)]
	var icons: = KoItemGrid.create_icons_at(parent, rects)
	_bind_icons(key, icons)
	_groups.append([key, kind, icons, page])

func _bind_icons(key: String, icons: Array[TextureRect]) -> void :
	for index in icons.size():
		var icon: = icons[index] as KoUiIcon
		if icon == null:
			continue
		icon.right_clicked.connect(_clear_slot.bind(key, index))
		icon.drag_data = func() -> Variant:
			return null if _slot_skill(key, index) <= 0 else {"genie": key, "index": index}
		icon.drag_ended.connect( func(accepted: bool) -> void :
			if not accepted:
				_clear_slot(key, index))




func set_settings(value: Dictionary) -> void :
	settings = value
	_refresh()


func shows_targets() -> bool:
	return _tab == TAB_TARGET


func set_targets_in_sight(names: Array[String]) -> void :
	_in_sight = names
	_refresh_targets()

func _slot_skill(key: String, index: int) -> int:
	var value = settings.get(key, 0)
	return int(value[index]) if value is Array else int(value)

func _write_slot(key: String, index: int, skill_id: int) -> void :
	if settings.get(key) is Array:
		settings[key][index] = skill_id
	else:
		settings[key] = skill_id

func _changed() -> void :
	KoGenieRules.sanitize(settings)
	_refresh()
	settings_changed.emit()

func _set_switch(name: String, on: bool) -> void :
	var bit: int = SWITCHES[name]
	if name in INVERTED_SWITCHES:
		on = not on
	var switches: = int(settings["switches"])
	settings["switches"] = (switches | bit) if on else (switches & ~ bit)
	_changed()

func _set_movement(name: String, on: bool) -> void :
	settings["movement"] = KoGenieRules.movement_after(int(settings["movement"]), int(MOVEMENTS[name]), on)
	_changed()



func _party_tick_allowed(index: int) -> bool:
	var skill_id: = _slot_skill("support", index)
	return skill_id <= 0 or not party_applies.is_valid() or bool(party_applies.call(skill_id))


func _party_bit_follow(index: int) -> bool:
	var bit: = 1 << index
	if _party_tick_allowed(index) or (int(settings["support_party"]) & bit) == 0:
		return false
	settings["support_party"] = int(settings["support_party"]) & ~ bit
	return true

func _toggle_party(index: int) -> void :
	if not _party_tick_allowed(index):

		if _party_bit_follow(index):
			_changed()
		else:
			_refresh()
		return
	settings["support_party"] = int(settings["support_party"]) ^ (1 << index)
	_changed()


func _hide_retired_other() -> void :
	for node: Node in UifLoader.find_nodes(form, "btn_other_%d" % OTHER_TICKS):
		(node as CanvasItem).visible = false
	for node: Node in form.find_children("*", "Label", true, false):
		if (node as Label).text.begins_with(RETIRED_OTHER_LINE):
			(node as Label).visible = false

func _toggle_other(index: int) -> void :
	settings["others"] = int(settings["others"]) ^ (1 << index)
	_changed()


func _toggle_target(index: int) -> void :
	if index >= _target_rows.size():
		return
	var result: = KoGenieRules.toggle_target(settings, _target_rows[index])
	if result == KoGenieRules.TOGGLE_ADDED or result == KoGenieRules.TOGGLE_REMOVED:
		_changed()
	else:
		_refresh()

func _on_slider(value: int, name: String) -> void :
	var key: String = SLIDERS[name][0]
	if int(settings[key]) == value:
		return
	settings[key] = value
	_changed()

func _on_minimum_typed(typed: String, key: String) -> void :
	var digits: = ""
	for character in typed:
		if character >= "0" and character <= "9":
			digits += character
	var value: = clampi(int(digits) if digits != "" else 0, 0, KoGenieRules.POTION_MIN_MAX)
	if int(settings[key]) == value and digits == typed:
		return
	settings[key] = value

	if digits != typed:
		var edit: = _node("edit_" + key) as LineEdit
		if edit != null:
			edit.text = digits
			edit.caret_column = digits.length()
	KoGenieRules.sanitize(settings)
	settings_changed.emit()

func _clear_slot(key: String, index: int) -> void :
	if _slot_skill(key, index) <= 0:
		return
	_write_slot(key, index, 0)
	_changed()



func put_transform(index: int, skill_id: int) -> void :
	if index < 0 or index >= KoGenieRules.SUPPORT_SLOTS or skill_id <= 0:
		return
	_write_slot("support", index, skill_id)
	_party_bit_follow(index)
	_changed()



func select_tab(index: int) -> void :
	_tab = clampi(index, 0, TAB_COUNT - 1)
	for page in TAB_COUNT:
		var node: = _page(page)
		if node != null:
			node.visible = page == _tab
		_set_pressed("btn_tab_%d" % page, page == _tab)

func _refresh() -> void :
	if form == null:
		return

	var switches: = int(settings["switches"])
	for name: String in SWITCHES:
		var on: = ((switches & int(SWITCHES[name])) != 0) != (name in INVERTED_SWITCHES)
		_set_pressed("btn_%s_on" % name, on)
		_set_pressed("btn_%s_off" % name, not on)
	for name: String in MOVEMENTS:
		var on: = int(settings["movement"]) == int(MOVEMENTS[name])
		_set_pressed("btn_%s_on" % name, on)
		_set_pressed("btn_%s_off" % name, not on)

	for name: String in SLIDERS:
		var spec: Array = SLIDERS[name]
		var value: = int(settings[spec[0]])
		var bar: = _node("scroll_" + name) as KoUifScrollBar
		if bar != null and bar.track != null and bar.track.current_pos != value:
			bar.set_current_pos(value)
		_set_text("str_" + name, "%d%s" % [value, spec[3]])

	for index in KoGenieRules.SUPPORT_SLOTS:
		_set_pressed("btn_party_%d" % index, (int(settings["support_party"]) & (1 << index)) != 0
			and _party_tick_allowed(index))
	for index in OTHER_TICKS:
		_set_pressed("btn_other_%d" % index, (int(settings["others"]) & (1 << index)) != 0)

	for key: String in ["hp_potion_min", "mp_potion_min"]:
		var edit: = _node("edit_" + key) as LineEdit
		if edit != null and not edit.has_focus():
			edit.text = str(int(settings[key]))

	_refresh_targets()

	for group: Array in _groups:
		var icons: Array[TextureRect] = group[2]
		for index in icons.size():
			if icons[index] == null:
				continue
			var skill_id: = _slot_skill(group[0], index)
			icons[index].texture = slot_icon(skill_id)
			icons[index].visible = icons[index].texture != null
			var entry: = GameData.skill(skill_id) if skill_id > 0 else {}
			icons[index].tooltip_text = str(entry.get("name", ""))

			var unfit: = "" if skill_id <= 0 or not transform_unfit.is_valid() else str(transform_unfit.call(skill_id))
			if icons[index] is KoUiIcon:
				(icons[index] as KoUiIcon).exhausted = unfit != ""
			if unfit != "":
				icons[index].tooltip_text += "\n" + unfit



func _refresh_targets() -> void :
	if form == null:
		return

	_target_rows.clear()
	for name: String in settings["targets"]:
		if not name.is_empty():
			_target_rows.append(name)
	for name in _in_sight:
		if _target_rows.size() >= KoGenieRules.TARGET_SLOTS:
			break
		if KoGenieRules.target_index(settings, name) < 0:
			_target_rows.append(name)

	for index in KoGenieRules.TARGET_SLOTS:
		var shown: = index < _target_rows.size()
		var button: = _node("btn_target_%d" % index) as Control
		if button != null:
			button.visible = shown
		var ticked: = shown and KoGenieRules.target_index(settings, _target_rows[index]) >= 0
		_set_text("str_target_%d" % index, _target_rows[index] if shown else "")
		_set_text_color("str_target_%d" % index, TARGET_TICKED_COLOR if ticked else TARGET_SEEN_COLOR)
		_set_pressed("btn_target_%d" % index, ticked)




func _slot_under_cursor() -> Array:
	var point: = get_global_mouse_position()
	for group: Array in _groups:
		if int(group[3]) != _tab:
			continue
		var icons: Array[TextureRect] = group[2]
		for index in icons.size():

			if icons[index] != null and icons[index].get_global_rect().has_point(point):
				return [group, index]
	return []

func _dragged_skill(data: Dictionary) -> int:
	if data.has("skill_id"):
		return int(data["skill_id"])
	if data.has("hotkey") and hotkey_skill_of.is_valid():
		return int(hotkey_skill_of.call(int(data["hotkey"])))
	if str(data.get("area", "")) == "bag" and bag_skill_of.is_valid():
		return int(bag_skill_of.call(int(data["index"])))
	if data.has("genie"):
		return _slot_skill(str(data["genie"]), int(data["index"]))
	return 0

func _can_drop_data(_at_position: Vector2, data: Variant) -> bool:
	if not (data is Dictionary) or _slot_under_cursor().is_empty():
		return false
	return data.has("skill_id") or data.has("hotkey") or data.has("genie")\
	or str(data.get("area", "")) == "bag"

func _drop_data(_at_position: Vector2, data: Variant) -> void :
	var found: = _slot_under_cursor()
	if found.is_empty():
		return


	if str(data.get("area", "")) == "bag" and data.get("source") is KoInventory:
		(data["source"] as KoInventory).reject_drop()

	var group: Array = found[0]
	var index: int = found[1]
	var skill_id: = _dragged_skill(data)

	if str(group[0]) == "support" and skill_id > 0 and transform_pick.is_valid()\
	and bool(transform_pick.call(index, skill_id)):
		return
	if skill_id <= 0 or not accepts.is_valid() or not accepts.call(int(group[1]), skill_id):
		drop_refused.emit()
		return


	if data.has("genie"):
		_write_slot(str(data["genie"]), int(data["index"]), 0)
	_write_slot(str(group[0]), index, skill_id)
	if str(group[0]) == "support":
		_party_bit_follow(index)
	_changed()

func _ui_key(event: InputEventKey) -> bool:
	if event.keycode == KEY_ESCAPE:
		close()
		return true
	return false
