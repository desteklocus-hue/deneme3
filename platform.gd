extends Node






func is_web() -> bool:
	return OS.has_feature("web")








func _js(code: String) -> Variant:
	var start: = Time.get_ticks_usec() if KoPerfMonitor.on else 0
	var result: Variant = JavaScriptBridge.eval(code)
	_js_counted(start, code)
	return result


var _js_logged: bool = watches_memory()



func _js_counted(start: int, label: String) -> void :
	if start != 0:
		KoPerfMonitor.js_calls += 1
		KoPerfMonitor.js_usec += Time.get_ticks_usec() - start
	if _js_logged:
		KoMemoryLog.count_js(label)








func web_policy_active() -> bool:
	return is_web() or web_policy_forced()








func sleeps_unseen_characters() -> bool:
	return web_policy_active()


const SLEEP_SYNC_INTERVAL: = 0.2







func merges_character_parts() -> bool:
	return web_policy_active() and not OS.get_cmdline_user_args().has("--no-merge")






const WEB_ANIMATION_FULL_RANGE: = 50.0
const WEB_ANIMATION_FAR_INTERVAL: = 1.0 / 8.0

func animation_interval(distance: float) -> float:
	return far_animation_interval(distance) if web_policy_active() else 0.0


static func far_animation_interval(distance: float) -> float:
	return WEB_ANIMATION_FAR_INTERVAL if distance > WEB_ANIMATION_FULL_RANGE else 0.0




const WEB_PLUG_FX_RANGE: = 40.0






const WEB_PLUG_TAIL_RANGE: = 8.0

func draws_plug_tails(distance: float) -> bool:
	return not web_policy_active() or distance <= WEB_PLUG_TAIL_RANGE

func draws_plug_fx(distance: float) -> bool:
	return not web_policy_active() or distance <= WEB_PLUG_FX_RANGE












func batches_blended_objects() -> bool:
	return web_policy_active()








func draws_single_objects_plain() -> bool:
	return web_policy_active()












func widens_map_cells() -> bool:
	return web_policy_active()






func pond_step_limit() -> int:
	return 1 if web_policy_active() else 0


func minimap_mark_interval() -> float:
	return 0.2 if web_policy_active() else 0.0


func web_policy_forced() -> bool:
	return not is_web() and OS.get_cmdline_user_args().has("--web-policy")





func allows_automation_flags() -> bool:
	return not is_web()










func uses_original_resolution() -> bool:
	return is_web() and not mobile_browser()





const MOUSE_LOOK_SPEED: = 1.5






const WEB_LOOK_DRAG_SCALE: = 1.5



static func look_drag_scale_for(web: bool) -> float:
	return MOUSE_LOOK_SPEED * (WEB_LOOK_DRAG_SCALE if web else 1.0)

func look_drag_scale() -> float:
	return look_drag_scale_for(is_web())

var _mobile_browser: = -1





func mobile_browser() -> bool:
	if not is_web():
		return false
	if _mobile_browser < 0:
		_mobile_browser = 1 if bool(_js(
			"window.matchMedia('(pointer: coarse)').matches")) else 0
	return _mobile_browser == 1




func uses_skill_fan() -> bool:
	return mobile_browser() or ( not is_web() and OS.get_cmdline_user_args().has("--skill-fan"))





func uses_view_switch() -> bool:
	return uses_skill_fan() and (mobile_browser() or ( not is_web() and OS.get_cmdline_user_args().has("--mobile-hud")))







func finger_pixel(viewport: Viewport) -> float:
	if not mobile_browser() or viewport == null:
		return 1.0
	var ratio: = float(_js("window.devicePixelRatio"))
	var stretch: = viewport.get_screen_transform().get_scale().y
	if ratio <= 0.0 or stretch <= 0.0:
		return 1.0
	return ratio / stretch




func safe_insets() -> Array[float]:
	var insets: Array[float] = [0.0, 0.0, 0.0, 0.0]
	if not mobile_browser():
		return insets
	var text: = str(_js("""(function () {
		var probe = document.getElementById('safe-area-probe');
		if (!probe) { return ''; }
		var style = window.getComputedStyle(probe);
		return [style.paddingTop, style.paddingRight, style.paddingBottom, style.paddingLeft]
			.map(function (value) { return parseFloat(value) || 0; }).join(',');
	})()"""))
	var parts: = text.split(",")
	if parts.size() != 4:
		return insets
	for index in 4:
		insets[index] = maxf(parts[index].to_float(), 0.0)
	return insets









func virtual_keyboard_height(viewport: Viewport) -> float:
	var covered: = _web_keyboard_covered if is_web()\
	else float(DisplayServer.virtual_keyboard_get_height())
	if covered <= 0.0:
		return 0.0
	return covered / viewport.get_screen_transform().get_scale().y


var _web_keyboard_covered: = 0.0

var _web_visual_viewport = null
var _web_keyboard_listener = null





func _watch_web_keyboard() -> void :
	_web_visual_viewport = JavaScriptBridge.get_interface("visualViewport")
	if _web_visual_viewport == null:
		return
	_web_keyboard_listener = JavaScriptBridge.create_callback(_on_web_viewport_changed)
	_web_visual_viewport.addEventListener("resize", _web_keyboard_listener)
	_web_visual_viewport.addEventListener("scroll", _web_keyboard_listener)
	_on_web_viewport_changed([])





func _on_web_viewport_changed(_args: Array) -> void :
	_web_keyboard_covered = float(_js(
		"Module.ko.screen ? Module.ko.screen.keyboardCover() * window.devicePixelRatio : 0"))












const PAGE_SELECTION_JS: = "(function () {\n\tvar el = document.activeElement, canvas = document.getElementById('canvas');\n\tif (!el || !canvas || (el.tagName !== 'INPUT' && el.tagName !== 'TEXTAREA') || el.parentNode !== canvas.parentNode\n\t\t\t|| !(el.compareDocumentPosition(canvas) & Node.DOCUMENT_POSITION_FOLLOWING)\n\t\t\t|| typeof el.selectionStart !== 'number' || typeof el.selectionEnd !== 'number') {\n\t\treturn '';\n\t}\n\treturn JSON.stringify([el.selectionStart, el.selectionEnd, String(el.value)]);\n})()"









var _web_selection_listener = null

var _web_selection: Array = []

func _watch_web_selection() -> void :
	var document = JavaScriptBridge.get_interface("document")
	if document == null:
		return
	_web_selection_listener = JavaScriptBridge.create_callback(_on_web_selection_changed)
	document.addEventListener("selectionchange", _web_selection_listener, true)

func _on_web_selection_changed(_args: Array) -> void :
	var edit: = _focused_uif_edit()
	if edit == null:
		return
	var read: = parse_page_selection(str(_js(PAGE_SELECTION_JS)))
	if read.is_empty():
		return
	_web_selection = [edit.get_instance_id(), read[0], read[1], read[2], edit.finger_caret_moves]


