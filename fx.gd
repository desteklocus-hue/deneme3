class_name KoFx
extends Node3D
























const TABLE_PATH: = "res://converted/tables/fx.json"
const INDEX_PATH: = "res://converted/tables/fx_index.json"
const SHAPE_DIR: = "res://converted/objects"
const CONVERTED_DIR: = "res://converted"


const PART_PARTICLE: = 1
const PART_BOARD: = 2
const PART_MESH: = 3
const PART_BOTTOM_BOARD: = 4


const PART_DEAD: = 0
const PART_DYING: = 1
const PART_LIVE: = 2
const PART_READY: = 3


const BUNDLE_DEAD: = 0
const BUNDLE_DYING: = 1
const BUNDLE_LIVE: = 2


const MOVE_DIR_FIXEDTARGET: = 0
const MOVE_DIR_FLEXABLETARGET: = 1
const MOVE_DIR_FLEXABLETARGET_RATIO: = 2
const MOVE_CURVE_FIXEDTARGET: = 3
const MOVE_DIR_SLOW: = 4
const REGION_POISON: = 5
const MOVE_NONE: = -1


const EMIT_SPREAD: = 1
const EMIT_GATHER: = 2


const FXID_BLOOD: = 10002
const FXID_LEVELUP_KARUS: = 10012
const FXID_LEVELUP_ELMORAD: = 10018
const FXID_REGEN_ELMORAD: = 10019
const FXID_REGEN_KARUS: = 10020


const FXID_SWORD_FIRE_MAIN: = 10021
const FXID_SWORD_FIRE_TAIL: = 10022
const FXID_SWORD_ICE_MAIN: = 10023
const FXID_SWORD_ICE_TAIL: = 10024
const FXID_SWORD_LIGHTNING_MAIN: = 10025
const FXID_SWORD_LIGHTNING_TAIL: = 10026



const FXID_SWORD_POISON_MAIN: = 12070
const FXID_SWORD_POISON_TAIL: = 12071
const FXID_SWORD_FIRE_TARGET: = 10031
const FXID_SWORD_ICE_TARGET: = 10032
const FXID_SWORD_LIGHTNING_TARGET: = 10033
const FXID_SWORD_POISON_TARGET: = 10034
const FXID_REGION_TARGET_EL_WIZARD: = 10036
const FXID_REGION_TARGET_KA_WIZARD: = 10039
const FXID_CLASS_CHANGE: = 603
const FXID_CLAN_RANK_1: = 10041
const FXID_WARP_KARUS: = 10046
const FXID_WARP_ELMORAD: = 10047
const FXID_SLEEP: = 13042


const FXID_ITEM_UPGRADE_FAIL: = 10100
const FXID_ITEM_UPGRADE_SUCCESS: = 10101
const FXID_TARGET_POINTER: = 30001
const FXID_ZONE_POINTER: = 30002


const KEY_COLOR_COUNT: = 100



signal flying_hit(source_id: int, idx: int, target_id: int, point: Vector3)


signal flying_missed(source_id: int, target_id: int, idx: int)


var height_at: Callable

var character_of: Callable

var character_radius: Callable
var character_height: Callable

var shape_bounds_of: Callable


var flying_collision: Callable

var local_id: = -1



var camera_eye: = Vector3.ZERO
var camera_at: = Vector3(0.0, 0.0, 1.0)
var camera_near: = 0.1
var camera_fov: = 0.0

var _bundles: Dictionary = {}
var _index: Dictionary = {}
var _active: Array = []







var _by_source: = {}
var _by_target: = {}
var _shapes: = KoSessionCache.new("fx_shapes")
var _arrays: = KoSessionCache.new("fx_textures")
var _meshes: = KoSessionCache.new("fx_meshes")
var _surfaces: = KoSessionCache.new("fx_surfaces")




var _preload_leases: = {}

var _view_right: = Vector3.RIGHT
var _view_up: = Vector3.UP
var _view_look: = Vector3(0.0, 0.0, 1.0)
var _frustum: Array[Plane] = []
var _far: = 512.0

var _view_eye: = Vector3.ZERO
var _view_near: = 0.1



static var _alpha_entries: Array[AlphaEntry] = []
static var _alpha_owner: KoFx = null


var _particle_pools: = {}
static var _particle_pools_drawn: Array[FxParticlePool] = []
static var _particle_pools_shown: Array[FxParticlePool] = []









static var native_fx: = false
static var _path_chosen: = false

static var _native_alpha = null

func _init() -> void :
	if not _path_chosen:
		use_path( not Platform.fx_gdscript_forced())


static func native_available() -> bool:
	return ClassDB.class_exists("KoFxGrains")


static func use_path(native: bool) -> void :
	native_fx = native and native_available()
	_path_chosen = true
	if native_fx and _native_alpha == null:
		_native_alpha = ClassDB.instantiate("KoFxAlpha")
		_native_alpha.setup(KoMaterial.FX_PASS_SORT_OFFSET)

func _ready() -> void :
	_bundles = _load_json(TABLE_PATH)
	_index = _load_json(INDEX_PATH)

func _enter_tree() -> void :
	_alpha_owner = self
	RenderingServer.frame_pre_draw.connect(_alpha_render)

func _exit_tree() -> void :


	if Platform.reaps_spent_fx():
		clear_all()
	RenderingServer.frame_pre_draw.disconnect(_alpha_render)
	if _alpha_owner == self:
		_alpha_owner = null
	_alpha_entries.clear()
	_particle_pools_drawn.clear()
	_particle_pools_shown.clear()
	if _native_alpha != null:
		_native_alpha.clear()

static func _load_json(path: String) -> Dictionary:
	if not FileAccess.file_exists(path):
		return {}
	var parsed = JSON.parse_string(KoTableFile.read_text(path))
	return parsed if typeof(parsed) == TYPE_DICTIONARY else {}

func bundle_count() -> int:
	return _bundles.size()













func warm_up(camera: Camera3D, plain: Array, both_forms: Array, instanced: Array, skinned: Array) -> Node3D:
	var host: = _warm_up_host(camera)
	var both: Array = []
	both.append_array(KoMaterial.fx_warm_up_materials())
	both.append_array(both_forms)
	for material in both:
		host.add_child(_warm_up_quad(material))
		host.add_child(_warm_up_multimesh(material))

	for material in KoMaterial.fx_grain_warm_up_materials():
		var cluster: = MultiMeshInstance3D.new()
		cluster.multimesh = multimesh_runs(1)
		cluster.material_override = material
		cluster.custom_aabb = KoSkySprite.UNCULLED
		host.add_child(cluster)
	for material in plain:
		host.add_child(_warm_up_quad(material))

	for material in instanced:
		host.add_child(_warm_up_multimesh(material))

	if not skinned.is_empty():
		var skeleton: = warm_up_skeleton()
		host.add_child(skeleton)
		var mesh: = warm_up_skinned_mesh()
		for material in skinned:
			var body: = MeshInstance3D.new()
			body.mesh = mesh
			body.material_override = material
			body.custom_aabb = KoSkySprite.UNCULLED
			skeleton.add_child(body)
			body.skeleton = NodePath("..")


	if Platform.merges_plug_fx_copies():
		host.add_child(_warm_up_quad(KoMaterial.fx_plug_copies(null, KoMaterial.D3DBLEND_SRCALPHA, 4)))
	return host



static func warm_up_plain(camera: Camera3D, materials: Array) -> Node3D:
	var host: = _warm_up_host(camera)
	for material in materials:
		host.add_child(_warm_up_quad(material))
	return host


static func _warm_up_host(camera: Camera3D) -> Node3D:
	var host: = Node3D.new()
	host.position = Vector3(0.0, 0.0, -0.5)
	host.scale = Vector3.ONE * 0.001
	camera.add_child(host)
	return host


static func _warm_up_quad(material: Material) -> MeshInstance3D:
	var quad: = MeshInstance3D.new()
	quad.mesh = QuadMesh.new()
	quad.material_override = material
	quad.custom_aabb = KoSkySprite.UNCULLED
	return quad




static func warm_up_skeleton() -> Skeleton3D:
	var skeleton: = Skeleton3D.new()
	skeleton.add_bone("kok")
	return skeleton





static func warm_up_skinned_mesh() -> ArrayMesh:
	var arrays: = QuadMesh.new().get_mesh_arrays()
	var count: = (arrays[Mesh.ARRAY_VERTEX] as PackedVector3Array).size()
	var bones: = PackedInt32Array()
	bones.resize(count * 4)
	var weights: = PackedFloat32Array()
	weights.resize(count * 4)
	for vertex in count:
		weights[vertex * 4] = 1.0
	arrays[Mesh.ARRAY_BONES] = bones
	arrays[Mesh.ARRAY_WEIGHTS] = weights
	var mesh: = ArrayMesh.new()
	mesh.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arrays)
	return mesh



static func _warm_up_multimesh(material: Material) -> MultiMeshInstance3D:
	var multimesh: = MultiMesh.new()
	multimesh.transform_format = MultiMesh.TRANSFORM_3D
	multimesh.use_colors = true
	multimesh.use_custom_data = true
	multimesh.mesh = QuadMesh.new()
	multimesh.instance_count = 1
	var node: = MultiMeshInstance3D.new()
	node.multimesh = multimesh
	node.material_override = material
	node.custom_aabb = KoSkySprite.UNCULLED
	return node








func trigger(source_id: int, source_joint: int, fx_id: int, target_id: int, target_joint: int, 
		idx: int = 0, move_type: int = MOVE_NONE, use_cast_time: int = NOT_A_USE, use_skill_id: int = 0) -> void :
	_trigger_run(source_id, source_joint, fx_id, target_id, target_joint, idx, move_type, use_cast_time, use_skill_id)


func _trigger_run(source_id: int, source_joint: int, fx_id: int, target_id: int, target_joint: int, 
		idx: int, move_type: int, use_cast_time: int, use_skill_id: int) -> FxBundleRun:

	if _hidden(source_id) or _hidden(target_id):
		return null


	var copies: Array[FxBundleRun] = []
	var retire: = 0
	if stack_limited(use_cast_time, move_type):
		copies = _live_copies(fx_id, target_id, target_joint, idx)
		retire = stack_retire(emitting_copy_limit, copies.size(), emitting_count(copies), use_skill_id)
		if retire < 0:
			return null
	var bundle: = _duplicate(fx_id, idx, move_type, source_joint)
	if bundle != null and bundle.trigger_target(source_id, target_id, target_joint):
		for copy: FxBundleRun in copies.slice(0, retire):
			copy.stop(true)
		_activate(bundle)
		return bundle
	elif bundle != null:
		_recycle(bundle)
	return null


var emitting_copy_limit: int = Platform.fx_emitting_copy_limit()


var draw_budget: int = Platform.fx_draw_budget()




const DRAW_BUDGET_RESUME: = 0.9



var kept_of: Callable


var budget_drawn: = 0
var budget_skipped: = 0



var two_pass_particles_whole: bool = Platform.draws_two_pass_particles_whole()


const NOT_A_USE: = -1







static func stack_limited(use_cast_time: int, move_type: int) -> bool:
	return use_cast_time == 0 and move_type == MOVE_NONE


static func stack_full(limit: int, emitting: int) -> bool:
	return limit > 0 and emitting >= limit







const STAFF_BLADE_SKILLS: Array[int] = [109542, 110542, 209542, 210542, 109642, 110642, 209642, 210642, 
	109742, 110742, 209742, 210742]





static func stack_retire(limit: int, live: int, emitting: int, use_skill_id: int) -> int:
	if limit > 0 and STAFF_BLADE_SKILLS.has(use_skill_id):
		return live
	return -1 if stack_full(limit, emitting) else 0




func _live_copies(fx_id: int, target_id: int, target_joint: int, idx: int) -> Array[FxBundleRun]:
	var copies: Array[FxBundleRun] = []
	for bundle: FxBundleRun in _by_target.get(Vector4i(fx_id, target_id, target_joint, idx), []):
		if bundle.state != BUNDLE_DEAD and not bundle.unending():
			copies.append(bundle)
	return copies


func _activate(bundle: FxBundleRun) -> void :
	_active.append(bundle)
	(_by_source.get_or_add(Vector2i(bundle.source_id, bundle.idx), []) as Array).append(bundle)
	if bundle.move_type == MOVE_NONE and not bundle.region:
		(_by_target.get_or_add(Vector4i(bundle.fx_id, bundle.target_id, bundle.target_joint, bundle.idx), []) as Array)\
		.append(bundle)


func _deactivate(bundle: FxBundleRun) -> void :
	_active.erase(bundle)
	_unindex(_by_source, Vector2i(bundle.source_id, bundle.idx), bundle)
	_unindex(_by_target, Vector4i(bundle.fx_id, bundle.target_id, bundle.target_joint, bundle.idx), bundle)

static func _unindex(index: Dictionary, key: Variant, bundle: FxBundleRun) -> void :
	var bucket: Array = index.get(key, [])
	bucket.erase(bundle)
	if bucket.is_empty():
		index.erase(key)


static func emitting_count(copies: Array[FxBundleRun]) -> int:
	var emitting: = 0
	for copy: FxBundleRun in copies:
		if copy.emitting():
			emitting += 1
	return emitting



var hidden_of: Callable

func _hidden(id: int) -> bool:
	return hidden_of.is_valid() and bool(hidden_of.call(id))
















const ANVIL_OTHERS_FX_LIMIT: = 3





var _own_anvil_pending: = false


func own_anvil_result() -> void :
	_own_anvil_pending = true


func own_anvil_event() -> bool:
	var mine: = _own_anvil_pending
	_own_anvil_pending = false
	return mine



func trigger_anvil(anvil_id: int, succeeded: bool, mine: bool) -> void :
	if not anvil_fx_admitted(mine, anvil_others_live()):
		return
	var bundle: = _trigger_run(anvil_id, -1, FXID_ITEM_UPGRADE_SUCCESS if succeeded else FXID_ITEM_UPGRADE_FAIL, 
		anvil_id, -1, 0, MOVE_NONE, NOT_A_USE, 0)
	if bundle != null:
		bundle.anvil_other = not mine


static func anvil_fx_admitted(mine: bool, others_live: int) -> bool:
	return mine or others_live < ANVIL_OTHERS_FX_LIMIT


func anvil_others_live() -> int:
	var live: = 0
	for bundle: FxBundleRun in _active:
		if bundle.anvil_other and bundle.state != BUNDLE_DEAD:
			live += 1
	return live


func trigger_at(source_id: int, source_joint: int, fx_id: int, target_position: Vector3, 
		idx: int = 0, move_type: int = MOVE_NONE) -> void :
	_trigger_at_run(source_id, source_joint, fx_id, target_position, idx, move_type)


func _trigger_at_run(source_id: int, source_joint: int, fx_id: int, target_position: Vector3, 
		idx: int, move_type: int) -> FxBundleRun:
	if _hidden(source_id):
		return null
	var bundle: = _duplicate(fx_id, idx, move_type, source_joint)
	if bundle != null:
		bundle.trigger_position(source_id, target_position)
		_activate(bundle)
	return bundle



















static func is_player_source(source_id: int) -> bool:
	return source_id >= 0 and source_id < Op.NPC_BAND


static func skill_hidden(hides: bool, player_skill: bool) -> bool:
	return hides and player_skill




static func class_skill_fx(source_id: int, skill_id: int) -> bool:
	return is_player_source(source_id) and skill_id > 0 and skill_id < GameData.ITEM_MAGIC_ID_MIN



func trigger_skill(skill_id: int, source_id: int, source_joint: int, fx_id: int, target_id: int, target_joint: int, 
		idx: int = 0, move_type: int = MOVE_NONE, use_cast_time: int = NOT_A_USE, use_skill_id: int = 0) -> void :
	var bundle: = _trigger_run(source_id, source_joint, fx_id, target_id, target_joint, idx, move_type, use_cast_time, 
		use_skill_id)
	if bundle != null:
		bundle.player_skill = class_skill_fx(source_id, skill_id)
		bundle.skill_id = skill_id



