extends Node





signal login_connected()

signal game_connected(server_version: int)




signal connection_failed(failed_target: Target, code: int)
signal disconnected()

signal packet(opcode: int, reader: PacketReader)

enum Target{NONE, LOGIN, GAME}

var target: Target = Target.NONE




const CONNECT_TIMEOUT: = 20.0

var _conn: = KoConnection.new()
var _connecting: = false
var _connect_elapsed: = 0.0

# Son ag paketlerinin yalnizca opcode/boyut/zaman metaverisini tutar.
var _net_trace: Array[Dictionary] = []
const NET_TRACE_LIMIT: = 24

func _trace_net(direction: String, payload: PackedByteArray) -> void:
	if payload.is_empty():
		return
	_net_trace.append({"ms": Time.get_ticks_msec(), "dir": direction, "opcode": int(payload[0]), "bytes": payload.size()})
	while _net_trace.size() > NET_TRACE_LIMIT:
		_net_trace.pop_front()

func connect_to_login(host: String = "") -> void :
	_start_connection(Target.LOGIN, host if host != "" else Settings.server_host, 
		Settings.LOGIN_PORT)

func connect_to_game(host: String, port: int = Settings.GAME_PORT) -> void :
	_start_connection(Target.GAME, host, port)

func disconnect_now() -> void :
	print("NET_CLOSE_LOCAL target=", target, " status=", _conn.status(), " stall_ms=", _conn.stall_ms(), " lost=", _conn.lost(), " trace=", _net_trace)
	_connecting = false
	target = Target.NONE
	_conn.close()

func send(writer: PacketWriter) -> void :
	_trace_net("OUT", writer.data)
	TrackerBridge.observe_payload("GIDEN", writer.data.duplicate())
	_conn.send_payload(writer.data)

# KO_Tracker'dan gelen tam ham oyun payload'ini mevcut KoConnection yoluna verir.
# Sifreleme, sayaç, CRC ve tasima islemleri KoConnection tarafinda kalir.
func send_raw(payload: PackedByteArray) -> bool:
	if payload.is_empty() or payload.size() > 64 * 1024:
		return false
	if target != Target.GAME or _connecting:
		return false
	if _conn.status() != KoConnection.Status.CONNECTED:
		return false
	_trace_net("OUT_RAW", payload)
	TrackerBridge.observe_payload("GIDEN", payload.duplicate())
	_conn.send_payload(payload)
	return true



func link_stall_ms() -> int:
	return _conn.stall_ms()



func link_lost() -> bool:
	return _conn.lost()




func kick_existing_session(host: String, port: int, account: String) -> bool:
	var conn: = KoConnection.new()
	if conn.connect_to_host(host, port) != OK:
		return false

	var deadline: = Time.get_ticks_msec() + 3000
	while Time.get_ticks_msec() < deadline:
		conn.poll()
		var status: = conn.status()

		if status == KoConnection.Status.CONNECTED:
			var writer: = PacketWriter.new(Op.WIZ_KICKOUT)
			writer.text2(account)
			conn.send_payload(writer.data)


			await get_tree().create_timer(0.3).timeout
			conn.close()
			return true

		if status == KoConnection.Status.ERROR or status == KoConnection.Status.NONE:
			break

		await get_tree().process_frame

	conn.close()
	return false

func _start_connection(new_target: Target, host: String, port: int) -> void :
	_conn.close()
	target = new_target

	var error: = _conn.connect_to_host(host, port)
	if error != OK:
		target = Target.NONE
		connection_failed.emit(new_target, error)
		return

	_connecting = true
	_connect_elapsed = 0.0


var lag_base_ms: = 0
var lag_jitter_ms: = 0


var lag_stall_period_ms: = 0
var lag_stall_ms: = 0
var _lag_queue: Array = []
var _lag_release: = 0

var _lag_bytes: = 0







const BACKLOG_BYTES: = 32 * 1024
const DISPATCH_BUDGET_USEC: = 8000