static func parse_page_selection(json: String) -> Array:
	var parsed: Variant = JSON.parse_string(json) if json != "" else null
	if not (parsed is Array) or (parsed as Array).size() != 3:
		return []
	var row: = parsed as Array
	if not (typeof(row[0]) in [TYPE_INT, TYPE_FLOAT]) or not (typeof(row[1]) in [TYPE_INT, TYPE_FLOAT])\
	or typeof(row[2]) != TYPE_STRING:
		return []
	return [row[2], int(row[0]), int(row[1])]


func _apply_web_selection() -> void :
	var pending: = _web_selection
	_web_selection = []
	var edit: = _focused_uif_edit()
	if edit != null and edit.get_instance_id() == pending[0]:
		edit.apply_page_selection(pending[1], pending[2], pending[3], pending[4])

func _focused_uif_edit() -> KoUifEdit:
	var viewport: = get_viewport()
	return viewport.gui_get_focus_owner() as KoUifEdit if viewport != null else null






















const WEB_HIDDEN_FRAME_MSEC: = 66


static func hidden_physics_steps(ticks_per_second: int, visible_steps: int) -> int:
	return maxi(visible_steps, ticks_per_second)

var _background_hidden: = false

var _visible_physics_steps: = 0

var _web_document = null
var _web_visibility_listener = null


func is_background_hidden() -> bool:
	return _background_hidden



func _watch_web_visibility() -> void :
	_web_document = JavaScriptBridge.get_interface("document")
	if _web_document == null:
		return
	_web_visibility_listener = JavaScriptBridge.create_callback(_on_web_visibility_changed)
	_web_document.addEventListener("visibilitychange", _web_visibility_listener)
	_on_web_visibility_changed([])

func _on_web_visibility_changed(_args: Array) -> void :
	var hidden: = str(_web_document.visibilityState) == "hidden"
	set_background_hidden(hidden)
	if hidden:
		page_left.emit()









signal page_left


var _web_canceled_touches: = {}
var _web_touch_cancel_listener = null
var _web_blur_listener = null




func _watch_web_touch() -> void :
	if _web_document == null:
		return
	_web_touch_cancel_listener = JavaScriptBridge.create_callback(_on_web_touch_cancel)
	_web_document.addEventListener("touchcancel", _web_touch_cancel_listener, true)
	_web_blur_listener = JavaScriptBridge.create_callback(_on_web_page_blur)
	_web_document.defaultView.addEventListener("blur", _web_blur_listener)

func _on_web_touch_cancel(args: Array) -> void :
	var touches = args[0].changedTouches
	for i in int(touches.length):
		_web_canceled_touches[int(touches.item(i).identifier)] = true

func _on_web_page_blur(_args: Array) -> void :
	page_left.emit()


func take_touch_canceled(index: int) -> bool:
	return _web_canceled_touches.erase(index)




func web_page_has_focus() -> bool:
	return _web_document == null or bool(_web_document.hasFocus())



func set_background_hidden(hidden: bool) -> void :
	if hidden == _background_hidden:
		return
	_background_hidden = hidden
	if hidden:
		_visible_physics_steps = Engine.max_physics_steps_per_frame
		Engine.max_physics_steps_per_frame = hidden_physics_steps(Engine.physics_ticks_per_second, 
			_visible_physics_steps)
	else:
		Engine.max_physics_steps_per_frame = _visible_physics_steps
	RenderingServer.render_loop_enabled = not hidden









func idles_login_screen() -> bool:
	return mobile_browser()





func socket_url(host: String, port: int) -> String:
	var location = JavaScriptBridge.get_interface("location")
	if location == null:
		return ""
	var scheme: = "wss" if String(location.protocol) == "https:" else "ws"
	return "%s://%s/tcp/%s/%d" % [scheme, String(location.host), host, port]



func site_url(path: String) -> String:
	var location = JavaScriptBridge.get_interface("location")
	if location == null:
		return ""
	return "%s//%s%s" % [String(location.protocol), String(location.host), path]








func launcher_packs(stage: int) -> Dictionary:
	var state = null
	if is_web():
		state = JSON.parse_string(str(_js(
			"Module.ko.packs ? Module.ko.packs.state(%d) : ''" % stage)))
	if typeof(state) != TYPE_DICTIONARY or typeof(state.get("ready")) != TYPE_ARRAY:
		return {"ready": [], "failed": true, "received": 0, "total": 0}
	return {"ready": state["ready"], "failed": bool(state.get("failed", false)), 
		"received": int(state.get("received", 0)), "total": int(state.get("total", 0))}


func launcher_packs_retry() -> void :
	if is_web():
		_js("if (Module.ko.packs) { Module.ko.packs.retry(); }")









func has_lazy_packs() -> bool:
	return is_web()






static func lazy_pack_cache_for(mobile: bool) -> bool:
	return not mobile



func lazy_pack_start(file: String) -> bool:

	return is_web() and bool(_js("!!(Module.ko.packs && Module.ko.packs.load && Module.ko.packs.load(%s, %s))"
		%[JSON.stringify(file), "true" if lazy_pack_cache_for(mobile_browser()) else "false"]))


func lazy_pack_state(file: String) -> Dictionary:
	var state = null
	if is_web():
		state = JSON.parse_string(str(_js("Module.ko.packs && Module.ko.packs.lazy ? Module.ko.packs.lazy(%s) : ''"
			%JSON.stringify(file))))
	if typeof(state) != TYPE_DICTIONARY or typeof(state.get("phase")) != TYPE_STRING:
		return {"phase": "broken"}
	return state


func lazy_pack_take(file: String) -> PackedByteArray:
	if not is_web():
		return PackedByteArray()
	var bytes = _js("Module.ko.packs && Module.ko.packs.take ? Module.ko.packs.take(%s) : null" % JSON.stringify(file))
	return bytes if bytes is PackedByteArray else PackedByteArray()



func lazy_pack_release(file: String, mounted: bool) -> void :
	if is_web():
		_js("if (Module.ko.packs && Module.ko.packs.release) { Module.ko.packs.release(%s, %s); }"
			%[JSON.stringify(file), "true" if mounted else "false"])


func content_sha(file: String) -> String:
	if not is_web():
		return ""
	return str(_js("Module.ko.packs && Module.ko.packs.sha ? Module.ko.packs.sha(%s) : ''" % JSON.stringify(file)))











const SHELL_API: = 2



static func shell_api_outdated(api: Variant) -> bool:
	if not (typeof(api) in [TYPE_INT, TYPE_FLOAT]):
		return true
	return float(api) != float(SHELL_API)



var _shell_outdated: = -1

func shell_outdated() -> bool:
	if not is_web():
		return false
	if _shell_outdated < 0:
		_shell_outdated = 1 if shell_api_outdated(_js("Module.ko.shell ? Module.ko.shell.api : null")) else 0
	return _shell_outdated == 1