func trigger_skill_at(skill_id: int, source_id: int, source_joint: int, fx_id: int, target_position: Vector3, 
		idx: int = 0, move_type: int = MOVE_NONE) -> void :
	var bundle: = _trigger_at_run(source_id, source_joint, fx_id, target_position, idx, move_type)
	if bundle != null:
		bundle.player_skill = class_skill_fx(source_id, skill_id)
		bundle.skill_id = skill_id


const MAX_FXTAIL: = 3




func plug_fx_source(fx_id: int) -> Dictionary:
	var info = _index.get(str(fx_id))
	if typeof(info) != TYPE_DICTIONARY:
		return {}
	var data = _bundles.get(str(info.get("name", "")))
	if typeof(data) != TYPE_DICTIONARY or (data.get("parts", []) as Array).is_empty():
		return {}
	var part: Dictionary = data["parts"][0]
	return {"part": part, "texture": texture_array(str(part.get("tex", "")))}






func plug_tail_bundles(fx_id: int, count: int, scale: float) -> Array[FxBundleRun]:
	var bundles: Array[FxBundleRun] = []
	for _i in count:
		var bundle: = _duplicate(fx_id, 0, MOVE_NONE, 0)
		if bundle == null:
			return bundles
		bundle.trigger_plain(0, -1, -1)
		bundle.target_scale = scale
		bundle.plug = true
		bundles.append(bundle)
	return bundles




func plug_bundle(bundle_name: String) -> FxBundleRun:
	var data = _bundles.get(bundle_name)
	if typeof(data) != TYPE_DICTIONARY:
		return null
	var root: = Node3D.new()
	add_child(root)
	var bundle: = FxBundleRun.new(self, root, data, -1, 0, MOVE_NONE, 0, -1)
	bundle.init_bundle()
	bundle.trigger_plain(0, 0, 0)
	bundle.plug = true
	return bundle



func stop(source_id: int, fx_id: int, idx: int, immediately: bool = false) -> void :
	for bundle: FxBundleRun in _by_source.get(Vector2i(source_id, idx), []):
		if fx_id < 0 or bundle.fx_id == fx_id:
			bundle.stop(immediately)


func active_count() -> int:
	return _active.size()




func stop_unending(target_id: int) -> void :
	for bundle: FxBundleRun in _active:
		if bundle.state == BUNDLE_LIVE and bundle.move_type == MOVE_NONE and not bundle.region\
		and bundle.target_id == target_id and bundle.unending():
			bundle.stop(true)








static func frames_end(tex_loop: bool, tex_count: int, fps: float) -> bool:
	return fps >= 0.0 and (tex_count <= 0 or ( not tex_loop and fps > 0.0))


static func frames_spent(tex_loop: bool, tex_count: int, fps: float, curr_life: float) -> bool:
	return frames_end(tex_loop, tex_count, fps) and int(curr_life * fps) >= tex_count



static func part_finished(part_state: int, life: float, spent: bool) -> bool:
	return part_state == PART_DEAD or (part_state == PART_LIVE and life <= 0.0 and spent)



static func reapable(bundle_state: int, move_type: int) -> bool:
	return bundle_state == BUNDLE_LIVE and move_type == MOVE_NONE












const WATCHED_FLIGHT_GRACE: = 2.0


const WATCHED_FLIGHT_MAX: = 10.0


static func flies(move_type: int) -> bool:
	return move_type >= MOVE_DIR_FIXEDTARGET and move_type <= MOVE_DIR_SLOW


static func watched_flight_limit(distance: float, velocity: float) -> float:
	if velocity <= 0.0:
		return WATCHED_FLIGHT_MAX
	return minf(distance / velocity + WATCHED_FLIGHT_GRACE, WATCHED_FLIGHT_MAX)


static func watched_flight_over(move_type: int, life: float, distance: float, velocity: float) -> bool:
	return flies(move_type) and life > watched_flight_limit(distance, velocity)


func set_bundle_pos(fx_id: int, idx: int, position: Vector3) -> void :
	for bundle: FxBundleRun in _active:
		if bundle.fx_id == fx_id and bundle.idx == idx:
			bundle.dest_pos = position
			return


func stop_mine() -> void :
	for bundle: FxBundleRun in _active:
		if bundle.source_id == local_id:
			bundle.stop(true)


func clear_all() -> void :
	for bundle: FxBundleRun in _active:
		bundle.free_nodes()
	_active.clear()
	_by_source.clear()
	_by_target.clear()
	for idle: Array in _pool.values():
		for bundle: FxBundleRun in idle:
			bundle.free_nodes()
	_pool.clear()
	_pool_count = 0
	_own_anvil_pending = false


func _process(delta: float) -> void :
	var camera: = get_viewport().get_camera_3d()
	if camera == null:
		return
	_capture_camera(camera)
	var dt: = KoWorld.frame_seconds(delta)
	var reap: = Platform.reaps_spent_fx()
	var hides_culled: = Platform.hides_fx_of_culled_characters()
	var hides_skills: = Settings.hide_skill_fx
	var perf_start: = Time.get_ticks_usec() if KoPerfMonitor.on else 0
	var perf_inner: = KoPerfMonitor.fx_inner_usec() if perf_start != 0 else 0
	if pool_per_id > 0:
		_trim_pools(Time.get_ticks_msec())
	if draw_budget > 0:
		_apply_draw_budget()

	for bundle: FxBundleRun in _active.duplicate():
		if bundle.state == BUNDLE_DEAD:
			if bundle.move_type != MOVE_NONE and not bundle.collided:
				flying_missed.emit(bundle.source_id, bundle.target_id, bundle.idx)
			_deactivate(bundle)
			_recycle(bundle)
			continue

		if bundle.move_type != MOVE_NONE and bundle.state == BUNDLE_LIVE:
			if character_of.call(bundle.source_id, true) == null and bundle.source_id != local_id:
				bundle.stop(false)
			var mine: = _collides_for_me(bundle)
			if mine and flying_collision.is_valid():
				var hit: Dictionary = flying_collision.call(bundle.source_id, bundle.target_id, 
					bundle.pos, bundle.dir, bundle.velocity, dt)
				if not hit.is_empty():
					if not bool(hit.get("keep_position", false)):
						bundle.pos = hit["point"]
					bundle.collided = true
					bundle.stop(false)
					flying_hit.emit(bundle.source_id, bundle.idx, int(hit["target"]), hit["point"])

			elif not mine and bundle.state == BUNDLE_LIVE\
			and watched_flight_over(bundle.move_type, bundle.life, bundle.distance, bundle.velocity):
				bundle.stop(false)




		bundle.culled = _owner_culled(bundle, hides_culled)
		var hide_three_arrow: = bundle.source_id == local_id and bundle.skill_id == 107515
		bundle.owner_hidden = bundle.culled or bundle.budget_skip or hide_three_arrow\
			or skill_hidden(hides_skills, bundle.player_skill)
		bundle.tick(dt)

		if reap and bundle.spent():
			bundle.init_bundle()
	if perf_start != 0: KoPerfMonitor.fx_sim_done(perf_start, perf_inner)


	for bundle: FxBundleRun in _active:
		bundle.render(bundle.owner_hidden)




func _collides_for_me(bundle: FxBundleRun) -> bool:
	if bundle.source_id == local_id:
		return true
	if bundle.target_id != local_id:
		return false
	var source: Node3D = character_of.call(bundle.source_id, true)
	return not (source is KoCharacter and not (source as KoCharacter).npc_race)



func _owner_culled(bundle: FxBundleRun, hides: bool) -> bool:
	if not hides or bundle.region or bundle.move_type != MOVE_NONE:
		return false
	var owner: Node3D = character_of.call(bundle.target_id, false)
	return owner is KoCharacter and (owner as KoCharacter).culled







func _apply_draw_budget() -> void :
	var kept_ids: Dictionary = kept_of.call() if kept_of.is_valid() else {}
	var hides_skills: = Settings.hide_skill_fx
	var bundles: Array[FxBundleRun] = []
	var costs: = PackedInt32Array()
	var distances: = PackedFloat32Array()
	var kept: = PackedByteArray()
	var skipped: = PackedByteArray()
	for bundle: FxBundleRun in _active:
		if bundle.state == BUNDLE_DEAD or bundle.culled\
		or (bundle.source_id == local_id and bundle.skill_id == 107515)\
		or skill_hidden(hides_skills, bundle.player_skill):
			bundle.budget_skip = false
			continue
		if not bundle.owner_hidden:
			var drawn: = bundle.drawn_count()
			if drawn > 0:
				bundle.draws = drawn
		bundles.append(bundle)
		costs.append(bundle.draws)
		distances.append(bundle.pos.distance_squared_to(_view_eye))
		kept.append(1 if kept_ids.has(bundle.source_id) or kept_ids.has(bundle.target_id) else 0)
		skipped.append(1 if bundle.budget_skip else 0)
	var skips: = draw_budget_skips(costs, distances, kept, skipped, draw_budget)
	budget_drawn = 0
	budget_skipped = 0
	for index in bundles.size():
		bundles[index].budget_skip = skips[index] == 1
		if skips[index] == 1:
			budget_skipped += costs[index]
		else:
			budget_drawn += costs[index]
	if KoPerfMonitor.on: KoPerfMonitor.fx_budget_drawn += budget_drawn
	if KoPerfMonitor.on: KoPerfMonitor.fx_budget_skipped += budget_skipped










static func draw_budget_skips(costs: PackedInt32Array, distances: PackedFloat32Array, kept: PackedByteArray, 
		skipped: PackedByteArray, budget: int) -> PackedByteArray:
	var result: = PackedByteArray()
	result.resize(costs.size())
	var total: = 0
	var held: = 0
	var order: = PackedVector2Array()
	for index in costs.size():
		if kept[index] == 1:
			total += costs[index]
			held += costs[index]
		else:
			order.append(Vector2(distances[index], index))
			if skipped[index] == 0:
				held += costs[index]
	order.sort()
	var full: = false
	for item in order:
		var index: = int(item.y)
		if skipped[index] == 1:
			if not full and held + costs[index] <= budget * DRAW_BUDGET_RESUME:
				held += costs[index]
				total += costs[index]
			else:
				result[index] = 1
		elif not full and total + costs[index] <= budget:
			total += costs[index]
		else:
			full = true
			result[index] = 1
	return result




func _capture_camera(camera: Camera3D) -> void :
	_view_right = KoWorld.to_world(camera.global_basis.x)
	_view_up = KoWorld.to_world(camera.global_basis.y)
	_view_look = KoWorld.to_world( - camera.global_basis.z)
	_frustum = camera.get_frustum()
	_far = camera.far
	_view_eye = KoWorld.to_world(camera.global_position)
	_view_near = camera.near


func out_of_frustum(world_position: Vector3, radius: float) -> bool:
	return KoWorld.out_of_frustum(camera_eye, _far, _frustum, world_position, radius)


func view_rotate(v: Vector3) -> Vector3:
	return _view_right * v.x + _view_up * v.y + _view_look * v.z





func append_view_rect(rects: PackedFloat32Array, points: PackedVector3Array) -> void :
	var low: = Vector2(INF, INF)
	var high: = Vector2( - INF, - INF)
	for point in points:
		var offset: = point - _view_eye
		var depth: = offset.dot(_view_look)
		if depth <= _view_near:
			rects.append_array([ - INF, - INF, INF, INF])
			return
		var projected: = Vector2(offset.dot(_view_right), offset.dot(_view_up)) / depth
		low = low.min(projected)
		high = high.max(projected)
	rects.append_array([low.x, low.y, high.x, high.y])








class AlphaEntry:
	var key: = 0.0
	var additive: = false
	var nodes: Array = []
	var particles: FxParticles = null


	var bounds: = AABB()




static func alpha_add(entry: AlphaEntry) -> void :
	if not RenderingServer.render_loop_enabled:
		return
	if native_fx:
		_native_alpha.add_nodes(entry.nodes, entry.key, entry.additive, entry.bounds)
		if _alpha_owner == null:
			_native_resolve_now(entry.nodes[0])
		return
	if _alpha_owner != null:
		_alpha_entries.append(entry)
		return
	var host: Node3D = entry.particles.bundle.root if entry.particles != null else entry.nodes[0]
	var camera: = host.get_viewport().get_camera_3d() if host.is_inside_tree() else null
	if camera != null:
		var single: Array[AlphaEntry] = [entry]
		_alpha_resolve(single, camera)



func _alpha_render() -> void :
	var perf_start: = Time.get_ticks_usec() if KoPerfMonitor.on else 0
	var camera: = get_viewport().get_camera_3d() if is_inside_tree() else null
	_alpha_flush(camera)
	if perf_start != 0: KoPerfMonitor.fx_alpha_done(perf_start)



static func _alpha_flush(camera: Camera3D) -> void :
	if native_fx:
		if camera != null:
			_native_resolve(camera)
		else:
			_native_alpha.drop_entries()
		return
	if camera != null:
		_alpha_resolve(_alpha_entries, camera)
	_alpha_entries.clear()




static func _native_resolve(camera: Camera3D) -> void :
	var perf_start: = Time.get_ticks_usec() if KoPerfMonitor.on else 0
	var perf_inner: = KoPerfMonitor.fx_inner_usec() if perf_start != 0 else 0
	var stats: PackedInt64Array = _native_alpha.resolve(camera.global_position, camera.global_basis, camera.near, 
		_native_build)
	if perf_start != 0:
		KoPerfMonitor.fx_add_parts += stats[0]
		KoPerfMonitor.fx_add_splits += stats[1]
		KoPerfMonitor.fx_build_usec += stats[2]
		KoPerfMonitor.fx_resolve_done(perf_start, perf_inner)




static func _native_add_particles(part: FxParticles) -> void :
	if not RenderingServer.render_loop_enabled:
		return
	var shader: = part as FxShaderParticles
	if shader != null:
		_native_alpha.add_grains(part.grains, shader.pool.native_pool, part.bundle.root, part.additive())
	else:
		_native_alpha.add_built(part.grains, part.bundle.root, part.additive(), part)
	if _alpha_owner == null:
		_native_resolve_now(part.bundle.root)



static func _native_build(part: FxParticles, runs: Array[PackedInt32Array]) -> Array:
	return part.build(runs)



static func _native_resolve_now(host: Node) -> void :
	_alpha_flush(host.get_viewport().get_camera_3d() if host.is_inside_tree() else null)





static func _alpha_resolve(queued: Array[AlphaEntry], camera: Camera3D) -> void :
	var perf_start: = Time.get_ticks_usec() if KoPerfMonitor.on else 0
	var perf_inner: = KoPerfMonitor.fx_inner_usec() if perf_start != 0 else 0


	var entries: Array[AlphaEntry] = queued.filter(_alpha_entry_alive)



	var entry_count: = entries.size()
	var key_count: = 0
	var blocking_count: = 0
	for entry in entries:
		var size: = entry.particles.draw_keys.size() if entry.particles != null else 1
		key_count += size
		if not entry.additive:
			blocking_count += size
	var all_keys: = PackedVector2Array()
	all_keys.resize(key_count)
	var blocking_keys: = PackedVector2Array()
	blocking_keys.resize(blocking_count)
	var rects: = PackedFloat32Array()
	rects.resize(entry_count * 4)
	var eye: = camera.global_position
	var view: = camera.global_basis
	var near: = camera.near
	var at_all: = 0
	var at_blocking: = 0
	for index in entry_count:
		var entry: = entries[index]
		box_rect(rects, index, entry.bounds, eye, view, near)
		var blocking: = not entry.additive
		if entry.particles == null:
			var single: = Vector2(entry.key, index)
			all_keys[at_all] = single
			at_all += 1
			if blocking:
				blocking_keys[at_blocking] = single
				at_blocking += 1
			continue
		for key in entry.particles.draw_keys:
			var item: = Vector2(key, index)
			all_keys[at_all] = item
			at_all += 1
			if blocking:
				blocking_keys[at_blocking] = item
				at_blocking += 1
	all_keys.sort()
	blocking_keys.sort()

	var overlaps: = PackedByteArray()
	overlaps.resize(entry_count)
	for index in entry_count:
		var entry: = entries[index]
		if entry.particles == null:
			_alpha_place(entry.nodes, entry.key, eye)
			continue
		var particles: = entry.particles
		overlaps.fill(OVERLAP_UNKNOWN)
		var starts: = _alpha_run_starts(particles.draw_keys, blocking_keys if entry.additive else all_keys, rects, index, 
			overlaps)
		if perf_start != 0 and entry.additive: KoPerfMonitor.fx_add_runs(starts.size())
		var shader: = particles as FxShaderParticles
		if shader != null:


			shader.groups = starts.size()
			shader.pool.add_runs(shader.entries, starts, shader.draw_keys, shader.bounds, 
				eye.distance_to(shader.pool.fx.global_position))
			continue
		for placed: Array in particles.build(_alpha_runs(starts, particles.draw_keys.size())):
			_alpha_place(placed[0], placed[1], eye)
	_finish_particle_pools()
	if perf_start != 0: KoPerfMonitor.fx_resolve_done(perf_start, perf_inner)