func _process(delta: float) -> void :
	if target == Target.NONE:
		return

	if _connecting:
		_poll_connecting(delta)
		return





	var perf_start: = Time.get_ticks_usec() if KoPerfMonitor.on else 0
	_conn.poll()
	if perf_start != 0: KoPerfMonitor.net_done(KoPerfMonitor.NET_POLL_SECTION, perf_start)



	var budget_end: = 0
	if _conn.pending_bytes() + _lag_bytes > BACKLOG_BYTES:
		budget_end = Time.get_ticks_usec() + DISPATCH_BUDGET_USEC
	if lag_base_ms > 0 or lag_jitter_ms > 0 or lag_stall_ms > 0:
		var now: = Time.get_ticks_msec()
		while _conn.has_payload():
			var arrival: = now + lag_base_ms + (randi() % (lag_jitter_ms + 1))
			if lag_stall_ms > 0 and lag_stall_period_ms > 0 and arrival % lag_stall_period_ms < lag_stall_ms:
				arrival += lag_stall_ms - arrival % lag_stall_period_ms
			_lag_release = maxi(_lag_release, arrival)
			var delayed: = _conn.pop_payload()
			_lag_bytes += delayed.size()
			_lag_queue.append([_lag_release, delayed])
		while not _lag_queue.is_empty() and int(_lag_queue[0][0]) <= now:
			var released: PackedByteArray = _lag_queue.pop_front()[1]
			_lag_bytes -= released.size()
			_dispatch(released)
			if target == Target.NONE or _connecting:
				return
			if budget_end != 0 and Time.get_ticks_usec() >= budget_end:
				return
	while _conn.has_payload():
		_dispatch(_conn.pop_payload())

		if target == Target.NONE or _connecting:
			return

		if budget_end != 0 and Time.get_ticks_usec() >= budget_end:
			return

	if _conn.status() != KoConnection.Status.CONNECTED:
		print("NET_DISCONNECTED target=", target, " status=", _conn.status(), " stall_ms=", _conn.stall_ms(), " lost=", _conn.lost(), " pending=", _conn.pending_bytes(), " trace=", _net_trace)
		target = Target.NONE
		disconnected.emit()

func _poll_connecting(delta: float) -> void :
	_conn.poll()
	match _conn.status():
		KoConnection.Status.CONNECTED:
			_connecting = false
			if target == Target.GAME:


				send(PacketWriter.new(Op.WIZ_VERSION_CHECK))
			else:
				login_connected.emit()
		KoConnection.Status.ERROR, KoConnection.Status.NONE:
			var refused: = target
			_connecting = false
			target = Target.NONE
			_conn.close()
			connection_failed.emit(refused, ERR_CANT_CONNECT)
		_:
			_connect_elapsed += delta
			if _connect_elapsed >= CONNECT_TIMEOUT:
				var timed_out: = target
				_connecting = false
				target = Target.NONE
				_conn.close()
				connection_failed.emit(timed_out, ERR_TIMEOUT)

func _dispatch(payload: PackedByteArray) -> void :
	if payload.is_empty():
		return
	_trace_net("IN", payload)

	var opcode: = payload[0]
	if opcode != Op.WIZ_COMPRESS_PACKET and opcode != Op.WIZ_CONTINOUS_PACKET and opcode != Op.WIZ_VERSION_CHECK:
		TrackerBridge.observe_payload("GELEN", payload.duplicate())
	var reader: = PacketReader.new(payload, 1)

	match opcode:
		Op.WIZ_COMPRESS_PACKET:
			_unpack_compressed(reader)
		Op.WIZ_CONTINOUS_PACKET:
			_unpack_batch(reader)
		Op.WIZ_VERSION_CHECK:
			_on_version_check(reader)
		_:
			var perf_start: = Time.get_ticks_usec() if KoPerfMonitor.on else 0
			packet.emit(opcode, reader)
			if perf_start != 0: KoPerfMonitor.net_done(KoPerfMonitor.packet_section(opcode), perf_start)


func _unpack_compressed(reader: PacketReader) -> void :


	var compressed_size: = reader.u16()
	var original_size: = reader.u16()
	reader.u32()
	var inflated: = Lzf.decompress(reader.bytes(compressed_size), original_size)
	if inflated.is_empty():
		push_error("Net: LZF acilamadi")
		return
	_dispatch(inflated)





func _unpack_batch(reader: PacketReader) -> void :
	var total: = reader.u16()
	while reader.pos < total:
		var sub_size: = reader.u16()
		if sub_size <= 0 or sub_size >= total or reader.pos + sub_size > reader.data.size():
			push_error("Net: yigin paketi bozuk (altUzunluk=%d)" % sub_size)
			return
		_dispatch(reader.bytes(sub_size))



func _on_version_check(reader: PacketReader) -> void :
	var server_version: = reader.i16()
	var public_key: = reader.i64()
	_conn.enable_crypto(public_key)
	game_connected.emit(server_version)