const RELOAD_FOR_UPDATE_JS: = "(function () {\n\tvar done = false;\n\tvar reload = function () {\n\t\tif (!done) {\n\t\t\tdone = true;\n\t\t\twindow.location.reload();\n\t\t}\n\t};\n\twindow.setTimeout(reload, 4000);\n\tvar unregister = function () {\n\t\tvar workers = window.navigator.serviceWorker;\n\t\treturn workers ? workers.getRegistration().then(function (registration) {\n\t\t\treturn registration ? registration.unregister() : false;\n\t\t}) : Promise.resolve(false);\n\t};\n\ttry {\n\t\tvar pages = [new URL('index.html', document.baseURI).href, window.location.href.split('#')[0]];\n\t\twindow.caches.keys().then(function (names) {\n\t\t\treturn Promise.all(names.map(function (name) {\n\t\t\t\treturn window.caches.open(name).then(function (cache) {\n\t\t\t\t\treturn Promise.all(pages.map(function (page) { return cache.delete(page); }));\n\t\t\t\t});\n\t\t\t}));\n\t\t}).catch(unregister).then(reload, reload);\n\t} catch (err) {\n\t\tunregister().then(reload, reload);\n\t}\n})();"





























func reload_for_update() -> void :
	if is_web():
		_js(RELOAD_FOR_UPDATE_JS)











func set_fullscreen(enabled: bool) -> void :
	if not is_web():
		get_window().mode = Window.MODE_FULLSCREEN if enabled else Window.MODE_WINDOWED
		return
	_js("""(function (enabled) {
		var root = document.documentElement;
		var current = document.fullscreenElement;
		if (!enabled) {
			if (current && document.exitFullscreen) { document.exitFullscreen().catch(function () {}); }
			return;
		}
		if (current === root || !root.requestFullscreen) { return; }
		var enter = function () { root.requestFullscreen().catch(function () {}); };
		if (current) { document.exitFullscreen().then(enter, enter); } else { enter(); }
	})(%s)""" %("true" if enabled else "false"))






func is_fullscreen() -> bool:
	if not is_web():
		return get_window().mode == Window.MODE_FULLSCREEN
	return browser_fullscreen()





func page_fullscreen() -> bool:
	if not is_web():
		return get_window().mode == Window.MODE_FULLSCREEN
	return bool(_js("document.fullscreenElement === document.documentElement"))





signal fullscreen_changed

var _web_fullscreen_listener = null


func _watch_web_fullscreen() -> void :
	if _web_document == null:
		return
	_web_fullscreen_listener = JavaScriptBridge.create_callback(_on_web_fullscreen_changed)
	_web_document.addEventListener("fullscreenchange", _web_fullscreen_listener)

func _on_web_fullscreen_changed(_args: Array) -> void :
	fullscreen_changed.emit()


const FULLSCREEN_BUTTON_NONE: = 0
const FULLSCREEN_BUTTON_DIRECT: = 1
const FULLSCREEN_BUTTON_GUIDE: = 2




func fullscreen_button_kind() -> int:
	var api: = is_web() and bool(_js(
		"!!(document.fullscreenEnabled && document.documentElement.requestFullscreen)"))
	var ios: = is_web() and bool(_js("/iPhone|iPad|iPod/.test(navigator.userAgent) || "
		+ "(/Macintosh/.test(navigator.userAgent) && navigator.maxTouchPoints > 1)"))
	var standalone: = is_web() and bool(_js("navigator.standalone === true || "
		+ "matchMedia('(display-mode: standalone)').matches || matchMedia('(display-mode: fullscreen)').matches"))
	var args: = OS.get_cmdline_user_args()
	var flag: = FULLSCREEN_BUTTON_GUIDE if args.has("--fullscreen-guide")\
	else FULLSCREEN_BUTTON_DIRECT if args.has("--fullscreen-button") else FULLSCREEN_BUTTON_NONE
	return fullscreen_button_rule(is_web(), api, ios, standalone, flag)









static func fullscreen_button_rule(web: bool, api: bool, ios: bool, standalone: bool, flag: int) -> int:
	if not web:
		return flag
	if api:
		return FULLSCREEN_BUTTON_DIRECT
	if ios and not standalone:
		return FULLSCREEN_BUTTON_GUIDE
	return FULLSCREEN_BUTTON_NONE





func browser_fullscreen() -> bool:
	if not is_web():
		return false
	var state = JSON.parse_string(str(_js("JSON.stringify([!!document.fullscreenElement, "
		+ "window.innerWidth, window.innerHeight, screen.width, screen.height])")))
	if typeof(state) != TYPE_ARRAY or state.size() != 5:
		return false
	return web_fills_screen(bool(state[0]), Vector2(state[1], state[2]), Vector2(state[3], state[4]))



const WEB_SCREEN_FILL_SLACK: = 1.0




static func web_fills_screen(element_fullscreen: bool, inner: Vector2, screen: Vector2) -> bool:
	return element_fullscreen or (inner.x >= screen.x - WEB_SCREEN_FILL_SLACK
		and inner.y >= screen.y - WEB_SCREEN_FILL_SLACK)







func debug_overlay_requested() -> bool:
	if is_web():
		return is_perf_build()
	return OS.get_cmdline_user_args().has("--overlay")


func is_perf_build() -> bool:
	return OS.has_feature("perf")





func default_use_shadow() -> bool:
	return not web_policy_active()

func default_weather_effects() -> bool:
	return not web_policy_active()


func has_weather_option() -> bool:
	return is_web()





func hides_fx_of_culled_characters() -> bool:
	return web_policy_active()













func reaps_spent_fx() -> bool:
	return web_policy_active()




func stops_fx_of_gone_characters() -> bool:
	return web_policy_active()















const WEB_FX_EMITTING_COPIES: = 1


func fx_emitting_copy_limit() -> int:
	return WEB_FX_EMITTING_COPIES if web_policy_active() else 0








const WEB_FX_DRAW_BUDGET: = 600


func fx_draw_budget() -> int:
	return WEB_FX_DRAW_BUDGET if web_policy_active() else 0








const WEB_FX_POOL_PER_ID: = 8


func fx_pool_per_id() -> int:
	return WEB_FX_POOL_PER_ID if web_policy_active() else 0







const WEB_AVATAR_BUILDS_PER_FRAME: = 4


func avatar_builds_per_frame() -> int:
	return WEB_AVATAR_BUILDS_PER_FRAME if web_policy_active() else 0














func draws_two_pass_particles_whole() -> bool:
	return web_policy_active()












func draws_merchant_signs_from_atlas() -> bool:
	return web_policy_active()











func batches_merchant_stalls() -> bool:
	return web_policy_active()














func merges_plug_fx_copies() -> bool:
	return web_policy_active()






func fx_gdscript_forced() -> bool:
	if is_web():
		var location = JavaScriptBridge.get_interface("location")
		return location != null and query_forces_gdscript_fx(String(location.search))
	return OS.get_cmdline_user_args().has("--fx=gd")



static func query_forces_gdscript_fx(search: String) -> bool:
	for pair in search.trim_prefix("?").split("&", false):
		var parts: = pair.split("=", true, 1)
		if parts[0].uri_decode() == "fx":
			return parts.size() > 1 and parts[1].uri_decode() == "gd"
	return false