static func _finish_particle_pools() -> void :
	var perf_start: = Time.get_ticks_usec() if KoPerfMonitor.on else 0
	for pool in _particle_pools_shown:
		if not _particle_pools_drawn.has(pool):
			pool.finish_frame()
	for pool in _particle_pools_drawn:
		pool.finish_frame()
	_particle_pools_shown = _particle_pools_drawn
	_particle_pools_drawn = []
	if perf_start != 0: KoPerfMonitor.fx_build_usec += Time.get_ticks_usec() - perf_start

static func _alpha_entry_alive(entry: AlphaEntry) -> bool:
	if entry.particles != null:
		return is_instance_valid(entry.particles.bundle.root)
	for node in entry.nodes:
		if not is_instance_valid(node):
			return false
	return true


const OVERLAP_UNKNOWN: = 2










static func _alpha_run_starts(keys: PackedFloat32Array, foreign: PackedVector2Array, rects: PackedFloat32Array, 
		own: int, overlaps: PackedByteArray) -> PackedInt32Array:
	var starts: = PackedInt32Array([0])
	var previous: = keys[0] if not keys.is_empty() else 0.0
	for position in range(1, keys.size()):


		var key: = keys[position]
		var low: = foreign.bsearch(Vector2(key, INF))
		var high: = foreign.bsearch(Vector2(previous, - INF))
		previous = key
		for between in range(low, high):
			var other: = int(foreign[between].y)
			var overlap: = overlaps[other]
			if overlap == OVERLAP_UNKNOWN:
				overlap = 1 if rects_overlap(rects, own, rects, other) else 0
				overlaps[other] = overlap
			if overlap == 1:
				starts.append(position)
				break
	return starts


static func _alpha_runs(starts: PackedInt32Array, total: int) -> Array[PackedInt32Array]:
	var runs: Array[PackedInt32Array] = []
	var end: = maxi(total, 1)
	for index in starts.size():
		var start: = starts[index]
		var stop: = starts[index + 1] if index + 1 < starts.size() else end
		var run: = PackedInt32Array()
		run.resize(stop - start)
		for position in run.size():
			run[position] = start + position
		runs.append(run)
	return runs





static func box_rect(rects: PackedFloat32Array, index: int, box: AABB, eye: Vector3, view: Basis, near: float) -> void :
	var at: = index * 4
	var center: = box.get_center() - eye
	var half: = box.size * 0.5
	var look: = - view.z
	var depth: = center.dot(look)
	var depth_half: = half.dot(look.abs())
	var front: = depth - depth_half
	if front <= near:
		rects[at] = - INF
		rects[at + 1] = - INF
		rects[at + 2] = INF
		rects[at + 3] = INF
		return
	var back: = depth + depth_half
	var across: = center.dot(view.x)
	var across_half: = half.dot(view.x.abs())
	var rise: = center.dot(view.y)
	var rise_half: = half.dot(view.y.abs())
	rects[at] = _rect_low(across - across_half, front, back)
	rects[at + 1] = _rect_low(rise - rise_half, front, back)
	rects[at + 2] = _rect_high(across + across_half, front, back)
	rects[at + 3] = _rect_high(rise + rise_half, front, back)


static func _rect_low(value: float, front: float, back: float) -> float:
	return value / front if value <= 0.0 else value / back

static func _rect_high(value: float, front: float, back: float) -> float:
	return value / front if value >= 0.0 else value / back


static func rects_overlap(a_rects: PackedFloat32Array, a: int, b_rects: PackedFloat32Array, b: int) -> bool:
	var at: = a * 4
	var bt: = b * 4
	return b_rects[bt] <= a_rects[at + 2] and a_rects[at] <= b_rects[bt + 2]\
	and b_rects[bt + 1] <= a_rects[at + 3] and a_rects[at + 1] <= b_rects[bt + 3]

static func _alpha_place(nodes: Array, key: float, eye: Vector3) -> void :
	for order in nodes.size():
		var node: GeometryInstance3D = nodes[order]
		var offset: = eye.distance_to(node.global_position) - key\
		+ order * KoMaterial.FX_PASS_SORT_OFFSET

		if node.sorting_offset != offset:
			node.sorting_offset = offset



func _duplicate(fx_id: int, idx: int, move_type: int, source_joint: int) -> FxBundleRun:
	var info = _index.get(str(fx_id))
	if typeof(info) != TYPE_DICTIONARY:
		return null
	var data = _bundles.get(str(info.get("name", "")))
	if typeof(data) != TYPE_DICTIONARY:
		return null
	var idle: Array = _pool.get(_pool_key(fx_id, move_type), [])
	if not idle.is_empty():
		var reused: FxBundleRun = idle.pop_back()
		_pool_count -= 1
		reused.renew(fx_id, idx, move_type, source_joint, int(info.get("sound", 0)))
		return reused
	var root: = Node3D.new()
	add_child(root)
	var bundle: = FxBundleRun.new(self, root, data, fx_id, idx, move_type, source_joint, 
		int(info.get("sound", 0)))
	return bundle









var pool_per_id: int = Platform.fx_pool_per_id()


const POOL_TOTAL: = 160


const POOL_IDLE_MSEC: = 20000


const PARTICLE_POOL_IDLE_MSEC: = 60000

const POOL_TRIM_MSEC: = 1000


var _pool: = {}
var _pool_count: = 0
var _next_trim: = 0


var _next_cluster_trim: = 0



static func _pool_key(fx_id: int, move_type: int) -> Vector2i:
	return Vector2i(fx_id, 1 if mesh_overlap_layered(move_type) else 0)



func _recycle(bundle: FxBundleRun) -> void :
	if pool_per_id <= 0 or _pool_count >= POOL_TOTAL or not is_instance_valid(bundle.root):
		bundle.free_nodes()
		return
	var idle: Array = _pool.get_or_add(_pool_key(bundle.fx_id, bundle.move_type), [])
	if idle.size() >= pool_per_id:
		bundle.free_nodes()
		return
	bundle.render(true)
	bundle.trim_layers()
	bundle.pooled_msec = Time.get_ticks_msec()
	idle.append(bundle)
	_pool_count += 1




func _trim_pools(now: int) -> void :
	if now < _next_trim:
		return
	_next_trim = now + POOL_TRIM_MSEC
	for key: Vector2i in _pool.keys():
		var idle: Array = _pool[key]
		while not idle.is_empty() and now - (idle[0] as FxBundleRun).pooled_msec >= POOL_IDLE_MSEC:
			(idle.pop_front() as FxBundleRun).free_nodes()
			_pool_count -= 1
		if idle.is_empty():
			_pool.erase(key)
	var clusters: = now >= _next_cluster_trim
	if clusters:
		_next_cluster_trim = now + POOL_IDLE_MSEC
	for data: Dictionary in _particle_pools.keys():
		var pool: FxParticlePool = _particle_pools[data]
		if pool.users == 0 and now - pool.unused_msec >= PARTICLE_POOL_IDLE_MSEC and pool.idle():
			pool.release()
			_particle_pools.erase(data)
		elif clusters:
			pool.trim_nodes(pool.take_peak())


func pooled_count() -> int:
	return _pool_count


func shape_data(shape_name: String) -> Dictionary:
	if not _shapes.has(shape_name):
		_shapes.store(shape_name, _load_json("%s/%s.json" % [SHAPE_DIR, shape_name]))
	return _shapes.fetch(shape_name)





func texture_array(path: String) -> TextureLayered:
	if path == "":
		return null
	if not _arrays.has(path):
		_arrays.store(path, KoTextureLoader.load_layered("%s/%s" % [CONVERTED_DIR, path]))
	return _arrays.fetch(path)



func mesh(mesh_name: String) -> ArrayMesh:
	if not _meshes.has(mesh_name):
		_meshes.store(mesh_name, KoStaticObjects._load_object_mesh(mesh_name))
	return _meshes.fetch(mesh_name)





func mesh_surface(mesh_name: String) -> Array:
	if not _surfaces.has(mesh_name):
		var surface: = KoStaticObjects._load_object_surface(mesh_name)
		var arrays: Array = surface["arrays"]
		var positions: PackedVector3Array = arrays[Mesh.ARRAY_VERTEX]
		var indices: PackedInt32Array = arrays[Mesh.ARRAY_INDEX]
		var corners: = PackedVector3Array()
		corners.resize(indices.size())
		for index in indices.size():
			corners[index] = KoWorld.to_world(positions[indices[index]])
		_surfaces.store(mesh_name, [arrays, corners, surface["flags"]])
	return _surfaces.fetch(mesh_name)




func preload_bundles(requests: Array[Vector2i]) -> void :
	_preload_leases.clear()
	for request in requests:
		preload_bundle(request.x, request.y)





func before_cache_trim(level: int) -> void :
	if level >= PRELOAD_RELEASE_TRIM_LEVEL:
		_preload_leases.clear()


const PRELOAD_RELEASE_TRIM_LEVEL: = 2








func preload_bundle(fx_id: int, move_type: int) -> void :
	var info = _index.get(str(fx_id))
	if typeof(info) != TYPE_DICTIONARY:
		return
	var data = _bundles.get(str(info.get("name", "")))
	if typeof(data) != TYPE_DICTIONARY:
		return
	for part: Dictionary in data.get("parts", []):
		_preload_entry(_arrays, texture_array, str(part.get("tex", "")))
		match int(part.get("type", 0)):
			PART_PARTICLE:
				var anim_shape: = str(part.get("anim_shape", ""))
				if anim_shape != "":
					_preload_entry(_shapes, shape_data, anim_shape)
			PART_MESH:
				var two_pass: = KoMaterial.fx_pass_shaders(int(part.get("src_blend", 2)), 
					int(part.get("dst_blend", 2))).size() > 1
				var shape: Dictionary = _preload_entry(_shapes, shape_data, str(part.get("shape", "")))
				for shape_part: Dictionary in shape.get("parts", []):
					_preload_entry(_arrays, texture_array, str(shape_part.get("tex", "")))
					var mesh_name: = str(shape_part.get("mesh", ""))
					if _preload_entry(_meshes, mesh, mesh_name) != null and two_pass\
					and mesh_overlap_layered(move_type):
						_preload_entry(_surfaces, mesh_surface, mesh_name)



func _preload_entry(cache: KoSessionCache, reader: Callable, key: String) -> Variant:
	var value = reader.call(key)
	if cache.has(key):
		_preload_leases[cache.lease(key)] = true
	return value



func particle_pool(data: Dictionary, part: FxShaderParticles) -> FxParticlePool:
	var pool: FxParticlePool = _particle_pools.get(data)
	if pool == null:
		pool = FxParticlePool.new(self, part)
		_particle_pools[data] = pool
	pool.users += 1
	return pool


func ground_height(x: float, z: float) -> float:
	return (float(height_at.call(x, z)) if height_at.is_valid() else 0.0) + 0.1




func play_sound(sound_id: int, world_position: Vector3) -> void :
	if sound_id >= 0 and (camera_eye - world_position).length() < Settings.sound_distance:
		SoundMgr.play_once_and_release(sound_id, world_position)


func char_position(node: Node3D) -> Vector3:
	return KoWorld.to_world(node.global_position)


func char_direction(node: Node3D) -> Vector3:
	return KoWorld.direction_from_yaw(KoWorld.yaw_to_world(node.global_rotation.y))


func char_shape_box(node: Node3D) -> Array:
	var shape_id: = int(node.get_meta("shape_id", 0))
	if shape_id <= 0 or not shape_bounds_of.is_valid():
		return []
	var box: AABB = shape_bounds_of.call(shape_id)
	var a: = KoWorld.to_world(box.position)
	var b: = KoWorld.to_world(box.end)
	return [Vector3(minf(a.x, b.x), minf(a.y, b.y), minf(a.z, b.z)), 
		Vector3(maxf(a.x, b.x), maxf(a.y, b.y), maxf(a.z, b.z))]


func char_min_max(node: Node3D) -> Array:
	if node is KoCharacter:
		var box: = (node as KoCharacter).joint_box
		return [KoWorld.to_world(node.global_transform * box.position), 
			KoWorld.to_world(node.global_transform * box.end)]
	var position: = char_position(node)
	return [position, position]


func char_joint(node: Node3D, joint: int) -> Variant:
	if node is KoCharacter:
		var character: = node as KoCharacter
		if character.skeleton != null and joint >= 0 and joint < character.skeleton.get_bone_count():
			return KoWorld.to_world(character.joint_position(joint))
	return null