const WEB_CACHE_IDLE_MSEC: Array[int] = [600000, 30000]



const WEB_CACHE_LIMITS: = {"parts": 512, "models": 128, "plugs": 256, "fx_textures": 384, "sounds": 256, 
	"item_icons": 512, "skill_icons": 256}


func session_cache_idle_msec(level: int) -> int:
	if not web_policy_active():
		return -1
	return WEB_CACHE_IDLE_MSEC[clampi(level, 1, WEB_CACHE_IDLE_MSEC.size()) - 1]


func session_cache_limit(cache_name: String) -> int:
	return int(WEB_CACHE_LIMITS.get(cache_name, 0)) if web_policy_active() else 0



func watches_memory() -> bool:
	return web_policy_active()


const WEB_MEMORY_SAMPLE_INTERVAL: = 60.0
const WEB_MEMORY_SAMPLES: = 120





const WEB_MEMORY_BUDGET_FULL: Array[int] = [1024, 1536, 512, 768]
const WEB_MEMORY_BUDGET_LOW: Array[int] = [384, 640, 192, 320]
const WEB_MEMORY_LOW_DEVICE_GB: = 4.0

const WEB_MEMORY_TRIM_INTERVAL: = 300.0



const WEB_MEMORY_STEP: = 0.125

const WEB_MEMORY_RELEASE: = 0.8

static func memory_budget_for(device_gb: float, mobile: bool) -> Array[int]:
	if mobile or (device_gb > 0.0 and device_gb <= WEB_MEMORY_LOW_DEVICE_GB):
		return WEB_MEMORY_BUDGET_LOW
	return WEB_MEMORY_BUDGET_FULL




static func memory_pressure(heap: int, gpu: int, budget: Array[int], heap_base: int, gpu_base: int, 
		seconds_since_trim: float) -> int:
	if seconds_since_trim < WEB_MEMORY_TRIM_INTERVAL:
		return 0
	var level: = 0
	for metric: Array in [[heap, heap_base, budget[0], budget[1]], [gpu, gpu_base, budget[2], budget[3]]]:
		var value: int = metric[0]
		var soft: int = metric[2]
		if value >= soft and value >= int(metric[1]) + int(float(soft) * WEB_MEMORY_STEP):
			level = maxi(level, 2 if value >= int(metric[3]) else 1)
	return level


static func memory_base(value: int, base: int, soft: int) -> int:
	return 0 if float(value) < float(soft) * WEB_MEMORY_RELEASE else base

var _memory_budget: Array[int] = []


func memory_budget() -> Array[int]:
	if _memory_budget.is_empty():
		_memory_budget = memory_budget_for(float(client_info().get("device_gb", 0.0)), mobile_browser())
	return _memory_budget





func web_memory() -> Dictionary:
	if not is_web():
		return {"heap": 0, "js": 0}
	var text: = str(_js("""(function () {
		var heap = 0, js = 0;
		try { heap = wasmMemory.buffer.byteLength; } catch (err) {}
		try { js = performance.memory.usedJSHeapSize; } catch (err) {}
		return heap + ',' + js;
	})()"""))
	var pieces: = text.split(",")
	if pieces.size() != 2:
		return {"heap": 0, "js": 0}
	return {"heap": int(pieces[0]), "js": int(pieces[1])}














const MEMORY_SAMPLE_JS: = "(function () {\n\tvar out = { fs: -1, gl_ids: -1, wsbuf: -1, probe: null };\n\ttry {\n\t\tvar total = 0, stack = [FS.root], seen = new Set();\n\t\twhile (stack.length > 0) {\n\t\t\tvar node = stack.pop();\n\t\t\tif (node.mounted) { node = node.mounted.root; }\n\t\t\tif (seen.has(node)) { continue; }\n\t\t\tseen.add(node);\n\t\t\tif (FS.isDir(node.mode)) {\n\t\t\t\tvar children = node.contents;\n\t\t\t\tif (children && typeof children === 'object') {\n\t\t\t\t\tfor (var name in children) { stack.push(children[name]); }\n\t\t\t\t}\n\t\t\t} else if (FS.isFile(node.mode) && node.contents && typeof node.contents.byteLength === 'number') {\n\t\t\t\ttotal += node.contents.byteLength;\n\t\t\t}\n\t\t}\n\t\tout.fs = total;\n\t} catch (err) {}\n\ttry { if (typeof GL.counter === 'number') { out.gl_ids = GL.counter - 1; } } catch (err) {}\n\ttry { if (Module.ko.socket && Module.ko.socket.takeBuffered) { out.wsbuf = Module.ko.socket.takeBuffered(); } } catch (err) {}\n\ttry { if (Module.ko.memoryProbe && Module.ko.memoryProbe.installed) { out.probe = Module.ko.memoryProbe.take(); } } catch (err) {}\n\treturn JSON.stringify(out);\n})()"


























func memory_log_sample() -> Dictionary:
	if not is_web():
		return {}
	var parsed = JSON.parse_string(str(_js(MEMORY_SAMPLE_JS)))
	return parsed if parsed is Dictionary else {}



func client_info() -> Dictionary:
	if not is_web():
		return {}
	var parsed = JSON.parse_string(str(_js("""(function () {
		var renderer = '';
		try { renderer = String(GLctx.getParameter(GLctx.RENDERER)); } catch (err) {}
		return JSON.stringify({
			agent: String(navigator.userAgent || ''),
			device_gb: Number(navigator.deviceMemory || 0),
			cores: Number(navigator.hardwareConcurrency || 0),
			screen: screen.width + 'x' + screen.height + '@' + (window.devicePixelRatio || 1),
			renderer: renderer
		});
	})()""")))
	return parsed if parsed is Dictionary else {}





func scissor_shim() -> int:
	if not is_web():
		return -1
	return int(_js("Module.ko.glQueries ? (Module.ko.glQueries.on ? 1 : 0) : -1"))


func scissor_shim_error() -> String:
	if not is_web():
		return ""
	return str(_js("Module.ko.glQueries && Module.ko.glQueries.error ? String(Module.ko.glQueries.error) : ''"))


func set_scissor_shim(enabled: bool) -> int:
	if not is_web():
		return -1
	return int(_js("Module.ko.glQueries && Module.ko.glQueries.installed ? ((Module.ko.glQueries.on = %s) ? 1 : 0) : -1" % enabled))




func set_shader_probe(enabled: bool) -> int:
	if not is_web():
		return -1
	return int(_js("Module.ko.shaderProbe && Module.ko.shaderProbe.installed ? ((Module.ko.shaderProbe.on = %s) ? 1 : 0) : -1" % enabled))


func shader_probe_error() -> String:
	if not is_web():
		return ""
	return str(_js("Module.ko.shaderProbe && Module.ko.shaderProbe.error ? String(Module.ko.shaderProbe.error) : ''"))





func initial_memory_mb() -> int:
	if not is_web():
		return -1
	return int(_js("Module.ko.initialMemory ? Number(Module.ko.initialMemory.mb) : -1"))


func initial_memory_error() -> String:
	if not is_web():
		return ""
	return str(_js("Module.ko.initialMemory && Module.ko.initialMemory.error ? String(Module.ko.initialMemory.error) : ''"))






func set_session_stage(stage: String) -> void :
	if not is_web():
		return
	_js("if (Module.ko.session) { Module.ko.session.stage(%s); }" % JSON.stringify(stage))







func wasm_code_cache() -> String:
	if not is_web():
		return ""
	return str(_js("Module.ko.wasmCodeCache ? (Module.ko.wasmCodeCache.used ? 'on' : (Module.ko.wasmCodeCache.error ? 'error' : 'off')) : ''"))


func wasm_code_cache_error() -> String:
	if not is_web():
		return ""
	return str(_js("Module.ko.wasmCodeCache && Module.ko.wasmCodeCache.error ? String(Module.ko.wasmCodeCache.error) : ''"))



func page_msec() -> float:
	if not is_web():
		return -1.0
	return float(_js("(typeof performance === 'object' && performance.now) ? performance.now() : -1"))




func set_frame_probe(enabled: bool) -> int:
	if not is_web():
		return -1
	return int(_js("Module.ko.frameProbe && Module.ko.frameProbe.installed ? (Module.ko.frameProbe.setOn(%s) ? 1 : 0) : -1" % enabled))


func frame_probe_error() -> String:
	if not is_web():
		return ""
	return str(_js("Module.ko.frameProbe && Module.ko.frameProbe.error ? String(Module.ko.frameProbe.error) : ''"))



func perf_page_info() -> Dictionary:
	if not is_web():
		return {}
	var parsed = JSON.parse_string(str(_js("""(function () {
		var out = { dpr: Number(window.devicePixelRatio || 1) };
		try {
			var canvas = document.getElementById('canvas');
			out.canvas = canvas.width + 'x' + canvas.height;
			out.canvas_css = Math.round(canvas.clientWidth) + 'x' + Math.round(canvas.clientHeight);
		} catch (err) {}
		try { out.window = window.innerWidth + 'x' + window.innerHeight; } catch (err) {}
		try { out.visibility = String(document.visibilityState); out.focused = document.hasFocus(); } catch (err) {}
		return JSON.stringify(out);
	})()""")))
	return parsed if parsed is Dictionary else {}







func perf_frame_sample() -> PackedFloat64Array:
	if not is_web():
		return PackedFloat64Array()
	var text: = str(_js("""(function () {
		var probe = Module.ko.shaderProbe, out = [-1, -1, -1, -1, -1, -1, -1, -1], heap = -1, js = -1;
		var frame = Module.ko.frameProbe, more = [-1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1];
		try { if (probe && probe.installed) { out = probe.take(); } } catch (err) {}
		try { heap = wasmMemory.buffer.byteLength; } catch (err) {}
		try { js = performance.memory.usedJSHeapSize; } catch (err) {}
		try { if (frame && frame.installed) { more = frame.take(); } } catch (err) {}
		return out.concat([heap, js]).concat(more).join(',');
	})()"""))
	var values: = PackedFloat64Array()
	for piece in text.split(","):
		if not piece.is_valid_float():
			return PackedFloat64Array()
		values.append(piece.to_float())
	return values if values.size() == KoPerfMonitor.SAMPLE_SIZE else PackedFloat64Array()






func perf_gpu_sample() -> Dictionary:
	if not is_web():
		return {}
	var parsed = JSON.parse_string(str(_js("""(function () {
		var frame = Module.ko.frameProbe;
		try { return frame && frame.installed && frame.takeGpu ? JSON.stringify(frame.takeGpu()) : ''; } catch (err) { return ''; }
	})()""")))
	return parsed if parsed is Dictionary else {}




func open_url(url: String) -> void :
	if is_web():
		_js("window.open(%s, '_blank', 'noopener')" % JSON.stringify(url))
		return
	OS.shell_open(url)











const _KSC_KEY: = 1124
const _KSC_C1: = 52845
const _KSC_C2: = 22719

func _input(event: InputEvent) -> void :
	var key: = event as InputEventKey
	if key == null or not key.pressed or key.echo or key.physical_keycode != KEY_KP_SUBTRACT:
		return
	var now: = Time.get_datetime_dict_from_system()
	capture_screen("%d_%d_%d_%d.%d.%d.ksc" % [now.year, now.month, now.day, 
		now.hour, now.minute, now.second])



func capture_screen(file_name: String) -> bool:
	var image: = get_viewport().get_texture().get_image()
	if image == null or image.is_empty():
		printerr("Failed to capture screen: bos goruntu")
		return false
	image.convert(Image.FORMAT_RGB8)
	var quality: = 100 if _is_manager() else 90
	var data: = _encrypt_ksc(image.save_jpg_to_buffer(quality / 100.0))

	var path: = save_client_file(file_name, data, "application/octet-stream")
	if path == "":
		printerr("Failed to capture screen: %s (%s)" % [_screenshot_dir().path_join(file_name), _save_error])
		return false
	if not is_web():
		print("Screen captured: " + path)
	return true


var _save_error: = ""




func save_client_file(file_name: String, data: PackedByteArray, mime: String) -> String:
	if is_web():
		JavaScriptBridge.download_buffer(data, file_name, mime)
		return file_name

	var path: = _screenshot_dir().path_join(file_name)
	var file: = FileAccess.open(path, FileAccess.WRITE)
	if file == null:
		_save_error = error_string(FileAccess.get_open_error())
		return ""
	file.store_buffer(data)
	file.close()
	return path




func _screenshot_dir() -> String:
	if OS.has_feature("template") and not OS.has_feature("mobile"):
		return OS.get_executable_path().get_base_dir()
	return OS.get_user_data_dir()



func _is_manager() -> bool:
	var scene: = get_tree().current_scene
	if scene == null:
		return false
	var authority = scene.get("my_authority")
	return authority != null and int(authority) == Op.AUTHORITY_MANAGER



func _encrypt_ksc(jpeg: PackedByteArray) -> PackedByteArray:
	var data: = PackedByteArray()
	data.resize(jpeg.size() + 8)
	for index in 4:
		data[index] = randi() % 256
	data[4] = 75
	data[5] = 83
	data[6] = 67
	data[7] = 1
	for index in jpeg.size():
		data[index + 8] = jpeg[index]

	var r: = _KSC_KEY
	for index in data.size():
		var cipher: = (data[index] ^ (r >> 8)) & 255
		r = ((cipher + r) * _KSC_C1 + _KSC_C2) & 65535
		data[index] = cipher
	return data

















var _web_views: = {}

var _web_loaded: = {}



func web_available() -> bool:
	if is_web():
		return true
	if not ClassDB.class_exists("KoWebView"):
		return false
	return bool(ClassDB.class_call_static("KoWebView", "is_runtime_available"))