class FxBundleRun:
	var fx: KoFx
	var root: Node3D
	var fx_id: int
	var idx: int
	var move_type: int
	var sound_id: int

	var state: int
	var life: float
	var life0: float
	var velocity: float
	var depend_scale: bool
	var target_scale: float
	var source_id: int
	var target_id: int
	var source_joint: int
	var target_joint: int
	var pos: Vector3
	var dir: Vector3
	var dest_pos: Vector3

	var collided: bool
	var region: bool
	var distance: float
	var height: float


	var plug: bool


	var owner_hidden: bool


	var player_skill: bool
	var skill_id: int


	var culled: bool

	var budget_skip: bool


	var draws: int

	var _all_hidden: bool

	var pooled_msec: int

	var anvil_other: bool
	var parts: Array = []

	func _init(owner: KoFx, node: Node3D, data: Dictionary, id: int, index: int, move: int, 
			joint: int, sound: int) -> void :
		fx = owner
		root = node
		_fresh_state(id, index, move, joint, sound)
		life0 = float(data.get("life", 0.0))
		velocity = float(data.get("velocity", 0.0))
		depend_scale = bool(data.get("depend_scale", false))
		for part_data: Dictionary in data.get("parts", []):
			var part: FxPart = null
			match int(part_data.get("type", 0)):
				KoFx.PART_PARTICLE:
					part = FxShaderParticles.new(self, part_data) if FxShaderParticles.drawn_by_shader(part_data)\
					else FxParticles.new(self, part_data)
				KoFx.PART_BOARD:
					part = FxBoard.new(self, part_data)
				KoFx.PART_MESH:
					part = FxMesh.new(self, part_data)
				KoFx.PART_BOTTOM_BOARD:
					part = FxBottomBoard.new(self, part_data)
			if part != null:
				parts.append(part)
		draws = parts.size()



	func _fresh_state(id: int, index: int, move: int, joint: int, sound: int) -> void :
		fx_id = id
		idx = index
		move_type = move
		source_joint = joint
		sound_id = sound
		state = KoFx.BUNDLE_DEAD
		life = 0.0
		target_scale = 1.0
		source_id = 0
		target_id = 0
		target_joint = 0
		pos = Vector3.ZERO
		dir = Vector3(0.0, 0.0, 1.0)
		dest_pos = Vector3.ZERO
		collided = false
		region = false
		distance = 0.0
		height = 0.0
		plug = false
		owner_hidden = false
		player_skill = false
		skill_id = 0
		culled = false
		budget_skip = false
		_all_hidden = false
		pooled_msec = 0
		anvil_other = false
		draws = parts.size()



	func trim_layers() -> void :
		for part: FxPart in parts:
			for nodes: FxLayerNodes in part.layer_sets():
				nodes.trim(nodes.peak)




	func renew(id: int, index: int, move: int, joint: int, sound: int) -> void :
		_fresh_state(id, index, move, joint, sound)
		for part: FxPart in parts:
			part.renew()


	func drawn_count() -> int:
		var total: = 0
		for part: FxPart in parts:
			total += part.drawn_count()
		return total




	func free_nodes() -> void :
		if is_instance_valid(root):
			root.queue_free()
		for part: FxPart in parts:
			part.release()
		parts.clear()


	func _source_position(source: Node3D) -> Vector3:
		var box: = fx.char_shape_box(source)
		if not box.is_empty():
			return box[0] + (box[1] - box[0]) * 0.5
		var joint = fx.char_joint(source, source_joint)
		return joint if joint != null else fx.char_position(source)



	func trigger_target(source: int, target: int, joint: int) -> bool:
		region = false
		var target_node: Node3D = fx.character_of.call(target, false)
		if target_node == null:
			return false

		var source_node: Node3D = fx.character_of.call(source, true)
		if source_node != null:
			pos = _source_position(source_node)
			dest_pos = fx.char_position(source_node) + fx.char_direction(source_node)

		if target_node != source_node:
			if depend_scale:
				var width: = float(fx.character_radius.call(target_node)) * 2.0
				var target_height: = float(fx.character_height.call(target_node))
				target_scale = width if width > target_height else target_height

			var box: = fx.char_shape_box(target_node)
			if not box.is_empty():
				dest_pos = box[0] + (box[1] - box[0]) * 0.5
			else:
				var min_max: = fx.char_min_max(target_node)
				dest_pos = min_max[0] + (min_max[1] - min_max[0]) * 0.5
				if joint == -1:
					dest_pos.y = (min_max[0] as Vector3).y
				elif joint > -1:
					var joint_position = fx.char_joint(target_node, joint)
					if joint_position != null:
						dest_pos = joint_position
					else:

						var half: = float(fx.character_height.call(target_node)) * 0.5
						dest_pos = fx.char_position(target_node) + Vector3(half, half, half)

		distance = (dest_pos - pos).length()
		height = distance / 2.0
		dir = KoD3D.normalized(dest_pos - pos)
		_trigger_base(source, target, joint)
		return true


	func trigger_position(source: int, target_position: Vector3) -> void :
		region = true
		var source_node: Node3D = fx.character_of.call(source, true)
		if source_node != null:
			pos = _source_position(source_node)
		dest_pos = target_position
		distance = (dest_pos - pos).length()
		height = distance / 2.0
		dir = KoD3D.normalized(dest_pos - pos)
		_trigger_base(source, -1, -1)


	func _trigger_base(source: int, target: int, joint: int) -> void :
		trigger_plain(source, target, joint)
		fx.play_sound(sound_id, pos)


	func trigger_plain(source: int, target: int, joint: int) -> void :
		state = KoFx.BUNDLE_LIVE
		source_id = source
		target_id = target
		target_joint = joint
		for part: FxPart in parts:
			part.state = KoFx.PART_READY


	func stop(immediately: bool) -> void :
		if state == KoFx.BUNDLE_DEAD:
			return
		if not immediately:
			state = KoFx.BUNDLE_DYING
			for part: FxPart in parts:
				part.stop()
		else:
			init_bundle()


	func init_bundle() -> void :
		life = 0.0
		state = KoFx.BUNDLE_DEAD
		pos = Vector3.ZERO
		dir = Vector3(0.0, 0.0, 1.0)
		for part: FxPart in parts:
			part.init_part()


	func _target_node() -> Node3D:
		return fx.character_of.call(target_id, false)


	func tick(dt: float) -> bool:
		if state == KoFx.BUNDLE_DEAD:
			return false
		life += dt

		if state == KoFx.BUNDLE_LIVE:

			var target: = _target_node()
			var box: = fx.char_shape_box(target) if target != null else []
			if not region and target != null:
				if not box.is_empty():
					dest_pos = box[0] + (box[1] - box[0]) * 0.5
				elif target_joint == -1:
					var min_max: = fx.char_min_max(target)
					dest_pos = min_max[0] + (min_max[1] - min_max[0]) * 0.5
					dest_pos.y = (min_max[0] as Vector3).y
				elif target_joint > -1:
					var joint = fx.char_joint(target, target_joint)
					dest_pos = joint if joint != null else fx.char_position(target)
			_move(dt, target, box)

		return _tick_parts(dt)



	func base_tick(dt: float) -> bool:
		if state == KoFx.BUNDLE_DEAD:
			return false
		life += dt
		return _tick_parts(dt)


	func _tick_parts(dt: float) -> bool:
		if state == KoFx.BUNDLE_DYING or state == KoFx.BUNDLE_LIVE:
			if _all_parts_dead() or (life0 != 0.0 and life > life0):
				init_bundle()
				return false

		for part: FxPart in parts:
			if part.start <= life and part.state == KoFx.PART_READY:
				part.start_part()
			part.tick(dt)
		return true


	func _move(dt: float, target: Node3D, box: Array) -> void :
		match move_type:
			KoFx.MOVE_CURVE_FIXEDTARGET:

				pos.x = (dir * dt * velocity).x
				pos.z = (dir * dt * velocity).z
				var angle: = 0.0
				if distance != 0.0:
					angle = PI * (distance - (dest_pos - pos).length()) / distance
				pos.y = sin(angle) * height
			KoFx.MOVE_DIR_SLOW, KoFx.MOVE_DIR_FIXEDTARGET:
				pos += dir * dt * velocity
			KoFx.MOVE_DIR_FLEXABLETARGET_RATIO, KoFx.MOVE_DIR_FLEXABLETARGET:
				if target == null:
					pos += dir * dt * velocity
					return
				if not box.is_empty():
					dest_pos = box[0] + (box[1] - box[0]) * 0.5
				else:
					var joint = fx.char_joint(target, target_joint)
					dest_pos = joint if joint != null else fx.char_position(target)
				dir = KoD3D.normalized(dest_pos - pos)
				pos += dir * dt * velocity
			KoFx.MOVE_NONE:
				dir.y = 0.0
				dir = KoD3D.normalized(dir)
				pos = dest_pos

				if source_id == target_id:
					var source: = target
					if source != null:
						dir = fx.char_direction(source)
						dir.y = 0.0
						dir = KoD3D.normalized(dir)
			KoFx.REGION_POISON:
				dir = KoD3D.normalized(fx.camera_at - fx.camera_eye)
				pos = fx.camera_eye + dir * fx.camera_near * 3.0

	func _all_parts_dead() -> bool:
		for part: FxPart in parts:
			if part.state != KoFx.PART_DEAD:
				return false
		return true


	func spent() -> bool:
		if not KoFx.reapable(state, move_type):
			return false
		for part: FxPart in parts:
			if not KoFx.part_finished(part.state, part.life, part.spent()):
				return false
		return true



	func unending() -> bool:
		if life0 != 0.0:
			return false
		for part: FxPart in parts:
			if part.state != KoFx.PART_DEAD and not part.ends_alone():
				return true
		return false


	func emitting() -> bool:
		if state != KoFx.BUNDLE_LIVE:
			return false
		for part: FxPart in parts:
			if part.state == KoFx.PART_READY or part.state == KoFx.PART_LIVE:
				return true
		return false



	func render(hidden: bool) -> void :
		var hide_all: = hidden or state == KoFx.BUNDLE_DEAD
		if hide_all and _all_hidden:
			return
		_all_hidden = hide_all
		for part: FxPart in parts:
			if not hide_all and part.state != KoFx.PART_DEAD and part.state != KoFx.PART_READY:
				part.render()
			else:
				part.hide()



class FxPart:
	var bundle: FxBundleRun
	var fx: KoFx
	var type: int
	var start: float
	var life: float
	var curr_life: = 0.0

	var state: int
	var velocity: Vector3
	var acceleration: Vector3
	var rot_velocity: Vector3
	var on_ground: bool
	var pos: Vector3
	var curr_pos: Vector3
	var curr_velocity: Vector3
	var tex_count: int
	var missing: Dictionary = {}
	var fps: float
	var alpha: bool
	var src_blend: int
	var dst_blend: int
	var fade_in: float
	var fade_out: float
	var texture: TextureLayered
	var materials: Array[ShaderMaterial] = []


	var _fx_written: = false
	var _fx_color: = Color()
	var _fx_layer: = 0
	var _fx_textured: = false

	func _init(owner: FxBundleRun, data: Dictionary) -> void :
		bundle = owner
		fx = owner.fx
		type = int(data.get("type", 0))
		start = float(data.get("start", 0.0))
		life = float(data.get("life", 0.0))
		velocity = KoFx.vector(data.get("velocity", []))
		acceleration = KoFx.vector(data.get("accel", []))
		rot_velocity = KoFx.vector(data.get("rot_velocity", []))
		on_ground = bool(data.get("on_ground", false))
		pos = KoFx.vector(data.get("pos", []))
		tex_count = int(data.get("tex_count", 0))
		for index in data.get("tex_missing", []):
			missing[int(index)] = true
		fps = float(data.get("fps", 30.0))
		alpha = bool(data.get("alpha", true))
		src_blend = int(data.get("src_blend", 2))
		dst_blend = int(data.get("dst_blend", 2))
		fade_in = float(data.get("fade_in", 0.0))
		fade_out = float(data.get("fade_out", 0.0))
		texture = fx.texture_array(str(data.get("tex", "")))
		_fresh_part()


	func _fresh_part() -> void :
		state = KoFx.PART_READY
		init_part()





	func renew() -> void :
		_fresh_part()


	func release() -> void :
		pass



	func layer_sets() -> Array:
		return []


	func init_part() -> void :
		curr_life = 0.0
		curr_velocity = velocity
		curr_pos = pos

	func start_part() -> void :
		state = KoFx.PART_LIVE


	func spent() -> bool:
		return false


	func ends_alone() -> bool:
		return life > 0.0


	func stop() -> void :
		state = KoFx.PART_DYING
		curr_life = life + fade_in


	func tick(dt: float) -> bool:
		if state == KoFx.PART_DEAD or state == KoFx.PART_READY:
			return false
		curr_life += dt
		if life > 0.0 and state == KoFx.PART_LIVE and curr_life >= life + fade_in:
			stop()
		if state == KoFx.PART_DYING and is_dead():
			state = KoFx.PART_DEAD
			init_part()
			return false
		return true

	func is_dead() -> bool:
		return true


	func textured(frame: int) -> bool:
		return texture != null and not missing.has(frame)


	func set_fx_all(color: Color, layer: int, has_texture: bool) -> void :
		if _fx_written and color == _fx_color and layer == _fx_layer and has_texture == _fx_textured:
			return
		_fx_written = true
		_fx_color = color
		_fx_layer = layer
		_fx_textured = has_texture
		for material in materials:
			KoMaterial.set_fx(material, color, layer, has_texture)


	func fade_color() -> Color:
		var color: = Color.WHITE
		if curr_life <= fade_in:
			color.a = KoD3D.alpha_byte(curr_life / fade_in)
		else:
			color.a = 1.0
		if state == KoFx.PART_DYING:
			var total: = fade_in + life + fade_out
			color.a = 0.0 if curr_life >= total else KoD3D.alpha_byte((total - curr_life) / fade_out)
		return color

	func render() -> void :
		pass

	func hide() -> void :
		pass


	func drawn_count() -> int:
		return 0


	func additive() -> bool:
		return dst_blend == KoMaterial.D3DBLEND_ONE


	func alpha_submit(nodes: FxLayerNodes, key: float, bounds: AABB) -> void :
		var entry: = AlphaEntry.new()
		entry.key = key
		entry.bounds = bounds
		entry.additive = additive()
		entry.nodes = nodes.drawn_nodes()
		if not entry.nodes.is_empty():
			KoFx.alpha_add(entry)



class FxBoard extends FxPart:
	const UNITS: Array[Vector3] = [Vector3(-0.5, 0.5, 0.0), Vector3(0.5, 0.5, 0.0), 
		Vector3(0.5, -0.5, 0.0), Vector3(-0.5, -0.5, 0.0)]

	var board_count: int
	var size_x: float
	var size_y: float
	var tex_loop: bool
	var radius: float
	var rotate_only_y: bool
	var scale_vel_x: float
	var scale_vel_y: float
	var scale_accel_x: float
	var scale_accel_y: float
	var rot_matrix: Transform3D
	var tex_index: = 0
	var color: = Color.WHITE
	var curr_size_x: float
	var curr_size_y: float
	var curr_scale_vel_x: float
	var curr_scale_vel_y: float

	var units: Array[Vector3] = []
	var layer_nodes: FxLayerNodes

	func _init(owner: FxBundleRun, data: Dictionary) -> void :
		board_count = int(data.get("board_count", 1))
		var size: Array = data.get("size", [1.0, 1.0])
		size_x = float(size[0])
		size_y = float(size[1])
		tex_loop = bool(data.get("tex_loop", false))
		radius = float(data.get("radius", 0.0))
		rotate_only_y = bool(data.get("rotate_only_y", false))
		var scale_vel: Array = data.get("scale_vel", [0.0, 0.0])
		scale_vel_x = float(scale_vel[0])
		scale_vel_y = float(scale_vel[1])
		var scale_accel: Array = data.get("scale_accel", [0.0, 0.0])
		scale_accel_x = float(scale_accel[0])
		scale_accel_y = float(scale_accel[1])
		rot_matrix = KoFx.matrix_rows(data.get("rot_matrix", []))
		_fresh_units()
		super (owner, data)
		materials = KoMaterial.fx_passes(texture, src_blend, dst_blend) if alpha\
		else [KoMaterial.fx_opaque(texture)]

		var copies: = 1 if materials.size() > 1 else board_count
		layer_nodes = FxLayerNodes.new(owner.root, materials, 
			func() -> Resource: return KoFx.multimesh(copies, false))


	func _fresh_units() -> void :
		units.resize(UNITS.size())
		units.fill(Vector3.ZERO)

	func renew() -> void :
		_fresh_units()
		super ()


	func init_part() -> void :
		super ()
		tex_index = 0
		color = Color.WHITE
		curr_pos = pos
		curr_velocity = velocity
		curr_scale_vel_x = scale_vel_x
		curr_scale_vel_y = scale_vel_y
		curr_size_x = size_x
		curr_size_y = size_y


	func tick(dt: float) -> bool:
		if not super (dt):
			return false
		tex_index = int(curr_life * fps)
		if tex_loop and tex_count > 0:
			tex_index = tex_index % tex_count
		color = fade_color()

		curr_velocity += acceleration * dt
		curr_pos += curr_velocity * dt
		curr_scale_vel_x += scale_accel_x * dt
		curr_scale_vel_y += scale_accel_y * dt
		curr_size_x += curr_scale_vel_x * dt
		curr_size_y += curr_scale_vel_y * dt


		if bundle.owner_hidden:
			return true
		for index in 4:
			var unit: = UNITS[index]
			units[index] = rot_matrix * Vector3(unit.x * curr_size_x, unit.y * curr_size_y, 0.0)
		return true

	func spent() -> bool:
		return KoFx.frames_spent(tex_loop, tex_count, fps, curr_life)

	func ends_alone() -> bool:
		return life > 0.0 or KoFx.frames_end(tex_loop, tex_count, fps)

	func is_dead() -> bool:
		return curr_life >= fade_in + life + fade_out


	func render() -> void :
		if tex_index >= tex_count:
			hide()
			return

		var rot_z: = KoD3D.rotation_z(curr_life * rot_velocity.x)
		var absolute: = KoD3D.bundle_rotation(bundle.dir) * curr_pos
		var radius_pos: = fx.camera_eye - (absolute + bundle.pos)
		var scale: = bundle.target_scale
		var vertices: Array[Vector3] = [Vector3.ZERO, Vector3.ZERO, Vector3.ZERO, Vector3.ZERO]

		if not rotate_only_y:
			if radius_pos.length() <= radius:
				radius_pos += (fx.camera_at - fx.camera_eye) * (fx.camera_near + 0.1)
			else:
				radius_pos = KoD3D.normalized(radius_pos) * radius
			var center: = absolute + bundle.pos + radius_pos
			var ground_unit_y: = units[0].y
			for index in 4:
				var unit: = units[index]
				if bundle.depend_scale:
					unit = rot_z * Vector3(unit.x * scale, unit.y * scale, 0.0)
					if index == 0:
						ground_unit_y = unit.y
				else:
					unit = rot_z * unit
				vertices[index] = fx.view_rotate(unit) + center
			if on_ground:
				var new_y: = fx.ground_height(center.x, center.z) - (center.y - radius_pos.y)\
				+ ground_unit_y
				for index in 4:
					vertices[index].y += new_y
		else:
			var angle: = 0.0
			if radius_pos.z == 0.0 and radius_pos.x >= 0.0:
				angle = PI * -0.5
			elif radius_pos.z == 0.0 and radius_pos.x < 0.0:
				angle = PI * 0.5
			else:
				angle = - atan2(radius_pos.x, - radius_pos.z)
			var rot_y: = KoD3D.rotation_y(angle)
			if radius_pos.length() <= radius:
				radius_pos += (fx.camera_at - fx.camera_eye) * (fx.camera_near + 0.1)
			else:
				radius_pos = KoD3D.normalized(radius_pos) * radius
			radius_pos.y = 0.0
			var center: = absolute + bundle.pos + radius_pos
			for index in 4:
				var unit: = units[index]
				if bundle.depend_scale:

					unit = rot_z * Vector3(unit.x * scale, unit.y * scale, 0.0)
				vertices[index] = rot_y * (rot_z * unit) + center
			if on_ground:
				var ground: = fx.ground_height(center.x, center.z)
				vertices[0].y = vertices[0].y - vertices[3].y + ground
				vertices[1].y = vertices[1].y - vertices[2].y + ground
				vertices[2].y = ground
				vertices[3].y = ground

		var transform: = KoFx.to_scene_transform(
			KoFx.quad_transform(vertices[0], vertices[1], vertices[3]))
		var sequential: = materials.size() > 1
		var layer_count: = board_count if sequential else mini(board_count, 1)
		for layer in layer_count:
			var multimesh: MultiMesh = layer_nodes.resource(layer)
			for index in multimesh.instance_count:
				multimesh.set_instance_transform(index, transform)
		layer_nodes.show(layer_count)
		set_fx_all(color, tex_index, textured(tex_index))
		if alpha:


			var normal: = KoD3D.normalized(KoD3D.cross(vertices[1] - vertices[0], 
				vertices[3] - vertices[0]))
			alpha_submit(layer_nodes, normal.dot(fx.camera_eye - vertices[0]), KoFx.scene_bounds(vertices))

	func hide() -> void :
		layer_nodes.show(0)

	func drawn_count() -> int:
		return layer_nodes.drawn_count()

	func layer_sets() -> Array:
		return [layer_nodes]