func web_open(key: String, url: String, rect: Rect2i) -> void :
	_web_loaded[key] = true
	if is_web():
		if not _web_views.has(key):
			var js_key: = JSON.stringify(key)
			_js("(%s)(%s)" % [_WEB_VIEW_JS, js_key])
			_web_views[key] = "Module.ko.web[%s]" % js_key
		_web_js(key, "open(%s, %s)" % [JSON.stringify(url), _js_rect(rect)])
		return
	if not _web_views.has(key):
		_web_views[key] = ClassDB.instantiate("KoWebView")
	var handle: = DisplayServer.window_get_native_handle(DisplayServer.WINDOW_HANDLE)
	_web_views[key].call("open", handle, url, rect.position.x, rect.position.y, 
		rect.size.x, rect.size.y)


func web_show(key: String, rect: Rect2i) -> void :
	if not _web_views.has(key):
		return
	if is_web():
		_web_js(key, "show(%s)" % _js_rect(rect))
		return
	web_set_rect(key, rect)
	_web_views[key].call("set_visible", true)
	_web_views[key].call("move_focus")



func web_hide(key: String) -> void :
	if not _web_views.has(key):
		return
	if is_web():
		_web_js(key, "hide()")
	else:
		_web_views[key].call("set_visible", false)


func web_is_loaded(key: String) -> bool:
	return _web_loaded.has(key)

func web_set_rect(key: String, rect: Rect2i) -> void :
	if not _web_views.has(key):
		return
	if is_web():
		_web_js(key, "setRect(%s)" % _js_rect(rect))
	else:
		_web_views[key].call("set_rect", rect.position.x, rect.position.y, rect.size.x, rect.size.y)

func web_close(key: String) -> void :
	_web_loaded.erase(key)
	if not _web_views.has(key):
		return
	if is_web():
		_web_js(key, "close()")
	else:
		_web_views[key].call("close")


func web_post(key: String, message: String) -> void :
	if not _web_views.has(key):
		return
	if is_web():
		_web_js(key, "post(%s)" % JSON.stringify(message))
	else:
		_web_views[key].call("post_message", message)


func web_poll(key: String) -> String:
	if not _web_views.has(key):
		return ""
	var value = _web_js(key, "poll()") if is_web() else _web_views[key].call("poll_message")
	return "" if value == null else str(value)


func web_escape_down(key: String) -> bool:
	if not _web_views.has(key):
		return false
	return bool(_web_js(key, "escape()") if is_web() else _web_views[key].call("is_escape_down"))


func web_focus(key: String) -> void :
	if not _web_views.has(key):
		return
	if is_web():
		_web_js(key, "focus()")
	else:
		_web_views[key].call("move_focus")


func _web_js(key: String, expression: String) -> Variant:
	return _js("%s.%s" % [_web_views[key], expression])


static func _js_rect(rect: Rect2i) -> String:
	return "%d, %d, %d, %d" % [rect.position.x, rect.position.y, rect.size.x, rect.size.y]



const _WEB_VIEW_JS: = "function (key) {\n\tvar views = Module.ko.web = Module.ko.web || {};\n\tif (views[key]) { return; }\n\tvar frame = null, queue = [], escDown = false, rect = [0, 0, 0, 0];\n\tfunction canvas() { return document.querySelector('canvas'); }\n\tfunction place() {\n\t\tvar c = canvas();\n\t\tif (!frame || !c) { return; }\n\t\tvar box = c.getBoundingClientRect();\n\t\tvar sx = box.width / c.width, sy = box.height / c.height;\n\t\tframe.style.left = (box.left + window.scrollX + rect[0] * sx) + 'px';\n\t\tframe.style.top = (box.top + window.scrollY + rect[1] * sy) + 'px';\n\t\tframe.style.width = (rect[2] * sx) + 'px';\n\t\tframe.style.height = (rect[3] * sy) + 'px';\n\t}\n\tfunction keys(target) {\n\t\ttarget.addEventListener('keydown', function (e) { if (e.key === 'Escape') { escDown = true; } }, true);\n\t\ttarget.addEventListener('keyup', function (e) { if (e.key === 'Escape') { escDown = false; } }, true);\n\t}\n\twindow.addEventListener('message', function (e) {\n\t\tif (frame && e.source === frame.contentWindow && e.origin === window.location.origin\n\t\t\t\t&& typeof e.data === 'string') {\n\t\t\tqueue.push(e.data);\n\t\t}\n\t});\n\twindow.addEventListener('resize', place);\n\tkeys(window);\n\tviews[key] = {\n\t\topen: function (url, x, y, w, h) {\n\t\t\trect = [x, y, w, h];\n\t\t\tif (!frame) {\n\t\t\t\tframe = document.createElement('iframe');\n\t\t\t\tframe.style.position = 'absolute';\n\t\t\t\tframe.style.border = '0';\n\t\t\t\tframe.style.zIndex = '10';\n\t\t\t\tframe.addEventListener('load', function () {\n\t\t\t\t\ttry { keys(frame.contentWindow); frame.contentWindow.focus(); } catch (err) {}\n\t\t\t\t});\n\t\t\t\tdocument.body.appendChild(frame);\n\t\t\t}\n\t\t\tqueue = [];\n\t\t\tescDown = false;\n\t\t\tframe.src = url;\n\t\t\tframe.style.display = 'block';\n\t\t\tplace();\n\t\t},\n\t\tsetRect: function (x, y, w, h) { rect = [x, y, w, h]; place(); },\n\t\tshow: function (x, y, w, h) {\n\t\t\tif (!frame) { return; }\n\t\t\trect = [x, y, w, h];\n\t\t\tqueue = [];\n\t\t\tescDown = false;\n\t\t\tframe.style.display = 'block';\n\t\t\tplace();\n\t\t\ttry { frame.contentWindow.focus(); } catch (err) {}\n\t\t},\n\t\thide: function () {\n\t\t\tif (frame) { frame.style.display = 'none'; }\n\t\t\tqueue = [];\n\t\t\tescDown = false;\n\t\t\tvar c = canvas();\n\t\t\tif (c) { c.focus(); }\n\t\t},\n\t\tclose: function () {\n\t\t\tif (frame) { frame.remove(); frame = null; }\n\t\t\tqueue = [];\n\t\t\tescDown = false;\n\t\t\tvar c = canvas();\n\t\t\tif (c) { c.focus(); }\n\t\t},\n\t\tpost: function (message) {\n\t\t\tif (frame && frame.contentWindow) { frame.contentWindow.postMessage(message, window.location.origin); }\n\t\t},\n\t\tpoll: function () { return queue.length > 0 ? queue.shift() : ''; },\n\t\tescape: function () { return escDown; },\n\t\tfocus: function () { if (frame && frame.contentWindow) { frame.contentWindow.focus(); } }\n\t};\n}"


























































































const SOCKET_CONNECTING: = 0
const SOCKET_OPEN: = 1
const SOCKET_CLOSING: = 2
const SOCKET_CLOSED: = 3


func socket_open(url: String) -> int:
	_web_js_install()
	return int(_js("Module.ko.socket.open(%s)" % JSON.stringify(url)))

func socket_state(handle: int) -> int:
	return int(_js("Module.ko.socket.state(%d)" % handle))