class FxBottomBoard extends FxPart:

	const UNITS: Array[Vector2] = [Vector2(0.0, 0.0), Vector2(-0.5, -0.5), Vector2(-0.5, 0.0), 
		Vector2(-0.5, 0.5), Vector2(0.0, 0.5), Vector2(0.5, 0.5), Vector2(0.5, 0.0), 
		Vector2(0.5, -0.5), Vector2(0.0, -0.5), Vector2(-0.5, -0.5)]

	const INITIAL: Array[Vector2] = [Vector2(-1.0, -1.0), Vector2(-1.5, -1.5), Vector2(-1.5, -1.0), 
		Vector2(-1.5, -1.5), Vector2(-1.0, -1.5), Vector2(-1.5, -1.5), Vector2(-1.5, -1.0), 
		Vector2(-1.5, -1.5), Vector2(-1.0, -1.5), Vector2(-1.5, -1.5)]

	var size_x: float
	var size_z: float
	var scale_vel_x: float
	var scale_vel_z: float
	var tex_loop: bool
	var gap: float
	var tex_index: = 0
	var color: = Color.WHITE
	var curr_size_x: float
	var curr_size_z: float
	var curr_scale_vel_x: float
	var curr_scale_vel_z: float
	var vertices: = PackedVector3Array()
	var layer_nodes: FxLayerNodes

	func _init(owner: FxBundleRun, data: Dictionary) -> void :
		var size: Array = data.get("size", [1.0, 1.0])
		size_x = float(size[0])
		size_z = float(size[1])
		var scale_vel: Array = data.get("scale_vel", [0.0, 0.0])
		scale_vel_x = float(scale_vel[0])
		scale_vel_z = float(scale_vel[1])
		tex_loop = bool(data.get("tex_loop", false))
		gap = float(data.get("gap", 0.0))
		super (owner, data)
		_initial_vertices()
		materials = KoMaterial.fx_passes(texture, src_blend, dst_blend) if alpha\
		else [KoMaterial.fx_opaque(texture)]
		layer_nodes = FxLayerNodes.new(owner.root, materials, 
			func() -> Resource: return KoStreamMesh.new())



	func _initial_vertices() -> void :
		vertices = PackedVector3Array()
		vertices.resize(UNITS.size())
		for index in INITIAL.size():
			var at: = INITIAL[index]
			vertices[index] = Vector3(at.x, fx.ground_height(at.x, at.y), at.y)

	func renew() -> void :
		_initial_vertices()
		super ()


	func init_part() -> void :
		super ()
		tex_index = 0
		color = Color.WHITE
		curr_pos = pos
		curr_velocity = velocity
		curr_scale_vel_x = scale_vel_x
		curr_scale_vel_z = scale_vel_z
		curr_size_x = size_x
		curr_size_z = size_z


	func tick(dt: float) -> bool:
		if not super (dt):
			return false
		tex_index = int(curr_life * fps)
		if tex_loop and tex_count > 0:
			tex_index = tex_index % tex_count
		color = fade_color()

		curr_velocity += acceleration * dt
		curr_pos += curr_velocity * dt
		var rot: = KoD3D.rotation_y(curr_life * rot_velocity.y)


		curr_size_x = maxf(curr_size_x + curr_scale_vel_x * dt, 0.0)
		curr_size_z = maxf(curr_size_z + curr_scale_vel_z * dt, 0.0)

		var scale: = bundle.target_scale if bundle.depend_scale else 1.0
		for index in UNITS.size():
			var previous: = vertices[index]
			var vertex: = rot * Vector3(UNITS[index].x * curr_size_x * scale, previous.y, 
				UNITS[index].y * curr_size_z * scale)
			vertex.x += bundle.pos.x + curr_pos.x
			vertex.z += bundle.pos.z + curr_pos.z
			if previous.x != vertex.x or previous.z != vertex.z:
				vertex.y = fx.ground_height(vertex.x, vertex.z) + gap
			else:
				vertex.y = previous.y
			vertices[index] = vertex
		return true

	func is_dead() -> bool:
		return curr_life >= fade_in + life + fade_out

	func spent() -> bool:
		return KoFx.frames_spent(tex_loop, tex_count, fps, curr_life)

	func ends_alone() -> bool:
		return life > 0.0 or KoFx.frames_end(tex_loop, tex_count, fps)


	func render() -> void :
		if tex_index >= tex_count:
			hide()
			return
		var scene: = PackedVector3Array()
		var uvs: = PackedVector2Array()
		var indices: = PackedInt32Array()
		var corners: = PackedVector3Array()
		scene.resize(UNITS.size())
		uvs.resize(UNITS.size())
		for index in UNITS.size():
			scene[index] = KoWorld.to_scene(vertices[index])
			uvs[index] = Vector2(UNITS[index].x + 0.5, 0.5 - UNITS[index].y)
		for step in range(1, UNITS.size() - 1):
			indices.append_array([0, step, step + 1])
			corners.append_array([vertices[0], vertices[step], vertices[step + 1]])
		var arrays: = []
		arrays.resize(Mesh.ARRAY_MAX)
		arrays[Mesh.ARRAY_VERTEX] = scene
		arrays[Mesh.ARRAY_TEX_UV] = uvs
		arrays[Mesh.ARRAY_INDEX] = indices
		layer_nodes.draw_surface(fx, arrays, corners, true)
		set_fx_all(color, tex_index, textured(tex_index))
		if alpha:

			alpha_submit(layer_nodes, (vertices[0] - fx.camera_eye).length(), KoFx.scene_bounds(vertices))

	func hide() -> void :
		layer_nodes.show(0)

	func drawn_count() -> int:
		return layer_nodes.drawn_count()

	func layer_sets() -> Array:
		return [layer_nodes]



class FxParticles extends FxPart:

	const INSTANCE_FLOATS: = 20

	var count: int
	var size_min: float
	var size_max: float
	var life_min: float
	var life_max: float
	var range_min: Vector3
	var range_max: Vector3
	var create_delay: float
	var num_create: int
	var emit_type: int
	var emit_angle: float
	var gather_point: Vector3
	var emit_dir: Vector3
	var emit_velocity: float
	var emit_rot_velocity: float
	var gravity: float
	var change_color: bool
	var colors: Array = []
	var shape: FxShapeRun
	var mesh_fps: float
	var tex_rot: float
	var scale_vel_x: float
	var scale_vel_y: float




	var grain_life: = PackedFloat64Array()
	var grain_curr_life: = PackedFloat64Array()
	var grain_size: = PackedFloat64Array()
	var grain_tex_index: = PackedInt32Array()
	var grain_create_point: = PackedVector3Array()

	var grain_unit_axis: = PackedVector3Array()
	var grain_local_pos: = PackedVector3Array()
	var grain_velocity: = PackedVector3Array()
	var grain_rot: = PackedFloat64Array()
	var grain_drop_y: = PackedFloat64Array()
	var grain_drop_vel: = PackedFloat64Array()
	var grain_color: = PackedColorArray()

	var grain_center: = PackedVector3Array()
	var grain_axis_x: = PackedVector3Array()
	var grain_axis_y: = PackedVector3Array()

	var grain_normal: = PackedVector3Array()
	var grain_camera_distance: = PackedFloat64Array()

	var alive: = PackedInt32Array()
	var dead: = PackedInt32Array()

	var lod_count: int
	var curr_create_delay: = 0.0
	var emitter_dir: Vector3
	var shape_pos: = Vector3.ZERO
	var prev_shape_pos: = Vector3.ZERO
	var layer_nodes: FxLayerNodes

	var _draw_order: PackedVector2Array
	var draw_keys: PackedFloat32Array


	var bounds: AABB



	var native: = false
	var grains = null


	var _grain_params: = {}

	func _init(owner: FxBundleRun, data: Dictionary) -> void :
		native = KoFx.native_fx
		count = int(data.get("count", 0))
		var size: Array = data.get("size", [0.0, 0.0])
		size_min = float(size[0])
		size_max = float(size[1])
		var particle_life: Array = data.get("particle_life", [0.0, 0.0])
		life_min = float(particle_life[0])
		life_max = float(particle_life[1])
		range_min = KoFx.vector(data.get("range_min", []))
		range_max = KoFx.vector(data.get("range_max", []))
		create_delay = float(data.get("create_delay", 0.01))
		num_create = int(data.get("num_create", 1))
		emit_type = int(data.get("emit_type", 0))
		emit_angle = float(data.get("emit_angle", 0.0))
		gather_point = KoFx.vector(data.get("gather_point", []))
		emit_dir = KoFx.vector(data.get("emit_dir", []))
		emit_velocity = float(data.get("emit_velocity", 0.0))
		emit_rot_velocity = float(data.get("emit_rot_velocity", 0.0))
		gravity = float(data.get("gravity", 0.0))
		change_color = bool(data.get("change_color", false))
		colors = data.get("colors", [])
		mesh_fps = float(data.get("mesh_fps", 30.0))
		tex_rot = float(data.get("tex_rot", 0.0))
		var scale_vel: Array = data.get("scale_vel", [0.0, 0.0])
		scale_vel_x = float(scale_vel[0])
		scale_vel_y = float(scale_vel[1])
		var anim_shape: = str(data.get("anim_shape", ""))
		if anim_shape != "":
			shape = FxShapeRun.new(owner.fx, owner.fx.shape_data(anim_shape), false)
		_fresh_slots()
		super (owner, data)
		_setup_drawing(data)





	func _fresh_slots() -> void :

		var slots: = 0 if native else maxi(count, 0)
		grain_life = PackedFloat64Array()
		grain_life.resize(slots)
		grain_curr_life = PackedFloat64Array()
		grain_curr_life.resize(slots)
		grain_size = PackedFloat64Array()
		grain_size.resize(slots)
		grain_tex_index = PackedInt32Array()
		grain_tex_index.resize(slots)
		grain_create_point = PackedVector3Array()
		grain_create_point.resize(slots)
		grain_unit_axis = PackedVector3Array()
		grain_unit_axis.resize(slots)
		grain_unit_axis.fill(Vector3(0.0, 0.0, 1.0))
		grain_local_pos = PackedVector3Array()
		grain_local_pos.resize(slots)
		grain_velocity = PackedVector3Array()
		grain_velocity.resize(slots)
		grain_rot = PackedFloat64Array()
		grain_rot.resize(slots)
		grain_drop_y = PackedFloat64Array()
		grain_drop_y.resize(slots)
		grain_drop_vel = PackedFloat64Array()
		grain_drop_vel.resize(slots)
		grain_color = PackedColorArray()
		grain_color.resize(slots)
		grain_color.fill(Color.WHITE)
		grain_center = PackedVector3Array()
		grain_center.resize(slots)
		grain_axis_x = PackedVector3Array()
		grain_axis_x.resize(slots)
		grain_axis_y = PackedVector3Array()
		grain_axis_y.resize(slots)
		grain_normal = PackedVector3Array()
		grain_normal.resize(slots)
		grain_camera_distance = PackedFloat64Array()
		grain_camera_distance.resize(slots)
		alive = PackedInt32Array()
		dead = PackedInt32Array()
		for slot in slots:
			dead.append(slot)
		grains = null
		lod_count = 0
		emitter_dir = Vector3.ZERO
		_draw_order = PackedVector2Array()
		draw_keys = PackedFloat32Array()
		bounds = AABB()


	func renew() -> void :
		_fresh_slots()
		if shape != null:
			shape.renew()
		super ()



	func _setup_drawing(_data: Dictionary) -> void :
		materials = KoMaterial.fx_passes(texture, src_blend, dst_blend) if alpha\
		else [KoMaterial.fx_opaque(texture)]
		for material in materials:
			KoMaterial.set_fx_instance_frames(material)

		layer_nodes = FxLayerNodes.new(bundle.root, materials, 
			func() -> Resource: return KoFx.multimesh(0, true))


	func init_part() -> void :
		super ()
		if shape != null:
			shape_pos = pos
			curr_pos = shape_pos + shape.center_pos()
			prev_shape_pos = curr_pos
		else:
			curr_pos = pos
		if native:
			if grains == null:
				grains = ClassDB.instantiate("KoFxGrains")
				if _grain_params.is_empty():
					_grain_params = native_params()
				grains.configure(_grain_params)
			var deaths: int = grains.init_part()
			if KoPerfMonitor.on: KoPerfMonitor.fx_deaths += deaths
			curr_create_delay = create_delay
			return
		for slot in alive:
			dead.append(slot)
			if KoPerfMonitor.on: KoPerfMonitor.fx_deaths += 1
		alive.clear()
		curr_create_delay = create_delay
		for slot in dead:
			_reset_grain(slot)



	func native_params() -> Dictionary:
		var color_values: = PackedInt64Array()
		for value in colors:
			color_values.append(int(value))
		var missing_frames: = PackedInt64Array()
		for frame in missing:
			missing_frames.append(int(frame))
		return {"count": count, "size_min": size_min, "size_max": size_max, "life_min": life_min, "life_max": life_max, 
			"range_min": range_min, "range_max": range_max, "num_create": num_create, "emit_type": emit_type, 
			"emit_angle": emit_angle, "gather_point": gather_point, "emit_dir": emit_dir, "emit_velocity": emit_velocity, 
			"emit_rot_velocity": emit_rot_velocity, "gravity": gravity, "change_color": change_color, 
			"colors": color_values, "tex_rot": tex_rot, "scale_vel_x": scale_vel_x, "scale_vel_y": scale_vel_y, 
			"fade_in": fade_in, "fade_out": fade_out, "fps": fps, "tex_count": tex_count, "has_texture": texture != null, 
			"missing": missing_frames, "emit_spread": KoFx.EMIT_SPREAD, "emit_gather": KoFx.EMIT_GATHER, 
			"key_color_count": KoFx.KEY_COLOR_COUNT, "keep_normal": not (self is FxShaderParticles)}




	func grain_state() -> Dictionary:
		if native:
			return grains.get_state()
		return {"alive": alive.duplicate(), "dead": dead.duplicate(), "grain_life": grain_life.duplicate(), 
			"grain_curr_life": grain_curr_life.duplicate(), "grain_size": grain_size.duplicate(), 
			"grain_tex_index": grain_tex_index.duplicate(), "grain_create_point": grain_create_point.duplicate(), 
			"grain_unit_axis": grain_unit_axis.duplicate(), "grain_local_pos": grain_local_pos.duplicate(), 
			"grain_velocity": grain_velocity.duplicate(), "grain_rot": grain_rot.duplicate(), 
			"grain_drop_y": grain_drop_y.duplicate(), "grain_drop_vel": grain_drop_vel.duplicate(), 
			"grain_color": grain_color.duplicate(), "grain_center": grain_center.duplicate(), 
			"grain_axis_x": grain_axis_x.duplicate(), "grain_axis_y": grain_axis_y.duplicate(), 
			"grain_normal": grain_normal.duplicate(), "grain_camera_distance": grain_camera_distance.duplicate(), 
			"_draw_order": _draw_order.duplicate(), "draw_keys": draw_keys.duplicate(), "entries": PackedFloat32Array(), 
			"bounds": bounds}


	func live_grains() -> int:
		return grains.alive_count() if native else alive.size()


	func _reset_grain(slot: int) -> void :
		grain_color[slot] = Color.WHITE
		grain_curr_life[slot] = 0.0
		grain_drop_vel[slot] = 0.0
		grain_drop_y[slot] = 0.0
		grain_life[slot] = _random_range(life_min, life_max)
		grain_size[slot] = _random_range(size_min, size_max)
		grain_tex_index[slot] = 0


	static func _random_range(low: float, high: float) -> float:
		return low + (high - low) * float(randi() % 100) / 100.0


	func tick(dt: float) -> bool:
		if not super (dt):
			return false
		var perf_start: = Time.get_ticks_usec() if KoPerfMonitor.on else 0

		var distance: = (fx.camera_eye - bundle.pos).length()
		if distance > 30.0:
			lod_count = int(count / 3.0)
		else:
			lod_count = int(count * 1 / 3.0 + (count * 2 / 3.0) * ((30.0 - distance) / 30.0))
		curr_create_delay += dt

		if shape != null:
			var frame: = curr_life * mesh_fps
			if shape.whole_frames != 0.0:
				frame -= float(int(frame / shape.whole_frames)) * shape.whole_frames
			shape.frame = frame
			var scale: = Vector3.ONE * (bundle.target_scale if bundle.depend_scale else 1.0)
			scale = Vector3(maxf(scale.x, 0.0), maxf(scale.y, 0.0), maxf(scale.z, 0.0))
			curr_velocity += acceleration * dt
			shape_pos += curr_velocity * dt
			var parent: = KoD3D.mul(KoD3D.rotation(rot_velocity * curr_life), KoD3D.scale(scale))
			parent.origin = shape_pos
			shape.parent = parent
			shape.tick(dt)
			curr_pos = shape.center_pos()
			emitter_dir = KoD3D.normalized(curr_pos - prev_shape_pos)
			prev_shape_pos = curr_pos
		else:
			curr_velocity += acceleration * dt
			curr_pos += curr_velocity * dt
			emitter_dir = KoD3D.normalized(curr_velocity) if curr_velocity.length() != 0.0\
			else Vector3(0.0, 0.0, 1.0)


		if curr_create_delay >= create_delay and state == KoFx.PART_LIVE:
			curr_create_delay = 0.0
			if native:
				var born: int = grains.emit(lod_count, emitter_dir, bundle.dir, bundle.pos, curr_pos, bundle.target_scale, 
					bundle.depend_scale, shape != null, shape.scale if shape != null else Vector3.ZERO)
				if KoPerfMonitor.on: KoPerfMonitor.fx_births += born
			else:
				_create_particles()
		var perf_grain: = KoPerfMonitor.fx_emit_done(perf_start) if perf_start != 0 else 0

		if native:

			var deaths: int = grains.tick(dt, fx._view_right, fx._view_up, fx.camera_eye, not bundle.owner_hidden)
			if KoPerfMonitor.on: KoPerfMonitor.fx_deaths += deaths
		else:
			_tick_grains(dt)
		if perf_grain != 0: KoPerfMonitor.fx_grains_done(perf_grain, live_grains(), additive(), materials.size() > 1, bundle.plug)
		return true


	func _create_particles() -> void :
		if alive.size() > lod_count:
			return
		if emit_type != KoFx.EMIT_SPREAD and emit_type != KoFx.EMIT_GATHER:
			return

		var emit: = _emit_axis()
		var to_emit: = KoD3D.rotation_between(Vector3(0.0, 0.0, 1.0), emit)
		for _i in num_create:
			if dead.is_empty():
				break
			var slot: = dead[0]
			dead.remove_at(0)
			_emit(slot, emit, to_emit)
			alive.append(slot)
			if KoPerfMonitor.on: KoPerfMonitor.fx_births += 1


	func _emit_axis() -> Vector3:
		var forward: = Vector3(0.0, 0.0, 1.0)
		var part_dir: = KoD3D.rotate_by(emitter_dir, forward, bundle.dir)
		if part_dir.length() != 0.0:
			return KoD3D.rotate_by(emit_dir, forward, part_dir)
		return emit_dir


	func _emit(slot: int, emit: Vector3, to_emit: Transform3D) -> void :
		var direction: = Vector3.ZERO
		if emit_type == KoFx.EMIT_SPREAD:
			var angle_xz: = 0.0
			if emit_angle != 0.0 and int(emit_angle) != 0:
				angle_xz = float(randi() % int(emit_angle)) - emit_angle / 2.0
			var axis_z: = float(randi() % 360)
			direction = Vector3(sin(deg_to_rad(angle_xz)), 0.0, cos(deg_to_rad(angle_xz)))
			direction = KoD3D.normalized(KoD3D.rotation_z(axis_z) * direction)
		else:
			direction = gather_point

		direction = to_emit * direction
		grain_unit_axis[slot] = KoD3D.normalized(emit)

		var scale: = bundle.target_scale
		if emit_type == KoFx.EMIT_SPREAD:
			grain_velocity[slot] = direction * emit_velocity
		if bundle.depend_scale:
			grain_size[slot] *= scale
			grain_velocity[slot] *= scale

		var low: = range_min
		var high: = range_max
		if shape != null:
			low *= shape.scale
			high *= shape.scale
		elif bundle.depend_scale:
			low *= scale
			high *= scale
		var create: = Vector3(
			low.x + (high.x - low.x) * (float(randi() % 100) / 100.0), 
			low.y + (high.y - low.y) * (float(randi() % 100) / 100.0), 
			low.z + (high.z - low.z) * (float(randi() % 100) / 100.0))
		create = to_emit * create
		grain_create_point[slot] = bundle.pos + curr_pos
		grain_local_pos[slot] = create

		if emit_type == KoFx.EMIT_GATHER:
			grain_velocity[slot] = KoD3D.normalized(direction - create) * emit_velocity


	func _destroy(index: int) -> void :
		var slot: = alive[index]
		alive.remove_at(index)
		dead.append(slot)
		if KoPerfMonitor.on: KoPerfMonitor.fx_deaths += 1
		_reset_grain(slot)
		grain_local_pos[slot] = Vector3.ZERO





	func _tick_grains(dt: float) -> void :
		var right: = fx._view_right
		var up: = fx._view_up
		var eye: = fx.camera_eye
		var drawn: = not bundle.owner_hidden
		var keep_normal: = not (self is FxShaderParticles)
		var colored: = change_color
		var fade_in_: = fade_in
		var fade_out_: = fade_out
		var rotation: = tex_rot
		var grow_x: = scale_vel_x
		var grow_y: = scale_vel_y
		var spin: = emit_rot_velocity
		var fall: = gravity
		var frames_per_second: = fps
		var frames: = tex_count
		var index: = 0
		while index < alive.size():
			var slot: = alive[index]
			var curr_life: = grain_curr_life[slot]
			var life: = grain_life[slot]
			if colored and curr_life >= life:
				_destroy(index)
				continue
			if not colored and curr_life >= fade_in_ + life + fade_out_:
				_destroy(index)
				continue

			var rot: = grain_rot[slot]
			var drop_y: = grain_drop_y[slot]
			if drawn:


				var world: = grain_local_pos[slot]
				var unit_axis: = grain_unit_axis[slot]
				if rot != 0.0 and unit_axis != Vector3.ZERO:
					world = Basis(unit_axis, rot) * world
				world = grain_create_point[slot] + world
				world.y -= drop_y


				var angle: = rotation * curr_life
				var cosine: = cos(angle)
				var sine: = sin(angle)
				var size: = grain_size[slot]
				var size_x: = maxf(size + grow_x * curr_life, 0.0)
				var size_y: = maxf(size + grow_y * curr_life, 0.0)
				var axis_x: = right * (size_x * cosine) + up * (size_x * sine)
				var axis_y: = right * ( - size_y * sine) + up * (size_y * cosine)


				var normal: = axis_x.cross(axis_y).normalized()
				grain_center[slot] = world
				grain_axis_x[slot] = axis_x
				grain_axis_y[slot] = axis_y
				if keep_normal:
					grain_normal[slot] = normal
				var corner0: = world + axis_y * 0.5 - axis_x * 0.5
				grain_camera_distance[slot] = normal.dot(corner0 - eye)

				if colored:
					var key: = mini(int(curr_life * float(KoFx.KEY_COLOR_COUNT) / life), KoFx.KEY_COLOR_COUNT - 1)
					grain_color[slot] = KoD3D.argb(int(colors[key]) if key < colors.size() else 4294967295)
				elif curr_life <= fade_in_:
					grain_color[slot] = Color(1.0, 1.0, 1.0, KoD3D.alpha_byte(curr_life / fade_in_))
				elif curr_life < fade_in_ + life:
					grain_color[slot] = Color.WHITE
				elif curr_life < fade_in_ + life + fade_out_:
					grain_color[slot] = Color(1.0, 1.0, 1.0, 
						KoD3D.alpha_byte((fade_in_ + life + fade_out_ - curr_life) / fade_out_))
				else:
					grain_color[slot] = Color(1.0, 1.0, 1.0, 0.0)

			grain_local_pos[slot] += grain_velocity[slot] * dt
			grain_rot[slot] = rot + dt * spin
			var drop_vel: = grain_drop_vel[slot] + fall * dt
			grain_drop_vel[slot] = drop_vel
			grain_drop_y[slot] = drop_y + drop_vel * dt
			curr_life += dt
			grain_curr_life[slot] = curr_life
			if drawn:
				grain_tex_index[slot] = int(curr_life * frames_per_second) % frames if frames > 0 else 0
			index += 1

	func is_dead() -> bool:
		return live_grains() == 0




	func render() -> void :
		var perf_start: = Time.get_ticks_usec() if KoPerfMonitor.on else 0
		if native:

			if not grains.sort_draw(false):
				hide()
				return
		elif not _sort_draw():
			return
		if perf_start != 0: KoPerfMonitor.fx_render_usec += Time.get_ticks_usec() - perf_start
		if not alpha:
			var drawn: int = grains.get_draw_keys().size() if native else _draw_order.size()
			var whole: Array[PackedInt32Array] = [PackedInt32Array(range(drawn))]
			build(whole)
			return
		if native:
			KoFx._native_add_particles(self)
			return
		var entry: = AlphaEntry.new()
		entry.additive = additive()
		entry.particles = self
		entry.bounds = bounds
		KoFx.alpha_add(entry)



	func _sort_draw() -> bool:


		var alive_count: = alive.size()
		_draw_order.resize(alive_count)
		var drawn: = 0
		var low: = Vector3(INF, INF, INF)
		var high: = Vector3( - INF, - INF, - INF)
		for index in alive_count:
			var slot: = alive[index]
			if grain_tex_index[slot] < tex_count:
				_draw_order[drawn] = Vector2( - grain_camera_distance[slot], index)
				drawn += 1
				var extent: = (grain_axis_x[slot].abs() + grain_axis_y[slot].abs()) * 0.5
				var center: = grain_center[slot]
				var scene_center: = Vector3(center.x, center.y, - center.z)
				low = low.min(scene_center - extent)
				high = high.max(scene_center + extent)
		_draw_order.resize(drawn)
		if _draw_order.is_empty():
			hide()
			return false
		bounds = AABB(low, high - low)
		_draw_order.sort()
		draw_keys.resize(_draw_order.size())
		for position in _draw_order.size():
			draw_keys[position] = - _draw_order[position].x
		return true









	func build(runs: Array[PackedInt32Array]) -> Array:
		var perf_start: = Time.get_ticks_usec() if KoPerfMonitor.on else 0
		var placed: = []
		var slot: = 0
		var sequential: = materials.size() > 1
		var keys: PackedFloat32Array = grains.get_draw_keys() if native else draw_keys
		if sequential and fx.two_pass_particles_whole:
			var whole: Array[PackedInt32Array] = [PackedInt32Array(range(keys.size()))]
			runs = whole
			sequential = false
		for run in runs:


			var order: = run
			var layers: = PackedInt32Array()
			if sequential and native:
				var packed: PackedInt32Array = grains.run_layers(run, fx._view_eye, fx._view_right, fx._view_up, 
					fx._view_look, fx._view_near)
				order = packed.slice(0, run.size())
				layers = packed.slice(run.size())
			elif sequential:
				var rects: = PackedFloat32Array()
				for position in run:
					var grain_slot: = alive[int(_draw_order[position].y)]
					var center: = grain_center[grain_slot]
					var half_x: = grain_axis_x[grain_slot] * 0.5
					var half_y: = grain_axis_y[grain_slot] * 0.5
					fx.append_view_rect(rects, PackedVector3Array([center - half_x + half_y, 
						center + half_x + half_y, center + half_x - half_y, center - half_x - half_y]))
				var run_layers: = KoFx.overlap_layers(rects)
				var slots: Array[Vector2i] = []
				for index in run.size():
					slots.append(Vector2i(run_layers[index], index))
				slots.sort()
				order = PackedInt32Array()
				for entry in slots:
					order.append(run[entry.y])
					layers.append(entry.x)

			var first: = slot
			var layer: = 0
			var start: = 0
			while start < order.size():

				var end: = order.size()
				if sequential:
					layer = layers[start]
					end = start + 1
					while end < order.size() and layers[end] == layer:
						end += 1
				var instances: = _slot_instances(first + layer, end - start)
				if native:
					_upload(first + layer, grains.instance_buffer(order, start, end, instances), end - start)
					start = end
					continue
				var buffer: = PackedFloat32Array()
				buffer.resize(instances * INSTANCE_FLOATS)
				var at: = 0
				for index in range(start, end):
					var grain_slot: = alive[int(_draw_order[order[index]].y)]
					var axis_x: = grain_axis_x[grain_slot]
					var axis_y: = grain_axis_y[grain_slot]
					var center: = grain_center[grain_slot]
					var normal: = grain_normal[grain_slot]
					if normal == Vector3.ZERO:
						normal = Vector3(0.0, 0.0, 1.0)
					var color: = grain_color[grain_slot]
					var tex_index: = grain_tex_index[grain_slot]


					buffer[at] = axis_x.x
					buffer[at + 1] = axis_y.x
					buffer[at + 2] = - normal.x
					buffer[at + 3] = center.x
					buffer[at + 4] = axis_x.y
					buffer[at + 5] = axis_y.y
					buffer[at + 6] = - normal.y
					buffer[at + 7] = center.y
					buffer[at + 8] = - axis_x.z
					buffer[at + 9] = - axis_y.z
					buffer[at + 10] = normal.z
					buffer[at + 11] = - center.z
					buffer[at + 12] = color.r
					buffer[at + 13] = color.g
					buffer[at + 14] = color.b
					buffer[at + 15] = color.a
					buffer[at + 16] = float(tex_index)
					buffer[at + 17] = 1.0 if textured(tex_index) else 0.0
					at += INSTANCE_FLOATS
				_upload(first + layer, buffer, end - start)
				start = end
			slot = first + layer + 1

			var nodes: = layer_nodes.slot_nodes(first)
			if slot - first > 1:
				nodes = []
				for index in range(first, slot):
					nodes.append_array(layer_nodes.slot_nodes(index))
			placed.append([nodes, keys[run[0]]])
		layer_nodes.show(slot)
		layer_nodes.set_bounds(grains.get_bounds() if native else bounds)
		if perf_start != 0: KoPerfMonitor.fx_build_usec += Time.get_ticks_usec() - perf_start
		return placed



	func _slot_instances(layer: int, needed: int) -> int:
		var multimesh: MultiMesh = layer_nodes.resource(layer)
		var instances: = KoFx.slot_capacity(multimesh.instance_count, needed, maxi(count, 1))
		if instances != multimesh.instance_count:
			multimesh.instance_count = instances
		return instances

	func _upload(layer: int, buffer: PackedFloat32Array, written: int) -> void :
		var multimesh: MultiMesh = layer_nodes.resource(layer)
		multimesh.buffer = buffer
		multimesh.visible_instance_count = written

	func hide() -> void :
		layer_nodes.show(0)


	func drawn_count() -> int:
		return layer_nodes.drawn_count()

	func layer_sets() -> Array:
		return [layer_nodes] if layer_nodes != null else []