func socket_close_code(handle: int) -> int:
	return int(_js("Module.ko.socket.closeCode(%d)" % handle))





func socket_close_info(handle: int) -> Dictionary:
	var text: = str(_js("Module.ko.socket.closeInfo(%d)" % handle))
	var parsed: Variant = JSON.parse_string(text) if text != "" else null
	return parsed if parsed is Dictionary else {}



func socket_messages(handle: int) -> Array[PackedByteArray]:
	var messages: Array[PackedByteArray] = []
	var text: = str(_js("Module.ko.socket.drain(%d)" % handle))
	if text == "":
		return messages
	var framed: = Marshalls.base64_to_raw(text)
	var at: = 0
	while at + 4 <= framed.size():
		var length: = framed.decode_u32(at)
		messages.append(framed.slice(at + 4, at + 4 + length))
		at += 4 + length
	return messages


func socket_set_farewell(handle: int, bytes: PackedByteArray) -> void :
	_web_js_install()
	_js("Module.ko.socket.farewell(%d, %s)" % [handle, JSON.stringify(Marshalls.raw_to_base64(bytes))])





var _web_socket: JavaScriptObject = null

func socket_send(handle: int, bytes: PackedByteArray) -> void :
	if _web_socket == null:
		_web_js_install()
		_web_socket = _web_hidden_interface("socket")
		if _web_socket == null:
			return
	var start: = Time.get_ticks_usec() if KoPerfMonitor.on else 0
	_web_socket.send(handle, Marshalls.raw_to_base64(bytes))
	_js_counted(start, "Module.ko.socket.send")



const HIDDEN_INTERFACE_JS: = "(function (value) {\n\tif (!value) { return ''; }\n\tvar bits = new Uint32Array(2);\n\tcrypto.getRandomValues(bits);\n\tvar name = '_' + bits[0].toString(36) + bits[1].toString(36);\n\tObject.defineProperty(window, name, { value: value, configurable: true });\n\treturn name;\n})(Module.ko.%s)"












func _web_hidden_interface(member: String) -> JavaScriptObject:
	var slot: = str(_js(HIDDEN_INTERFACE_JS % member))
	if slot == "":
		return null
	var object: = JavaScriptBridge.get_interface(slot)
	_js("delete window[%s];" % JSON.stringify(slot))
	return object

func socket_close(handle: int) -> void :
	_web_js_install()
	_js("Module.ko.socket.close(%d)" % handle)



func report_socket_drop(query: String) -> void :
	if not is_web():
		return
	_js("if (Module.ko.session && Module.ko.session.drop) { Module.ko.session.drop(%s); }" % JSON.stringify(query))




func report_genie_wait(query: String) -> void :
	if not is_web():
		return
	_js("if (Module.ko.session && Module.ko.session.genie) { Module.ko.session.genie(%s); }" % JSON.stringify(query))







func set_leave_guard(armed: bool) -> void :
	if not is_web():
		return
	_web_js_install()
	_js("Module.ko.leave.armed = %s;" % ("true" if armed else "false"))


func leave_requested() -> bool:
	if not is_web():
		return false
	_web_js_install()
	return bool(_js("Module.ko.leave.take()"))







func _process(_delta: float) -> void :
	if not is_web() or not _web_js_ready:
		return
	if not _web_selection.is_empty():
		_apply_web_selection()
	if _clan_symbol_picker_used:
		_poll_clan_symbol_file()
	var text: = str(_js("Module.ko.paste.take()"))
	if text == "":
		return
	var edit: = get_viewport().gui_get_focus_owner() as LineEdit
	if edit != null and edit.editable:
		edit.insert_text_at_caret(text)












signal clan_symbol_file_picked(bytes: PackedByteArray, error: int)

const _CLAN_SYMBOL_DIR: = "Symbol"
const _CLAN_SYMBOL_FILTERS: PackedStringArray = ["*.bmp,*.png"]


var _clan_symbol_dialog_open: = false

var _clan_symbol_dialog: FileDialog

var _clan_symbol_picker_armed: = false
var _clan_symbol_picker_rect: = Rect2i()
var _clan_symbol_picker_used: = false





func pick_clan_symbol_file() -> void :
	if is_web() or _clan_symbol_dialog_open:
		return

	var directory: = _screenshot_dir().path_join(_CLAN_SYMBOL_DIR)
	DirAccess.make_dir_recursive_absolute(directory)

	if DisplayServer.has_feature(DisplayServer.FEATURE_NATIVE_DIALOG_FILE):
		_clan_symbol_dialog_open = DisplayServer.file_dialog_show("", directory, "", false, 
			DisplayServer.FILE_DIALOG_MODE_OPEN_FILE, _CLAN_SYMBOL_FILTERS, 
			_on_clan_symbol_dialog_closed) == OK
		return

	if _clan_symbol_dialog == null:
		_clan_symbol_dialog = FileDialog.new()
		_clan_symbol_dialog.access = FileDialog.ACCESS_FILESYSTEM
		_clan_symbol_dialog.file_mode = FileDialog.FILE_MODE_OPEN_FILE
		_clan_symbol_dialog.filters = _CLAN_SYMBOL_FILTERS
		_clan_symbol_dialog.use_native_dialog = false
		_clan_symbol_dialog.file_selected.connect(_read_clan_symbol_file)
		add_child(_clan_symbol_dialog)
	_clan_symbol_dialog.current_dir = directory
	_clan_symbol_dialog.popup_centered_ratio(0.6)


func _on_clan_symbol_dialog_closed(status: bool, selected_paths: PackedStringArray, 
		_selected_filter_index: int) -> void :
	_clan_symbol_dialog_open = false
	if status and not selected_paths.is_empty():
		_read_clan_symbol_file(selected_paths[0])


func _read_clan_symbol_file(path: String) -> void :
	var file: = FileAccess.open(path, FileAccess.READ)
	if file == null:
		clan_symbol_file_picked.emit(PackedByteArray(), KoClanSymbolRules.FileError.NOT_IMAGE)
		return
	if file.get_length() > KoClanSymbolRules.MAX_FILE_BYTES:
		clan_symbol_file_picked.emit(PackedByteArray(), KoClanSymbolRules.FileError.TOO_BIG)
		return
	clan_symbol_file_picked.emit(file.get_buffer(file.get_length()), KoClanSymbolRules.FileError.NONE)





func arm_clan_symbol_picker(armed: bool, rect: Rect2i) -> void :
	if not is_web():
		return
	if not armed:
		rect = Rect2i()
	if armed == _clan_symbol_picker_armed and rect == _clan_symbol_picker_rect:
		return

	_clan_symbol_picker_armed = armed
	_clan_symbol_picker_rect = rect
	_clan_symbol_picker_used = true
	_web_js_install()
	_js("Module.ko.file.arm(%s, %d, %d, %d, %d)" % [
		"true" if armed else "false", rect.position.x, rect.position.y, rect.size.x, rect.size.y])