class FxShaderParticles extends FxParticles:


	const ENTRY_FLOATS: = 16



	var entries: PackedFloat32Array

	var pool: FxParticlePool


	var clustered: bool
	var groups: int


	static func drawn_by_shader(data: Dictionary) -> bool:
		return bool(data.get("alpha", true)) and KoMaterial.fx_pass_shaders(int(data.get("src_blend", 2)), 
			int(data.get("dst_blend", 2))).size() == 1


	func _setup_drawing(data: Dictionary) -> void :
		pool = fx.particle_pool(data, self)
		materials = [pool.material]

	func _fresh_slots() -> void :
		super ()
		entries = PackedFloat32Array()
		clustered = false
		groups = 0


	func release() -> void :
		pool.users -= 1
		if pool.users == 0:
			pool.unused_msec = Time.get_ticks_msec()




	func render() -> void :
		var perf_start: = Time.get_ticks_usec() if KoPerfMonitor.on else 0
		if native:

			if not grains.sort_draw(true):
				hide()
				return
			if perf_start != 0: KoPerfMonitor.fx_render_usec += Time.get_ticks_usec() - perf_start
			clustered = true
			KoFx._native_add_particles(self)
			return
		if not _sort_draw():
			return
		clustered = true
		entries.resize(_draw_order.size() * ENTRY_FLOATS)

		var has_texture: = texture != null
		var all_frames: = missing.is_empty()
		for position in _draw_order.size():
			var slot: = alive[int(_draw_order[position].y)]
			var axis_x: = grain_axis_x[slot]
			var axis_y: = grain_axis_y[slot]
			var center: = grain_center[slot]
			var color: = grain_color[slot]
			var tex_index: = grain_tex_index[slot]
			var at: = position * ENTRY_FLOATS
			entries[at] = axis_x.x
			entries[at + 1] = axis_x.y
			entries[at + 2] = - axis_x.z
			entries[at + 3] = float(tex_index)
			entries[at + 4] = axis_y.x
			entries[at + 5] = axis_y.y
			entries[at + 6] = - axis_y.z
			entries[at + 7] = 1.0 if has_texture and (all_frames or not missing.has(tex_index)) else 0.0
			entries[at + 8] = center.x
			entries[at + 9] = center.y
			entries[at + 10] = - center.z
			entries[at + 12] = color.r
			entries[at + 13] = color.g
			entries[at + 14] = color.b
			entries[at + 15] = color.a
		if perf_start != 0: KoPerfMonitor.fx_render_usec += Time.get_ticks_usec() - perf_start
		var entry: = AlphaEntry.new()
		entry.additive = additive()
		entry.particles = self
		entry.bounds = bounds
		KoFx.alpha_add(entry)


	func hide() -> void :
		clustered = false


	func drawn_count() -> int:
		if not clustered:
			return 0
		return int(grains.get_groups()) if native else groups

	func grain_state() -> Dictionary:
		var current: = super ()
		if not native:
			current["entries"] = entries.duplicate()
		return current








class FxParticlePool:

	const ORDER_WIDTH: = 1024

	const ENTRY_TEXELS: = 4

	var fx: KoFx

	var capacity: int
	var material: ShaderMaterial
	var _order: = PackedFloat32Array()
	var _order_texture: ImageTexture

	var _cluster_entries: = PackedFloat32Array()
	var _cluster_starts: = PackedInt32Array()
	var _nodes: Array[MultiMeshInstance3D] = []
	var _shown: = 0


	var _node_instances: = PackedInt32Array()
	var _node_visible: = PackedInt32Array()
	var _node_offset: = PackedFloat32Array()



	var native_pool = null


	var users: = 0
	var unused_msec: = 0


	var peak: = 0

	func _init(owner: KoFx, part: FxShaderParticles) -> void :
		fx = owner
		capacity = maxi(part.count, 1)
		material = KoMaterial.fx_grain_material(part.texture, part.src_blend, part.dst_blend)
		_order.resize(ORDER_WIDTH * 4)
		_order_texture = ImageTexture.create_from_image(_order_image())
		material.set_shader_parameter("fx_order", _order_texture)
		if part.native:
			native_pool = ClassDB.instantiate("KoFxPool")
			native_pool.setup(owner, material, capacity, KoFx._quad, _order_texture, ORDER_WIDTH, ENTRY_TEXELS)
			_order = PackedFloat32Array()

	func _order_image() -> Image:
		return Image.create_from_data(ORDER_WIDTH, _order.size() / (ORDER_WIDTH * 4), false, Image.FORMAT_RGBAF, 
			_order.to_byte_array())


	func idle() -> bool:
		if native_pool != null:
			return native_pool.shown_count() == 0
		return _shown == 0 and not KoFx._particle_pools_shown.has(self) and not KoFx._particle_pools_drawn.has(self)



	func take_peak() -> int:
		if native_pool != null:
			return native_pool.take_peak()
		var taken: = peak
		peak = _shown
		return taken



	func trim_nodes(keep: int) -> void :
		if native_pool != null:
			native_pool.trim_nodes(keep)
			return
		if keep < _shown:
			push_error("FxParticlePool.trim_nodes: keep gosterilen kume sayisinin altinda")
			return
		while _nodes.size() > keep:
			_nodes.pop_back().queue_free()
		_node_instances.resize(_nodes.size())
		_node_visible.resize(_nodes.size())
		_node_offset.resize(_nodes.size())


	func release() -> void :
		trim_nodes(0)
		native_pool = null





	func add_runs(all_entries: PackedFloat32Array, starts: PackedInt32Array, keys: PackedFloat32Array, bounds: AABB, 
			distance: float) -> void :
		if _cluster_starts.is_empty():
			KoFx._particle_pools_drawn.append(self)
		var base: = _cluster_entries.size() / FxShaderParticles.ENTRY_FLOATS
		_cluster_entries.append_array(all_entries)
		var total: = all_entries.size() / FxShaderParticles.ENTRY_FLOATS
		var run_count: = starts.size()
		for run in run_count:
			var start: = starts[run]
			var count: = (starts[run + 1] if run + 1 < run_count else total) - start
			var index: = _cluster_starts.size()
			_cluster_starts.append(base + start)
			while _nodes.size() <= index:
				_make_node()
			var node: = _nodes[index]

			var instances: = KoFx.slot_capacity(_node_instances[index], count, capacity)
			if instances != _node_instances[index]:
				node.multimesh = KoFx.multimesh_runs(instances)
				_node_instances[index] = instances
				_node_visible[index] = node.multimesh.visible_instance_count
			if _node_visible[index] != count:
				node.multimesh.visible_instance_count = count
				_node_visible[index] = count
			node.custom_aabb = bounds

			if index >= _shown:
				node.visible = true

			var offset: = distance - keys[start]
			if _node_offset[index] != offset:
				node.sorting_offset = offset
				_node_offset[index] = offset


	func _make_node() -> void :
		var created: = MultiMeshInstance3D.new()
		created.multimesh = KoFx.multimesh_runs(0)
		var run: = material.duplicate() as ShaderMaterial
		run.set_shader_parameter("fx_run", _nodes.size())
		created.material_override = run

		created.sorting_use_aabb_center = false
		created.visible = false
		fx.add_child(created)
		_nodes.append(created)
		_node_instances.append(created.multimesh.instance_count)
		_node_visible.append(created.multimesh.visible_instance_count)
		_node_offset.append(created.sorting_offset)



	func finish_frame() -> void :
		var clusters: = _cluster_starts.size()
		if clusters > 0:
			var data: = PackedFloat32Array()
			data.resize(clusters * 4)
			for index in clusters:
				data[index * 4] = float(clusters + _cluster_starts[index] * ENTRY_TEXELS)
			data.append_array(_cluster_entries)
			var grown: = data.size() > _order.size()
			data.resize(ceili(float(data.size()) / (ORDER_WIDTH * 4)) * ORDER_WIDTH * 4 if grown else _order.size())
			_order = data
			if grown:
				_order_texture.set_image(_order_image())
			else:
				_order_texture.update(_order_image())
		for index in range(clusters, _shown):
			_nodes[index].visible = false
		_shown = clusters
		peak = maxi(peak, clusters)
		_cluster_entries.clear()
		_cluster_starts.clear()



class FxMesh extends FxPart:
	var shape: FxShapeRun
	var tex_move_dir: int
	var tex_move: Vector2
	var scale_vel: Vector3
	var scale_accel: Vector3
	var mesh_fps: float
	var unit_scale: Vector3
	var tex_loop: bool
	var color: = Color.WHITE
	var curr_scale_vel: = Vector3.ZERO

	var uv_offset: Vector2

	var part_nodes: Array = []


	var part_surfaces: Array = []
	var blend_materials: Array = []
	var opaque_materials: Array[ShaderMaterial] = []

	var part_lod: Array[bool] = []


	var _written: = PackedByteArray()
	var _written_color: = PackedColorArray()
	var _written_frame: = PackedInt32Array()
	var _written_textured: = PackedByteArray()
	var _written_uv: = PackedVector2Array()
	var _written_lod: = PackedFloat64Array()

	func _init(owner: FxBundleRun, data: Dictionary) -> void :
		tex_move_dir = int(data.get("tex_move_dir", 0))
		var move: Array = data.get("tex_move", [0.0, 0.0])
		tex_move = Vector2(float(move[0]), float(move[1]))
		scale_vel = KoFx.vector(data.get("scale_vel", []))
		scale_accel = KoFx.vector(data.get("scale_accel", []))
		mesh_fps = float(data.get("mesh_fps", 30.0))
		unit_scale = KoFx.vector(data.get("unit_scale", [1.0, 1.0, 1.0]))
		tex_loop = bool(data.get("tex_loop", false))

		shape = FxShapeRun.new(owner.fx, owner.fx.shape_data(str(data.get("shape", ""))), true, 
			float(data.get("fps", 30.0)), tex_loop)
		super (owner, data)
		var slots: = shape.part_count * 2
		_written.resize(slots)
		_written_color.resize(slots)
		_written_frame.resize(slots)
		_written_textured.resize(slots)
		_written_uv.resize(slots)
		_written_lod.resize(slots)
		for index in shape.part_count:
			var array: TextureLayered = shape.part_texture[index]
			var blend: = KoMaterial.fx_passes(array, src_blend, dst_blend)
			var opaque: = KoMaterial.fx_opaque(array)
			var mesh_name: = shape.part_mesh[index]
			var mesh_data: = fx.mesh(mesh_name)
			var has_lod: = mesh_data != null and mesh_data.has_meta("ko_lod")
			if has_lod:
				for material: ShaderMaterial in blend + [opaque]:
					KoStaticObjects.set_lod(material, mesh_data.get_meta("ko_lod"))
			part_lod.append(has_lod)
			blend_materials.append(blend)
			opaque_materials.append(opaque)
			var shared: = func() -> Resource: return mesh_data
			if blend.size() > 1 and mesh_data != null and KoFx.mesh_overlap_layered(owner.move_type):
				part_nodes.append([FxLayerNodes.new(owner.root, blend, 
					func() -> Resource: return KoStreamMesh.new()), FxLayerNodes.new(owner.root, [opaque], shared)])
				part_surfaces.append(owner.fx.mesh_surface(mesh_name))
			else:
				part_nodes.append([FxLayerNodes.new(owner.root, blend, shared), 
					FxLayerNodes.new(owner.root, [opaque], shared)])
				part_surfaces.append([])

	func renew() -> void :
		uv_offset = Vector2()
		shape.renew()
		super ()


	func init_part() -> void :
		super ()
		color = Color.WHITE
		curr_velocity = velocity
		curr_pos = pos
		curr_scale_vel = scale_vel
		if shape != null:
			shape.set_position(pos + bundle.pos)


	func start_part() -> void :
		color = Color.WHITE
		super ()


	func tick(dt: float) -> bool:
		if not super (dt):
			return false
		if curr_life <= fade_in:
			color = Color(1.0, 1.0, 1.0, KoD3D.alpha_byte(curr_life / fade_in))
		elif color != Color.WHITE and curr_life < fade_in + life:
			color = Color.WHITE
		if state == KoFx.PART_DYING:
			var total: = fade_in + life + fade_out
			color = Color(1.0, 1.0, 1.0, 0.0 if curr_life >= total\
			else KoD3D.alpha_byte((total - curr_life) / fade_out))

		var frame: = curr_life * mesh_fps
		if frame > shape.whole_frames - 1.0:
			frame = shape.whole_frames - 1.0
		shape.frame = frame

		if tex_move_dir > 0:
			uv_offset += tex_move * dt


		curr_scale_vel += scale_accel * curr_life
		curr_velocity += acceleration * dt
		curr_pos += curr_velocity * dt

		var view: = not bundle.owner_hidden
		if view or shape.counts_frames:

			var bundle_rotation: = KoD3D.bundle_rotation(bundle.dir)
			var parent: = KoD3D.mul(KoD3D.rotation(rot_velocity * curr_life), bundle_rotation)
			var scale: = curr_scale_vel * curr_life + unit_scale
			if bundle.depend_scale:
				scale *= bundle.target_scale
			scale = Vector3(maxf(scale.x, 0.0), maxf(scale.y, 0.0), maxf(scale.z, 0.0))
			parent = KoD3D.mul(parent, KoD3D.scale(scale))
			parent.origin = bundle_rotation * curr_pos + bundle.pos
			shape.parent = parent
		shape.tick(dt, view)
		return true

	func is_dead() -> bool:
		return curr_life >= fade_in + life + fade_out


	func render() -> void :
		var blended: = alpha or state == KoFx.PART_DYING or curr_life < fade_in
		for index in shape.part_count:
			var nodes: Array = part_nodes[index]
			var blend_nodes: FxLayerNodes = nodes[0]
			var opaque_nodes: FxLayerNodes = nodes[1]
			var frame: = -1
			var visible: = shape.part_outside[index] == 0
			var textures: = shape.part_tex_count[index]
			if visible and textures > 0:
				frame = int(shape.part_tex_index[index])
				if shape.tex_loop:
					frame = frame % textures
				visible = frame >= 0 and frame < textures\
				and shape.part_texture[index] != null and not shape.part_missing[index].has(frame)
			var world: = shape.part_world[index]
			var surface: Array = part_surfaces[index]
			if visible and blended and not surface.is_empty():
				var local: PackedVector3Array = surface[1]
				var corners: = PackedVector3Array()
				corners.resize(local.size())
				for corner in local.size():
					corners[corner] = world * local[corner]
				blend_nodes.draw_surface(fx, surface[0], corners, false, surface[2])
			else:
				blend_nodes.show(1 if visible and blended else 0)
			opaque_nodes.show(1 if visible and not blended else 0)
			var transform: = KoFx.to_scene_transform(world)
			blend_nodes.set_transform(transform)
			opaque_nodes.set_transform(transform)

			var lod_value: = (world.origin - fx.camera_eye).length() * fx.camera_fov
			var layer: = maxi(frame, 0)
			var has_frames: = textures > 0
			var slot: = index * 2 + (0 if blended else 1)
			var known: = _written[slot] == 1
			var write_fx: = not known or _written_color[slot] != color or _written_frame[slot] != layer\
			or (_written_textured[slot] == 1) != has_frames
			var write_uv: = not known or _written_uv[slot] != uv_offset
			var write_lod: = part_lod[index] and ( not known or _written_lod[slot] != lod_value)
			if write_fx or write_uv or write_lod:
				var materials: Array = blend_materials[index] if blended else [opaque_materials[index]]
				for material: ShaderMaterial in materials:
					if write_fx:
						KoMaterial.set_fx(material, color, layer, has_frames)
					if write_uv:
						KoMaterial.set_fx_uv_offset(material, uv_offset)
					if write_lod:
						material.set_shader_parameter("lod_value", lod_value)
				_written[slot] = 1
				_written_color[slot] = color
				_written_frame[slot] = layer
				_written_textured[slot] = 1 if has_frames else 0
				_written_uv[slot] = uv_offset
				_written_lod[slot] = lod_value
			if visible and blended:

				var low: = shape.part_min[index]
				var high: = shape.part_max[index]
				var middle: = (low + high) * 0.5
				var box: = AABB(low, high - low)
				alpha_submit(blend_nodes, (fx.camera_eye - world * middle).length(), 
					KoFx.to_scene_transform(world) * KoFx.scene_box(box))

	func hide() -> void :
		for nodes: Array in part_nodes:
			(nodes[0] as FxLayerNodes).show(0)
			(nodes[1] as FxLayerNodes).show(0)

	func drawn_count() -> int:
		var total: = 0
		for nodes: Array in part_nodes:
			total += (nodes[0] as FxLayerNodes).drawn_count() + (nodes[1] as FxLayerNodes).drawn_count()
		return total

	func layer_sets() -> Array:
		var sets: = []
		for nodes: Array in part_nodes:
			sets.append_array(nodes)
		return sets



class FxShapeRun:
	var fx: KoFx

	var position: Vector3
	var rotation: Quaternion
	var scale: Vector3
	var matrix: Transform3D
	var parent: Transform3D
	var final: Transform3D
	var frame: float
	var frame_cur: float
	var whole_frames: float

	var _data_position: Vector3
	var _data_rotation: Quaternion
	var _data_scale: Vector3


	var drawn: bool
	var counts_frames: = false
	var key_pos: FxAnimKey
	var key_rot: FxAnimKey
	var key_scale: FxAnimKey



	var part_count: = 0
	var part_mesh: = PackedStringArray()
	var part_pivot: = PackedVector3Array()
	var part_min: = PackedVector3Array()
	var part_max: = PackedVector3Array()
	var part_radius: = PackedFloat64Array()
	var part_texture: Array[TextureLayered] = []
	var part_tex_count: = PackedInt32Array()
	var part_missing: Array[Dictionary] = []
	var part_tex_fps: = PackedFloat64Array()
	var tex_loop: bool
	var part_tex_index: = PackedFloat64Array()
	var part_world: Array[Transform3D] = []
	var part_outside: = PackedByteArray()

	func _init(owner: KoFx, data: Dictionary, drawn_shape: bool, part_fps: float = 0.0, 
			part_loop: bool = true) -> void :
		fx = owner
		drawn = drawn_shape
		_data_position = KoFx.vector(data.get("pos", []))
		var rot: Array = data.get("rot", [0.0, 0.0, 0.0, 1.0])
		_data_rotation = Quaternion(float(rot[0]), float(rot[1]), float(rot[2]), float(rot[3]))
		_data_scale = KoFx.vector(data.get("scale", [1.0, 1.0, 1.0]))
		whole_frames = float(data.get("whole_frames", 0.0))
		key_pos = FxAnimKey.new(data.get("key_pos", {}), false)
		key_rot = FxAnimKey.new(data.get("key_rot", {}), true)
		key_scale = FxAnimKey.new(data.get("key_scale", {}), false)
		tex_loop = part_loop
		for part: Dictionary in data.get("parts", []):
			var missing: = {}
			for index in part.get("tex_missing", []):
				missing[int(index)] = true
			var low: = KoFx.vector(part.get("min", []))
			var high: = KoFx.vector(part.get("max", []))
			part_mesh.append(str(part.get("mesh", "")))
			part_pivot.append(KoFx.vector(part.get("pivot", [])))
			part_min.append(low)
			part_max.append(high)
			part_radius.append((high - low).length() * 0.5)
			part_texture.append(owner.texture_array(str(part.get("tex", ""))) if drawn else null)
			part_tex_count.append(int(part.get("tex_count", 0)))
			part_missing.append(missing)
			part_tex_fps.append(part_fps if drawn else float(part.get("tex_fps", 10.0)))
			counts_frames = counts_frames or (drawn and int(part.get("tex_count", 0)) > 1)
		part_count = part_mesh.size()
		renew()



	func renew() -> void :
		position = _data_position
		rotation = _data_rotation
		scale = _data_scale
		parent = Transform3D()
		final = Transform3D()
		frame = 0.0
		frame_cur = 0.0
		part_tex_index.resize(part_count)
		part_tex_index.fill(0.0)
		part_world.resize(part_count)
		part_world.fill(Transform3D())
		part_outside.resize(part_count)
		part_outside.fill(1)
		_recalc()


	func set_position(value: Vector3) -> void :
		position = value
		_recalc()

	func _recalc() -> void :
		matrix = KoD3D.scale(scale)
		if rotation.w != 0.0:
			matrix = KoD3D.mul(matrix, KoD3D.from_quaternion(rotation))
		matrix.origin = position







	func tick(dt: float, view: bool = true) -> void :
		frame_cur = frame + dt
		if frame_cur < 0.0:
			frame_cur = 0.0
		if frame_cur >= whole_frames:
			frame_cur = 0.0
		var changed: = false
		var value: Variant = key_pos.vector_at(frame_cur)
		if value != null:
			position = value
			changed = true
		value = key_rot.quaternion_at(frame_cur)
		if value != null:
			rotation = value
			changed = true
		value = key_scale.vector_at(frame_cur)
		if value != null:
			scale = value
			changed = true
		if changed:
			_recalc()

		if not view and not counts_frames:
			return
		final = KoD3D.mul(matrix, parent)
		for index in part_count:
			var origin: Vector3
			if view:
				var world: = KoD3D.mul(Transform3D(Basis.IDENTITY, part_pivot[index]), final)
				part_world[index] = world
				origin = world.origin
			elif part_tex_count[index] > 1:
				origin = final * part_pivot[index]
			else:
				continue
			if not drawn:
				continue

			var outside: = fx.out_of_frustum(origin, part_radius[index] * 3.0)
			part_outside[index] = 1 if outside else 0
			if not outside and part_tex_count[index] > 1:
				part_tex_index[index] += dt * part_tex_fps[index]


	func center_pos() -> Vector3:
		if final.basis.determinant() == 0.0:
			return Vector3(NAN, NAN, NAN)
		var inverse: = final.affine_inverse()
		var low: = Vector3(INF, INF, INF)
		var high: = Vector3( - INF, - INF, - INF)
		for index in part_count:
			var world: = part_world[index]
			var corner_min: Vector3 = inverse * (world * part_min[index])
			var corner_max: Vector3 = inverse * (world * part_max[index])
			low = Vector3(minf(low.x, corner_min.x), minf(low.y, corner_min.y), minf(low.z, corner_min.z))
			high = Vector3(maxf(high.x, corner_max.x), maxf(high.y, corner_max.y), maxf(high.z, corner_max.z))
		var world_min: = final * low
		var world_max: = final * high
		return world_min + (world_max - world_min) * 0.5





class FxAnimKey:
	var rate: float
	var count: int
	var vectors: = PackedVector3Array()
	var quaternions: Array[Quaternion] = []

	func _init(key: Dictionary, quaternion: bool) -> void :
		var values: Array = key.get("values", [])
		count = values.size()
		rate = float(key.get("rate", 30.0))
		for value: Array in values:
			if quaternion:
				quaternions.append(KoFx._quaternion(value))
			else:
				vectors.append(KoFx.vector(value))


	func _index(frame: float) -> int:
		if count <= 0 or rate == 0.0:
			return -1
		var index: = int(frame * (rate / 30.0))
		return index if index >= 0 and index <= count else -1


	func _ratio(frame: float, index: int) -> float:
		if index == count:
			return 0.0
		var step: = 30.0 / rate
		return (frame - index * step) / step


	func vector_at(frame: float) -> Variant:
		var index: = _index(frame)
		if index < 0:
			return null
		var ratio: = _ratio(frame, index)
		var current: = vectors[mini(index, count - 1)]
		if ratio == 0.0:
			return current
		var next: = vectors[mini(index + 1, count - 1)]
		return current * (1.0 - ratio) + next * ratio


	func quaternion_at(frame: float) -> Variant:
		var index: = _index(frame)
		if index < 0:
			return null
		var ratio: = _ratio(frame, index)
		var current: = quaternions[mini(index, count - 1)]
		if ratio == 0.0:
			return current
		return KoD3D.slerp(current, quaternions[mini(index + 1, count - 1)], ratio)

static func _quaternion(values: Array) -> Quaternion:
	return Quaternion(float(values[0]), float(values[1]), float(values[2]), float(values[3]))

static func vector(values: Array) -> Vector3:
	if values.size() < 3:
		return Vector3.ZERO
	return Vector3(float(values[0]), float(values[1]), float(values[2]))


static func matrix_rows(values: Array) -> Transform3D:
	if values.size() < 16:
		return Transform3D()
	return Transform3D(Vector3(values[0], values[1], values[2]), Vector3(values[4], values[5], values[6]), 
		Vector3(values[8], values[9], values[10]), Vector3(values[12], values[13], values[14]))


static func scene_bounds(points: Variant) -> AABB:
	var box: = AABB(KoWorld.to_scene(points[0]), Vector3.ZERO)
	for point: Vector3 in points:
		box = box.expand(KoWorld.to_scene(point))
	return box


static func scene_box(box: AABB) -> AABB:
	return AABB(Vector3(box.position.x, box.position.y, - box.end.z), box.size)


static func to_scene_transform(world: Transform3D) -> Transform3D:
	return KoWorld.SCENE_FLIP * world * KoWorld.SCENE_FLIP


static func quad_transform(v0: Vector3, v1: Vector3, v3: Vector3) -> Transform3D:
	var axis_x: = v1 - v0
	var axis_y: = v0 - v3
	return quad_basis(axis_x, axis_y, v0 + axis_x * 0.5 - axis_y * 0.5)


static func quad_basis(axis_x: Vector3, axis_y: Vector3, center: Vector3) -> Transform3D:
	var normal: = KoD3D.normalized(KoD3D.cross(axis_x, axis_y))
	if normal == Vector3.ZERO:
		normal = Vector3(0.0, 0.0, 1.0)
	return Transform3D(axis_x, axis_y, normal, center)



static var _quad: = QuadMesh.new()


static func multimesh(instances: int, per_instance: bool) -> MultiMesh:
	var multimesh: = MultiMesh.new()
	multimesh.transform_format = MultiMesh.TRANSFORM_3D
	multimesh.use_colors = per_instance
	multimesh.use_custom_data = per_instance
	multimesh.mesh = _quad
	multimesh.instance_count = instances
	return multimesh



static func multimesh_runs(instances: int) -> MultiMesh:
	var runs: = multimesh(instances, false)
	var buffer: = PackedFloat32Array()
	buffer.resize(instances * 12)
	for index in instances:
		buffer[index * 12] = 1.0
		buffer[index * 12 + 5] = 1.0
		buffer[index * 12 + 10] = 1.0
	runs.buffer = buffer
	return runs





static func slot_capacity(current: int, needed: int, limit: int) -> int:
	if current >= needed:
		return current
	return mini(nearest_po2(needed), maxi(limit, needed))











static func overlap_layers(rects: PackedFloat32Array) -> PackedInt32Array:
	var count: = rects.size() / 4
	var layers: = PackedInt32Array()
	layers.resize(count)
	for index in count:
		var layer: = 0
		for other in index:
			if layers[other] < layer:
				continue
			if rects_overlap(rects, index, rects, other):
				layer = layers[other] + 1
		layers[index] = layer
	return layers













static func mesh_overlap_layered(move_type: int) -> bool:
	return move_type == MOVE_NONE







class FxLayerNodes:
	var parent: Node3D
	var materials: Array

	var make_resource: Callable
	var resources: Array[Resource] = []
	var layers: Array = []

	var shown: = 0
	var peak: = 0

	var built: = PackedInt32Array()


	var _transform: = Transform3D()
	var _transform_layers: = -1

	func _init(owner: Node3D, pass_materials: Array, maker: Callable) -> void :
		parent = owner
		materials = pass_materials
		make_resource = maker


	func resource(layer: int) -> Resource:
		while layers.size() <= layer:
			var data: Resource = make_resource.call()
			var nodes: Array[GeometryInstance3D] = []
			for pass_index in materials.size():
				var node: GeometryInstance3D
				if data is MultiMesh:
					var multimesh_node: = MultiMeshInstance3D.new()
					multimesh_node.multimesh = data
					node = multimesh_node
				else:
					var mesh_node: = MeshInstance3D.new()
					mesh_node.mesh = data
					node = mesh_node
				node.material_override = materials[pass_index]

				node.sorting_use_aabb_center = false
				node.visible = false
				parent.add_child(node)
				nodes.append(node)
			resources.append(data)
			layers.append(nodes)
		return resources[layer]



	func show(count: int) -> void :
		if count > 0:
			resource(count - 1)
		for layer in range(mini(count, shown), maxi(count, shown)):
			for node: GeometryInstance3D in layers[layer]:
				node.visible = layer < count
		shown = count
		peak = maxi(peak, count)




	func trim(keep: int) -> void :
		keep = maxi(keep, shown)
		if layers.size() > keep:
			for layer in range(keep, layers.size()):
				for node: GeometryInstance3D in layers[layer]:
					node.queue_free()
			layers.resize(keep)
			resources.resize(keep)
			built = PackedInt32Array()
		peak = shown


	func slot_nodes(layer: int) -> Array:
		return layers[layer]


	func drawn_count() -> int:
		return shown * materials.size()


	func drawn_nodes() -> Array:
		var nodes: = []
		for layer in shown:
			nodes.append_array(layers[layer])
		return nodes


	func set_transform(transform: Transform3D) -> void :
		if _transform_layers == layers.size() and transform == _transform:
			return
		_transform = transform
		_transform_layers = layers.size()
		for nodes: Array in layers:
			for node: GeometryInstance3D in nodes:
				node.transform = transform



	func set_bounds(bounds: AABB) -> void :
		for layer in shown:
			for node: GeometryInstance3D in layers[layer]:
				node.custom_aabb = bounds






	func draw_surface(fx: KoFx, arrays: Array, corners: PackedVector3Array, rebuild: bool, 
			format_flags: int = 0) -> void :
		var triangles: = corners.size() / 3
		var triangle_layers: = PackedInt32Array()
		triangle_layers.resize(triangles)
		if materials.size() > 1:
			var rects: = PackedFloat32Array()
			for triangle in triangles:
				fx.append_view_rect(rects, corners.slice(triangle * 3, triangle * 3 + 3))
			triangle_layers = KoFx.overlap_layers(rects)
		var count: = 0
		for layer in triangle_layers:
			count = maxi(count, layer + 1)
		show(count)
		if rebuild or triangle_layers != built:
			built = triangle_layers
			var indices: PackedInt32Array = arrays[Mesh.ARRAY_INDEX]
			for layer in count:
				var subset: = PackedInt32Array()
				for triangle in triangles:
					if triangle_layers[triangle] == layer:
						subset.append_array(indices.slice(triangle * 3, triangle * 3 + 3))
				var layer_arrays: = arrays.duplicate()
				layer_arrays[Mesh.ARRAY_INDEX] = subset
				var layer_mesh: KoStreamMesh = resource(layer)
				layer_mesh.write(Mesh.PRIMITIVE_TRIANGLES, layer_arrays, format_flags)
			var positions: PackedVector3Array = arrays[Mesh.ARRAY_VERTEX]
			var bounds: = AABB(positions[0], Vector3.ZERO) if not positions.is_empty() else AABB()
			for position in positions:
				bounds = bounds.expand(position)
			set_bounds(bounds)