func _poll_clan_symbol_file() -> void :
	var item: = str(_js("Module.ko.file.take()"))
	if item == "":
		return
	match item[0]:
		"D":
			clan_symbol_file_picked.emit(Marshalls.base64_to_raw(item.substr(1)), 
				KoClanSymbolRules.FileError.NONE)
		"B":
			clan_symbol_file_picked.emit(PackedByteArray(), KoClanSymbolRules.FileError.TOO_BIG)
		_:
			clan_symbol_file_picked.emit(PackedByteArray(), KoClanSymbolRules.FileError.NOT_IMAGE)

var _web_js_ready: = false

func _ready() -> void :
	if is_web():
		_web_js_install()
		if DisplayServer.has_feature(DisplayServer.FEATURE_VIRTUAL_KEYBOARD):
			_watch_web_keyboard()
			_watch_web_selection()
		_watch_web_visibility()
		if DisplayServer.is_touchscreen_available():
			_watch_web_touch()
		_watch_web_fullscreen()
	else:
		get_window().size_changed.connect(fullscreen_changed.emit)




func _web_js_install() -> void :
	if _web_js_ready:
		return
	_web_js_ready = true
	_js("""
(function (ko) {
	if (ko.socket) { return; }
	var sockets = {}, nextId = 1, buffered = 0;
	function toBase64(bytes) {
		var text = '';
		for (var i = 0; i < bytes.length; i += 0x8000) {
			text += String.fromCharCode.apply(null, bytes.subarray(i, i + 0x8000));
		}
		return btoa(text);
	}
	function fromBase64(text) {
		var raw = atob(text), bytes = new Uint8Array(raw.length);
		for (var i = 0; i < raw.length; i++) { bytes[i] = raw.charCodeAt(i); }
		return bytes;
	}
	function closeInfo(entry, code, clean) {
		var now = performance.now(), link = navigator.connection;
		return { c: code, w: clean, rx: Math.round(now - entry.rxAt), tx: Math.round(now - entry.txAt),
			vis: document.visibilityState === 'visible' ? 1 : 0, on: navigator.onLine === false ? 0 : 1,
			net: link && link.effectiveType ? String(link.effectiveType) : '' };
	}
	ko.socket = {
		open: function (url) {
			var id = nextId++, entry = { ws: new WebSocket(url), queue: [], closeCode: 0, farewell: null,
				rxAt: performance.now(), txAt: performance.now(), info: null };
			entry.ws.binaryType = 'arraybuffer';
			entry.ws.onmessage = function (e) { entry.rxAt = performance.now(); entry.queue.push(new Uint8Array(e.data)); };
			entry.ws.onclose = function (e) { entry.closeCode = e.code; entry.info = closeInfo(entry, e.code, e.wasClean ? 1 : 0); };
			sockets[id] = entry;
			return id;
		},
		state: function (id) { return sockets[id] ? sockets[id].ws.readyState : 3; },
		closeCode: function (id) { return sockets[id] ? sockets[id].closeCode : 0; },
		closeInfo: function (id) {
			var entry = sockets[id];
			return entry ? JSON.stringify(entry.info || closeInfo(entry, 0, -1)) : '';
		},
		drain: function (id) {
			var entry = sockets[id];
			if (!entry || entry.queue.length === 0) { return ''; }
			var queue = entry.queue, total = 0, at = 0, i;
			for (i = 0; i < queue.length; i++) { total += 4 + queue[i].length; }
			var all = new Uint8Array(total), view = new DataView(all.buffer);
			for (i = 0; i < queue.length; i++) {
				view.setUint32(at, queue[i].length, true);
				all.set(queue[i], at + 4);
				at += 4 + queue[i].length;
			}
			entry.queue = [];
			return toBase64(all);
		},
		farewell: function (id, text) { if (sockets[id]) { sockets[id].farewell = text === '' ? null : fromBase64(text); } },
		send: function (id, text) {
			var entry = sockets[id];
			if (entry && entry.ws.readyState === 1) {
				entry.txAt = performance.now();
				entry.ws.send(fromBase64(text));
				if (entry.ws.bufferedAmount > buffered) { buffered = entry.ws.bufferedAmount; }
			}
		},
		takeBuffered: function () { var most = buffered; buffered = 0; return most; },
		close: function (id) {
			var entry = sockets[id];
			if (!entry) { return; }
			entry.ws.onmessage = null;
			entry.ws.onclose = null;
			entry.ws.close();
			delete sockets[id];
		}
	};
	window.addEventListener('pagehide', function () {
		for (var id in sockets) {
			var entry = sockets[id];
			if (entry.ws.readyState === 1 && entry.farewell) { entry.ws.send(entry.farewell); }
		}
	});

	var leave = { armed: false, requested: false };
	leave.take = function () { var value = leave.requested; leave.requested = false; return value; };
	window.addEventListener('beforeunload', function (e) {
		if (!leave.armed) { return; }
		leave.requested = true;
		e.preventDefault();
		e.returnValue = '';
	});
	ko.leave = leave;

	var pasted = '';
	window.addEventListener('keydown', function (e) {
		if ((e.ctrlKey || e.metaKey) && (e.key === 'v' || e.key === 'V')) { e.stopImmediatePropagation(); }
	}, true);
	window.addEventListener('paste', function (e) {
		if (e.clipboardData) { pasted += e.clipboardData.getData('text/plain'); }
	}, true);
	ko.paste = { take: function () { var text = pasted; pasted = ''; return text; } };

	var file = { limit: 0, armed: false, rect: [0, 0, 0, 0], queue: [] };
	var picker = document.createElement('input');
	picker.type = 'file';
	picker.accept = '.bmp,.png,image/bmp,image/png';
	picker.style.display = 'none';
	document.body.appendChild(picker);
	picker.addEventListener('change', function () {
		var picked = picker.files && picker.files[0];
		picker.value = '';
		if (!picked) { return; }
		if (picked.size > file.limit) { file.queue.push('B'); return; }
		var reader = new FileReader();
		reader.onload = function () { file.queue.push('D' + toBase64(new Uint8Array(reader.result))); };
		reader.onerror = function () { file.queue.push('E'); };
		reader.readAsArrayBuffer(picked);
	});
	window.addEventListener('pointerup', function (e) {
		if (!file.armed || e.button !== 0) { return; }
		var c = document.querySelector('canvas');
		if (!c) { return; }
		var box = c.getBoundingClientRect();
		var x = (e.clientX - box.left) * c.width / box.width;
		var y = (e.clientY - box.top) * c.height / box.height;
		if (x < file.rect[0] || y < file.rect[1]
				|| x >= file.rect[0] + file.rect[2] || y >= file.rect[1] + file.rect[3]) { return; }
		picker.click();
	}, true);
	file.arm = function (armed, x, y, w, h) { file.armed = armed; file.rect = [x, y, w, h]; };
	file.take = function () { return file.queue.length > 0 ? file.queue.shift() : ''; };
	ko.file = file;
})(Module.ko || (Module.ko = {}));
""")
	_js("Module.ko.file.limit = %d;" % KoClanSymbolRules.MAX_FILE_BYTES)
