class_name KoCharacter
extends Node3D










const MODEL_DIR: = "res://converted/models"
const TEXTURE_DIR: = "res://converted/textures"

const FRAME_BASE: = 30.0



const ANI_BREATH: = 0
const ANI_WALK: = 1
const ANI_RUN: = 2
const ANI_WALK_BACKWARD: = 3
const ANI_STRUCK0: = 4
const ANI_GUARD: = 7


const ANI_DEAD_NEATLY: = 8
const ANI_DEAD_KNOCKDOWN: = 9
const ANI_DEAD_ROLL: = 10

const ANI_NPC_ATTACK0: = 4
const ANI_NPC_STRUCK0: = 6
const ANI_NPC_GUARD: = 9
const ANI_NPC_DEAD0: = 10
const ANI_NPC_DEAD1: = 11

const ANI_NPC_TALK0: = 12
const NPC_TALK_COUNT: = 4
const ANI_SITDOWN: = 11
const ANI_SITDOWN_BREATH: = 12
const ANI_STANDUP: = 13
const ANI_ATTACK_WEAPON_MOVE: = 14
const ANI_ATTACK_NAKED_MOVE: = 15



const ANI_SHOOT_ARROW_A: = 26
const ANI_SHOOT_ARROW_B: = 27
const ANI_SHOOT_QUARREL_A: = 28
const ANI_SHOOT_QUARREL_B: = 29

const DRAW_RELEASE_CLIPS: = {
	ANI_SHOOT_ARROW_A: ANI_SHOOT_ARROW_B, 
	ANI_SHOOT_QUARREL_A: ANI_SHOOT_QUARREL_B, 
}




const LOOPING_ANIMATIONS: = [
	ANI_BREATH, ANI_WALK, ANI_RUN, ANI_WALK_BACKWARD, ANI_GUARD, ANI_SITDOWN_BREATH, 
]
const NPC_LOOPING_ANIMATIONS: = [
	ANI_BREATH, ANI_WALK, ANI_RUN, ANI_WALK_BACKWARD, 
	ANI_NPC_TALK0, ANI_NPC_TALK0 + 1, ANI_NPC_TALK0 + 2, ANI_NPC_TALK0 + 3, 
]





const PART_POS_UPPER: = 0
const PART_POS_LOWER: = 1
const PART_POS_FACE: = 2
const PART_POS_HAIR_HELMET: = 5



const PLUG_POS_KNIGHTS_GRADE: = 3

const PLUG_POS_RIGHTHAND: = 0
const PLUG_POS_LEFTHAND: = 1





const UPPER_BONE_FIRST: = 1
const UPPER_BONE_LAST: = 15

var skeleton: Skeleton3D
var animation_player: AnimationPlayer


var upper_animation_player: AnimationPlayer

var animation_names: PackedStringArray = []




static var _model_cache: = KoSessionCache.new("models")

static var _part_cache: = KoSessionCache.new("parts")



static var _plug_cache: = KoSessionCache.new("plugs")

var _cache_entry: Dictionary = {}
var _cache_lease: RefCounted

var _bones: Array[Dictionary] = []
var _current_animation: = -1
var _plugs: Array[BoneAttachment3D] = []

var _cape: BoneAttachment3D = null


var _cape_symbol: Texture2D


var _rank: = KoKingCapeRules.NO_RANK

var _cape_race: = -1
var _clan_cape: = KoKingCapeRules.NO_CAPE



var _cape_tint: = KoEventModules.NO_CAPE_COLOUR

var _base_parts: Dictionary = {}
var _armor_parts: Dictionary = {}
var _armor_names: Dictionary = {}


var model_height: = 0.0




var joint_height: = 0.0

var joint_radius: = 0.0





var joint_box: = AABB()





var joints_span_body: = true
var _bounds_min: = Vector3.ZERO
var _bounds_max: = Vector3.ZERO

var _dying: = false

var _animation_paused: = false



var _pose_written: = false






func is_animation_paused() -> bool:
	return _animation_paused

func set_animation_paused(paused: bool) -> void :
	if _animation_paused == paused:
		return
	if paused:
		_write_first_pose()
	_animation_paused = paused
	if animation_player != null:
		animation_player.active = not paused
	if upper_animation_player != null:
		upper_animation_player.active = not paused






func _write_first_pose() -> void :
	if _pose_written or animation_player == null or not animation_player.is_inside_tree()\
	or animation_player.current_animation == "":
		return
	_pose_written = true
	for player: AnimationPlayer in [animation_player, upper_animation_player]:
		if player == null or player.current_animation == "":
			continue
		var was_active: = player.active
		player.active = true
		player.advance(0.0)
		player.active = was_active

func _on_first_pose_applied() -> void :
	_pose_written = true




var _sound_times: PackedVector2Array = []



var _strike_times: PackedVector2Array = []

var _blend_times: PackedFloat32Array = []


var _loop_delays: PackedByteArray = []
var _previous_time: = 0.0

var _upper_previous_time: = 0.0


var _is_player: = false
var _animation_entries: Array[Dictionary] = []
var _upper_library: AnimationLibrary
var _upper_animation: = -1


var _upper_lengths: Dictionary = {}





signal strike_frame















const MODEL_VERSION: = 7
const PART_VERSION: = 4
const PLUG_VERSION: = 5





func load_model(look_id: int, is_player: bool = false) -> bool:
	if not _load_model_file(look_id, is_player, 
			"%s/upc_%d.n3model" % [MODEL_DIR, look_id] if is_player
				else "%s/%d.n3model" % [MODEL_DIR, look_id]):
		return false
	var lance: = "" if is_player else KoCommanderMountRules.lance_of_look(look_id)
	if lance != "":
		_attach_plug_file("%s/%s.n3plug" % [MODEL_DIR, lance], null, PLUG_POS_RIGHTHAND)
	return true






func load_select_model(race: int, joint_name: String) -> bool:
	_select_stage = true
	return _load_model_file(race, true, 
		"%s/chrselect_%d_%s.n3model" % [MODEL_DIR, race, joint_name])


const SELECT_ANI_PRE_SELECT: = 0
const SELECT_ANI_SELECTED: = 1
const SELECT_ANI_DUMMY: = 2


var _select_stage: = false





func ani_cur_set(animation_id: int, once_and_freeze: bool, blend: float = -1.0) -> bool:
	if animation_id == _current_animation:
		return false
	if not play_animation(animation_id, blend):
		return false
	_once_and_freeze = once_and_freeze
	_start_once_clock()
	return true


func is_animation_ended() -> bool:
	return _animation_ended

func _load_model_file(look_id: int, is_player: bool, path: String) -> bool:
	if KoPerfMonitor.on: KoPerfMonitor.count_load("characters")
	_is_player = is_player


	self.look_id = look_id





	_cache_entry = _model_cache.fetch(path, {})
	_cache_lease = _model_cache.lease(path)
	if _cache_entry.is_empty():
		var file: = FileAccess.open(path, FileAccess.READ)
		if file == null:
			return false

		if file.get_buffer(4).get_string_from_ascii() != "N3MD":
			push_error("Model imzasi hatali: " + path)
			return false

		var version: = file.get_32()
		if version != MODEL_VERSION:
			push_error("Desteklenmeyen model surumu: %d (yeniden donustur)"
				%version)
			return false

		_read_bones(file)
		var animations: = _read_animations(file)
		var parts: = _read_parts(file)
		file.close()

		for index in parts.size():
			parts[index]["key"] = "%s#%d" % [path, index]

		_cache_entry = {"bones": _bones, "animations": animations, 
			"parts": parts, "height": model_height}
		_model_cache.store(path, _cache_entry)
	else:
		_bones = _cache_entry["bones"]
		model_height = _cache_entry["height"]

	_build_skeleton()
	_measure_joints()
	for part in _cache_entry["parts"]:
		var node: = _build_part(part)


		var slot: int = part.get("slot", -1)
		if slot >= 0:
			_base_parts[slot] = node
	_build_animations(_cache_entry["animations"])
	return true



func _read_string(file: FileAccess) -> String:
	var length: = file.get_32()
	if length <= 0:
		return ""
	return file.get_buffer(length).get_string_from_utf8()

func _read_vector3(file: FileAccess) -> Vector3:
	return Vector3(file.get_float(), file.get_float(), file.get_float())

func _read_quaternion(file: FileAccess) -> Quaternion:
	var x: = file.get_float()
	var y: = file.get_float()
	var z: = file.get_float()
	var w: = file.get_float()
	return Quaternion(x, y, z, w)


func _read_vector_keys(file: FileAccess) -> Dictionary:
	var rate: = file.get_float()
	var values: PackedVector3Array = file.get_var()
	return {"rate": rate, "values": values}



func _read_quaternion_keys(file: FileAccess) -> Dictionary:
	var rate: = file.get_float()
	var values: PackedVector4Array = file.get_var()
	return {"rate": rate, "values": values}

func _read_bones(file: FileAccess) -> void :
	var count: = file.get_32()
	for _i in count:
		_bones.append({
			"name": _read_string(file), 
			"parent": file.get_32(), 
			"position": _read_vector3(file), 
			"rotation": _read_quaternion(file), 
			"scale": _read_vector3(file), 
			"key_position": _read_vector_keys(file), 
			"key_rotation": _read_quaternion_keys(file), 
			"key_scale": _read_vector_keys(file), 
		})

func _read_animations(file: FileAccess) -> Array[Dictionary]:
	var animations: Array[Dictionary] = []
	var count: = file.get_32()
	for _i in count:
		animations.append({
			"name": _read_string(file), 
			"start": file.get_float(), 
			"end": file.get_float(), 
			"fps": file.get_float(), 
			"sound0": file.get_float(), 
			"sound1": file.get_float(), 
			"strike0": file.get_float(), 
			"strike1": file.get_float(), 
			"blend": file.get_float(), 
			"blend_flags": file.get_32(), 
			"trace_start": file.get_float(), 
			"trace_end": file.get_float(), 
		})
	return animations

func _read_parts(file: FileAccess) -> Array[Dictionary]:
	var parts: Array[Dictionary] = []
	var count: = file.get_32()

	for _p in count:
		var slot: = file.get_32()
		var part: = _read_part_block(file)
		part["slot"] = slot
		parts.append(part)

	return parts





func _read_part_block(file: FileAccess) -> Dictionary:
	var texture: = _read_string(file)
	var flags: = file.get_32()
	var bounds_min: = KoWorld.to_scene(_read_vector3(file))
	var bounds_max: = KoWorld.to_scene(_read_vector3(file))




	var levels: Array[Dictionary] = []
	var level_count: = file.get_32()
	for _level in level_count:
		levels.append({
			"positions": KoWorld.to_scene_array(file.get_var()), 
			"normals": KoWorld.to_scene_array(file.get_var()), 
			"uvs": file.get_var(), 
			"bones": file.get_var(), 
			"weights": file.get_var(), 
			"indices": file.get_var(), 
		})


	var positions: PackedVector3Array = PackedVector3Array() if levels.is_empty() else levels[0]["positions"]






	var part: = {
		"texture": texture, 
		"flags": flags, 
		"levels": levels, 
		"bounds_min": bounds_min, 
		"bounds_max": bounds_max, 
		"measured": not positions.is_empty(), 


		"built_meshes": [], 
	}
	_measure_part(part)
	return part



func _measure_part(part: Dictionary) -> void :
	if not bool(part["measured"]):
		return
	var bounds_min: Vector3 = part["bounds_min"]
	var bounds_max: Vector3 = part["bounds_max"]
	model_height = maxf(model_height, bounds_max.y)
	_bounds_min = _bounds_min.min(bounds_min.min(bounds_max))
	_bounds_max = _bounds_max.max(bounds_min.max(bounds_max))





var _lod: = 0




func _level_mesh(part: Dictionary, level: int) -> ArrayMesh:
	var levels: Array = part.get("levels", [])
	if levels.is_empty():
		return null

	var index: = clampi(level, 0, levels.size() - 1)
	var built: Array = part["built_meshes"]
	if built.size() != levels.size():
		built.resize(levels.size())

	if built[index] != null:
		return built[index]

	var data: Dictionary = levels[index]
	var indices: PackedInt32Array = data["indices"]
	if indices.is_empty():
		return null

	var arrays: = []
	arrays.resize(Mesh.ARRAY_MAX)
	arrays[Mesh.ARRAY_VERTEX] = data["positions"]
	arrays[Mesh.ARRAY_NORMAL] = data["normals"]
	arrays[Mesh.ARRAY_TEX_UV] = data["uvs"]
	arrays[Mesh.ARRAY_BONES] = data["bones"]
	arrays[Mesh.ARRAY_WEIGHTS] = data["weights"]
	arrays[Mesh.ARRAY_INDEX] = indices

	var mesh: = ArrayMesh.new()
	mesh.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arrays)
	built[index] = mesh
	return mesh


static func level_has_geometry(part: Dictionary, level: int) -> bool:
	var levels: Array = part.get("levels", [])
	if levels.is_empty():
		return false
	var data: Dictionary = levels[clampi(level, 0, levels.size() - 1)]
	return not (data["indices"] as PackedInt32Array).is_empty()






func lod() -> int:
	return _lod

func set_lod(level: int) -> void :
	if level == _lod or skeleton == null:
		return
	_lod = level

	for child in skeleton.get_children():
		var instance: = child as MeshInstance3D
		if instance == null or not instance.has_meta("part"):
			continue

		if not bool(instance.get_meta("merged", false)):
			instance.mesh = _level_mesh(instance.get_meta("part"), level)
		_refresh_part_visibility(instance)
	flush_merged()




func _refresh_part_visibility(instance: MeshInstance3D) -> void :
	var shown: = not bool(instance.get_meta("covered", false))\
	and level_has_geometry(instance.get_meta("part"), _lod)
	instance.set_meta("shown", shown)
	instance.visible = shown and not bool(instance.get_meta("merged", false))
	_mark_merged_dirty()





var merge_body: = false:
	set(value):
		if merge_body == value:
			return
		merge_body = value
		_merged_dirty = true


var _merged: MeshInstance3D


var _merged_dirty: = false

var _merged_signature: = ""



func _mark_merged_dirty() -> void :
	shadow_poser_skins.clear()
	if merge_body:
		_merged_dirty = true


func flush_merged() -> void :
	if _merged_dirty:
		_rebuild_merged()



func body_draw_counts() -> Vector2i:
	var own: = 0
	if skeleton != null:
		for child in skeleton.get_children():
			var instance: = child as MeshInstance3D
			if instance != null and instance != _merged and instance.visible and instance.mesh != null:
				own += 1
	return Vector2i(0 if _merged == null else 1, own)



func _part_overlay(instance: MeshInstance3D) -> Texture2D:
	var material: ShaderMaterial = instance.get_meta(SHARED_MATERIAL_META, null)
	if material == null or not bool(material.get_shader_parameter("has_overlay")):
		return null
	return material.get_shader_parameter("overlay") as Texture2D



func _part_glow(instance: MeshInstance3D) -> PackedFloat64Array:
	var material: ShaderMaterial = instance.get_meta(SHARED_MATERIAL_META, null)
	if material == null:
		return PackedFloat64Array(KoItemGlowRules.NO_GLOW)
	return PackedFloat64Array([float(material.get_shader_parameter("glow_low")), 
		float(material.get_shader_parameter("glow_high"))])


func _set_part_merged(instance: MeshInstance3D, merged: bool) -> void :
	instance.set_meta("merged", merged)
	instance.mesh = null if merged else _level_mesh(instance.get_meta("part"), _lod)
	instance.visible = bool(instance.get_meta("shown", false)) and not merged

func _drop_merged() -> void :
	if _merged != null:
		_merged.queue_free()
		_merged = null
	_merged_signature = ""





func _rebuild_merged() -> void :
	_merged_dirty = false
	if skeleton == null:
		return

	var nodes: Array[MeshInstance3D] = []
	var texture_keys: = PackedStringArray()
	var dusts: Array[Texture2D] = []
	for child in skeleton.get_children():
		var instance: = child as MeshInstance3D
		if instance == null or not instance.has_meta("part") or instance.is_queued_for_deletion():
			continue
		var part: Dictionary = instance.get_meta("part")
		var dust: = _part_overlay(instance)
		if dust != null and not dusts.has(dust) and dusts.size() < 2:
			dusts.append(dust)
		var fits: = merge_body and bool(instance.get_meta("shown", false)) and part.has("key")\
		and String(part["texture"]) != "" and KoCharacterMerge.mergeable(int(part["flags"]))\
		and (dust == null or dusts.has(dust))
		if fits:
			nodes.append(instance)
			var glow: = _part_glow(instance)
			texture_keys.append("%s|%d|%s|%s" % [part["texture"], dusts.find(dust) + 1, glow[0], glow[1]])
		else:
			_set_part_merged(instance, false)

	var units: = KoCharacterMerge.assign_units(texture_keys)
	var entries: Array = []
	var part_keys: = PackedStringArray()
	var part_units: = PackedInt32Array()
	var unit_textures: = PackedStringArray()
	var unit_overlay: = PackedInt32Array()
	unit_overlay.resize(KoCharacterMerge.MAX_UNITS)
	var unit_glow_low: = PackedFloat32Array()
	unit_glow_low.resize(KoCharacterMerge.MAX_UNITS)
	var unit_glow_high: = PackedFloat32Array()
	unit_glow_high.resize(KoCharacterMerge.MAX_UNITS)
	var merged_nodes: Array[MeshInstance3D] = []
	for index in nodes.size():
		var unit: = units[index]
		if unit < 0:
			_set_part_merged(nodes[index], false)
			continue
		var part: Dictionary = nodes[index].get_meta("part")
		var levels: Array = part["levels"]
		entries.append({"data": levels[clampi(_lod, 0, levels.size() - 1)], "unit": unit})
		part_keys.append(String(part["key"]))
		part_units.append(unit)
		if unit == unit_textures.size():
			unit_textures.append(String(part["texture"]))
			unit_overlay[unit] = int(texture_keys[index].get_slice("|", 1))
			unit_glow_low[unit] = float(texture_keys[index].get_slice("|", 2))
			unit_glow_high[unit] = float(texture_keys[index].get_slice("|", 3))
		merged_nodes.append(nodes[index])

	var mesh: ArrayMesh = null
	if merged_nodes.size() >= 2:
		mesh = KoCharacterMerge.mesh(KoCharacterMerge.cache_key(part_keys, part_units, _lod), entries)
	if mesh == null:
		for node in merged_nodes:
			_set_part_merged(node, false)
		_drop_merged()
		return

	for node in merged_nodes:
		_set_part_merged(node, true)
	if _merged == null:
		_merged = MeshInstance3D.new()
		_merged.name = "MergedBody"
		skeleton.add_child(_merged)
		_merged.skeleton = _merged.get_path_to(skeleton)
		_merged.skin = _cache_entry["skin"]
		if asleep:
			_merged.process_mode = Node.PROCESS_MODE_DISABLED
	_merged.mesh = mesh


	var box: = mesh.get_aabb()
	_merged.custom_aabb = box.grow(maxf(box.get_longest_axis_size() * 0.5, 0.5))

	var signature: = "%s;%s;%s;%s" % [",".join(unit_textures), unit_overlay, unit_glow_low, unit_glow_high]
	if signature != _merged_signature:
		_merged_signature = signature
		_set_node_material(_merged, shared_material(_make_merged_material(unit_textures, unit_overlay, unit_glow_low, 
			unit_glow_high, dusts)))




func _make_merged_material(unit_textures: PackedStringArray, unit_overlay: PackedInt32Array, 
		unit_glow_low: PackedFloat32Array, unit_glow_high: PackedFloat32Array, 
		dusts: Array[Texture2D]) -> ShaderMaterial:
	var material: = ShaderMaterial.new()
	material.shader = KoMaterial.CHARACTER_MERGED_SHADER
	KoMaterial.set_render_flags(material, 0)
	for unit in unit_textures.size():
		var texture: = KoMaterial.load_texture("%s/%s" % [TEXTURE_DIR, unit_textures[unit]], 
			Settings.tex_lod_chr)
		if texture != null:
			material.set_shader_parameter("albedo" if unit == 0 else "albedo%d" % unit, texture)
	material.set_shader_parameter("unit_overlay", unit_overlay)
	material.set_shader_parameter("unit_glow_low", unit_glow_low)
	material.set_shader_parameter("unit_glow_high", unit_glow_high)
	if dusts.size() > 0:
		material.set_shader_parameter("overlay", dusts[0])
	if dusts.size() > 1:
		material.set_shader_parameter("overlay_b", dusts[1])
	return material




func _bone_rest(bone: Dictionary) -> Transform3D:
	var position: Vector3 = bone["position"]
	var rotation: Quaternion = bone["rotation"]
	var scale: Vector3 = bone["scale"]

	var key_position: PackedVector3Array = bone["key_position"]["values"]
	if not key_position.is_empty():
		position = key_position[0]

	var key_rotation: PackedVector4Array = bone["key_rotation"]["values"]
	if not key_rotation.is_empty():
		rotation = _rotation_key(key_rotation, 0)

	var key_scale: PackedVector3Array = bone["key_scale"]["values"]
	if not key_scale.is_empty():
		scale = key_scale[0]

	return _make_transform(position, rotation, scale)

func _make_transform(position: Vector3, rotation: Quaternion, scale: Vector3) -> Transform3D:

	return KoWorld.transform_to_scene(position, rotation, scale)

func _build_skeleton() -> void :
	skeleton = Skeleton3D.new()
	skeleton.name = "Skeleton3D"
	add_child(skeleton)





	var used_names: = {}
	for bone in _bones:
		var name: String = bone["name"]
		if name == "" or used_names.has(name):
			name = "%s_%d" % [name, used_names.size()]
		used_names[name] = true
		bone["name"] = name

		var index: = skeleton.add_bone(name)
		var parent: int = bone["parent"]
		if parent >= 0:
			skeleton.set_bone_parent(index, parent)

	for index in _bones.size():
		var rest: = _bone_rest(_bones[index])
		skeleton.set_bone_rest(index, rest)
		skeleton.set_bone_pose_position(index, rest.origin)
		skeleton.set_bone_pose_rotation(index, rest.basis.get_rotation_quaternion())
		skeleton.set_bone_pose_scale(index, rest.basis.get_scale())













static func warm_up_materials() -> Array[Material]:
	var materials: Array[Material] = []
	for flags in [0, KoMaterial.RF_DOUBLESIDED]:
		var cloak: = ShaderMaterial.new()
		cloak.shader = KoMaterial.CLOAK_SHADER
		KoMaterial.set_character_render_flags(cloak, flags)
		var part: = _make_material("", flags)
		materials.append_array([part, cloak, KoMaterial.character_fade_variant(part), 
			KoMaterial.character_fade_variant(cloak)])

	materials.append(KoPlugTrace.make_material())
	return materials




static func warm_up_skinned_materials() -> Array[Material]:
	var materials: Array[Material] = []
	for flags in [0, KoMaterial.RF_DOUBLESIDED]:
		var part: = _make_material("", flags)
		materials.append_array([part, KoMaterial.character_fade_variant(part)])
	if Platform.merges_character_parts():
		var merged: = ShaderMaterial.new()
		merged.shader = KoMaterial.CHARACTER_MERGED_SHADER
		materials.append_array([merged, KoMaterial.character_fade_variant(merged)])
	return materials




static func _make_material(texture_path: String, flags: int = 0) -> ShaderMaterial:
	var material: = ShaderMaterial.new()
	KoMaterial.set_character_render_flags(material, flags)


	material.set_shader_parameter("has_overlay", false)

	material.set_shader_parameter("glow_low", 0.0)
	material.set_shader_parameter("glow_high", 0.0)


	if texture_path != "":
		var texture: = KoMaterial.load_texture("%s/%s" % [TEXTURE_DIR, texture_path], 
			Settings.tex_lod_chr)
		if texture != null:
			material.set_shader_parameter("albedo", texture)

	return material

func _build_part(part: Dictionary) -> MeshInstance3D:





	var instance: = MeshInstance3D.new()

	instance.set_meta("part", part)
	instance.set_meta("covered", false)

	if not merge_body:
		instance.mesh = _level_mesh(part, _lod)
	_set_node_material(instance, _record_material(part))
	skeleton.add_child(instance)
	instance.skeleton = instance.get_path_to(skeleton)


	if not _cache_entry.has("skin"):
		_cache_entry["skin"] = skeleton.create_skin_from_rest_transforms()
	instance.skin = _cache_entry["skin"]
	_refresh_part_visibility(instance)
	return instance




const ARMOR_PART_SLOTS: = {
	5: 0, 
	6: 1, 
	7: 5, 
	8: 3, 
	9: 4, 
}







func wear_items(items: Array, race: int) -> void :
	var worn: Dictionary = {}
	var worn_items: Dictionary = {}

	for slot in items:
		var item_id: int = slot.get("id", 0)
		if item_id <= 0:
			continue

		var entry = GameData.item(item_id)
		if entry == null:
			continue

		var part_slot: int = ARMOR_PART_SLOTS.get(int(entry.get("attach", -1)), -1)
		if part_slot < 0:
			continue

		var part_name: = item_resource_name(item_id, race)
		if part_name == "":
			continue

		worn[part_slot] = part_name
		worn_items[part_slot] = item_id

	var upper = GameData.item(int(worn_items.get(PART_POS_UPPER, 0)))
	var robe: bool = upper != null and int(upper.get("robe", 0)) != 0
	if robe:
		worn.erase(PART_POS_LOWER)

	_armor_items = worn_items
	for part_slot in ARMOR_PART_SLOTS.values():
		set_armor_part(part_slot, worn.get(part_slot, ""))

	var lower_base: MeshInstance3D = _base_parts.get(PART_POS_LOWER)
	if lower_base != null and not _armor_parts.has(PART_POS_LOWER):
		lower_base.set_meta("covered", robe)
		_refresh_part_visibility(lower_base)
	_refresh_upgrade_glow()







func wear_character_record(record: Dictionary, real_hands: bool) -> void :
	var race: = int(record.get("race", 0))
	var items: Dictionary = record.get("items", {})



	set_face(int(record.get("face", 0)))
	set_hair(int(record.get("hair", 0)))
	wear_items(items.values(), race)

	if real_hands:
		for slot_index: int in [ITEM_SLOT_HAND_RIGHT, ITEM_SLOT_HAND_LEFT]:
			var held: = int(items.get(slot_index, {}).get("id", 0))
			if held > 0:
				attach_plug(held, PLUG_POS_RIGHTHAND if slot_index == ITEM_SLOT_HAND_RIGHT
					else PLUG_POS_LEFTHAND)

	for slot_index: int in DURABILITY_PART_SLOTS:
		var entry: Dictionary = items.get(slot_index, {})
		var worn = GameData.item(int(entry.get("id", 0)))
		if worn == null or int(worn.get("durability", 0)) <= 0:
			continue
		set_durability(slot_index, int(entry.get("durability", 0)), 
			int(worn.get("durability", 0)))








func set_part_item(item_slot: int, item_id: int, race: int) -> bool:
	if item_slot == ITEM_SLOT_HAND_RIGHT or item_slot == ITEM_SLOT_HAND_LEFT:
		var plug_position: = PLUG_POS_RIGHTHAND if item_slot == ITEM_SLOT_HAND_RIGHT\
		else PLUG_POS_LEFTHAND
		if item_id > 0:
			return attach_plug(item_id, plug_position)
		detach_plug(plug_position)
		return false

	var part_slot: int = DURABILITY_PART_SLOTS.get(item_slot, -1)
	if part_slot < 0:
		return false
	if item_id > 0:
		_part_set(part_slot, item_resource_name(item_id, race), item_id)
	elif part_slot == PART_POS_HAIR_HELMET:
		set_armor_part(PART_POS_HAIR_HELMET, "")
	else:
		_part_set(part_slot, "", 0)
	return false








func _part_set(part_slot: int, part_name: String, item_id: int) -> void :
	var upper_robe: = _is_robe(_armor_item_id(PART_POS_UPPER))
	if part_slot == PART_POS_UPPER:
		if item_id > 0:
			if _is_robe(item_id):
				_part_set(PART_POS_LOWER, "", _armor_item_id(PART_POS_LOWER))
		elif upper_robe:
			var lower_item: = _armor_item_id(PART_POS_LOWER)
			_part_set(PART_POS_LOWER, item_resource_name(lower_item, look_id)
				if lower_item > 0 else "", lower_item)
	elif part_slot == PART_POS_LOWER and item_id > 0 and upper_robe:
		_armor_items[PART_POS_LOWER] = item_id
		set_armor_part(PART_POS_LOWER, "")
		var lower_base: MeshInstance3D = _base_parts.get(PART_POS_LOWER)
		if lower_base != null:
			lower_base.set_meta("covered", true)
			_refresh_part_visibility(lower_base)
		return

	set_armor_part(part_slot, part_name)
	if item_id > 0:
		_armor_items[part_slot] = item_id
	else:
		_armor_items.erase(part_slot)
	_refresh_upgrade_glow()


static func _is_robe(item_id: int) -> bool:
	var entry = GameData.item(item_id)
	return entry != null and int(entry.get("robe", 0)) != 0





func set_armor_part(slot: int, part_name: String) -> void :
	if _armor_names.get(slot, "") == part_name:
		return

	_armor_names[slot] = part_name

	if _armor_parts.has(slot):
		(_armor_parts[slot] as Node).queue_free()
		_armor_parts.erase(slot)
		_mark_merged_dirty()

	var base: MeshInstance3D = _base_parts.get(slot)

	if part_name == "":
		if base != null:
			base.set_meta("covered", false)
			_refresh_part_visibility(base)
		return

	var node: = _load_part_node(part_name)
	if node == null:
		return

	_armor_parts[slot] = node
	if base != null:
		base.set_meta("covered", true)
		_refresh_part_visibility(base)











const DUST_HARD: = "res://converted/textures/misc/dust_hard.n3tex"
const DUST_SOFT: = "res://converted/textures/misc/dust_soft.n3tex"
const DUST_HARD_PERCENT: = 30
const DUST_SOFT_PERCENT: = 70


const DURABILITY_PART_SLOTS: = {
	4: 0, 
	10: 1, 
	12: 3, 
	13: 4, 
	1: 5, 
}
const ITEM_SLOT_HAND_RIGHT: = 6
const ITEM_SLOT_HAND_LEFT: = 8

func set_durability(slot: int, durability: int, max_durability: = -1) -> void :
	var node: MeshInstance3D = null
	var item_id: = 0

	if slot == ITEM_SLOT_HAND_RIGHT or slot == ITEM_SLOT_HAND_LEFT:
		var plug_position: = PLUG_POS_RIGHTHAND if slot == ITEM_SLOT_HAND_RIGHT\
		else PLUG_POS_LEFTHAND
		var attachment: BoneAttachment3D = _position_plugs.get(plug_position)
		if attachment == null or attachment.get_child_count() == 0:
			return
		node = attachment.get_child(0) as MeshInstance3D
		item_id = int(_plug_items.get(plug_position, 0))
	else:
		var part_slot: int = DURABILITY_PART_SLOTS.get(slot, -1)
		if part_slot < 0:
			return
		node = _armor_parts.get(part_slot, _base_parts.get(part_slot))
		item_id = _armor_item_id(part_slot)

	if node == null:
		return





	if max_durability < 0:
		if GameData.item(item_id) == null\
		or GameData.item_extension(item_id).is_empty():
			_set_overlay(node, null)
			return
		max_durability = GameData.item_max_durability(item_id)
	if max_durability <= 0:
		return

	var percent: = durability * 100 / max_durability
	if percent <= DUST_HARD_PERCENT:
		_set_overlay(node, KoMaterial.load_texture(DUST_HARD, Settings.tex_lod_chr))
	elif percent <= DUST_SOFT_PERCENT:
		_set_overlay(node, KoMaterial.load_texture(DUST_SOFT, Settings.tex_lod_chr))
	else:
		_set_overlay(node, null)


var _armor_items: Dictionary = {}

func _armor_item_id(part_slot: int) -> int:
	return int(_armor_items.get(part_slot, 0))





func _set_overlay(node: MeshInstance3D, texture: Texture2D) -> void :
	var shared: ShaderMaterial = node.get_meta(SHARED_MATERIAL_META, null)
	if shared == null or (bool(shared.get_shader_parameter("has_overlay")) == (texture != null)
			and shared.get_shader_parameter("overlay") == texture):
		return
	var material: = shared.duplicate() as ShaderMaterial
	material.set_shader_parameter("has_overlay", texture != null)
	material.set_shader_parameter("overlay", texture)
	_set_node_material(node, shared_material(material))

	if node.has_meta("part"):
		_mark_merged_dirty()





func _set_upgrade_glow(node: MeshInstance3D, glow: PackedFloat64Array) -> void :
	var shared: ShaderMaterial = node.get_meta(SHARED_MATERIAL_META, null)
	if shared == null or _part_glow(node) == glow:
		return
	var material: = shared.duplicate() as ShaderMaterial
	material.set_shader_parameter("glow_low", glow[0])
	material.set_shader_parameter("glow_high", glow[1])
	_set_node_material(node, shared_material(material))

	if node.has_meta("part"):
		_mark_merged_dirty()







func _refresh_upgrade_glow() -> void :
	if not _is_player:
		return
	for part_slot: int in _armor_parts:
		_set_upgrade_glow(_armor_parts[part_slot], KoItemGlowRules.item_upgrade_glow(_armor_item_id(part_slot)))
	for plug_position: int in [PLUG_POS_RIGHTHAND, PLUG_POS_LEFTHAND]:
		var node: = _plug_instance(plug_position) as MeshInstance3D
		if node != null:
			_set_upgrade_glow(node, KoItemGlowRules.item_upgrade_glow(int(_plug_items.get(plug_position, 0))))



func _load_part_node(part_name: String) -> MeshInstance3D:



	var part: Dictionary = _part_cache.fetch(part_name, {})
	if not part.is_empty():
		_measure_part(part)
		return _leased_part(part_name, _build_part(part))

	var path: = "%s/part_%s.n3part" % [MODEL_DIR, part_name]
	var file: = FileAccess.open(path, FileAccess.READ)
	if file == null:
		return null

	if file.get_buffer(4).get_string_from_ascii() != "N3PT"\
	or file.get_32() != PART_VERSION:
		push_error("Parca dosyasi bozuk ya da eski surum (yeniden donustur): " + path)
		return null

	part = _read_part_block(file)
	file.close()
	part["key"] = part_name
	_part_cache.store(part_name, part)
	return _leased_part(part_name, _build_part(part))



func _leased_part(part_name: String, instance: MeshInstance3D) -> MeshInstance3D:
	instance.set_meta("lease", _part_cache.lease(part_name))
	return instance





func _replace_base_part(slot: int, part_name: String) -> void :
	var previous: MeshInstance3D = _base_parts.get(slot)
	var covered: bool = previous != null and previous.get_meta("covered", false)
	if previous != null:
		previous.queue_free()
		_base_parts.erase(slot)
		_mark_merged_dirty()

	if part_name == "":
		return

	var node: = _load_part_node(part_name)
	if node == null:
		return

	node.set_meta("covered", covered)
	_refresh_part_visibility(node)
	_base_parts[slot] = node



func set_face(index: int) -> void :
	_replace_base_part(PART_POS_FACE, _looks_part("face", index))



func set_hair(index: int) -> void :
	_replace_base_part(PART_POS_HAIR_HELMET, _looks_part("hair", index))

func _looks_part(kind: String, index: int) -> String:
	var base: String = GameData.player_look_part(look_id, kind)
	return "" if base == "" else "%s%02d" % [base, index]










func set_plug_fx(plug_position: int, part: Dictionary, texture: TextureLayered, 
		tails: Array[KoFx.FxBundleRun] = [], trace_color: int = -1) -> bool:
	var attachment: BoneAttachment3D = _position_plugs.get(plug_position)
	if attachment == null or attachment.get_child_count() == 0:
		for tail: KoFx.FxBundleRun in tails:
			tail.free_nodes()
		return false
	var instance: = attachment.get_child(0) as MeshInstance3D
	var plug_fx: KoPlugFx = null
	for child in instance.get_children():
		if child is KoPlugFx and not child.is_queued_for_deletion():
			plug_fx = child as KoPlugFx
	if plug_fx == null:
		plug_fx = KoPlugFx.new()
		plug_fx.tails_enabled = _plug_tails_enabled
		plug_fx.visible = _plug_fx_enabled
		if not _plug_fx_enabled:
			plug_fx.process_mode = Node.PROCESS_MODE_DISABLED
		instance.add_child(plug_fx)
		var plug: Dictionary = instance.get_meta("plug")
		plug_fx.setup(plug.get("fx_mesh"), plug.get("fx_axis", Vector3.ZERO))

	var new_main: = part.is_empty() or not plug_fx.has_main(part)
	if new_main:
		plug_fx.set_main(part, texture)
		if trace_color >= 0:
			for child in attachment.get_children():
				if child is KoPlugTrace:
					(child as KoPlugTrace).set_color(trace_color)
	plug_fx.set_tails(tails)
	return plug_fx.draws()






func clear_plug_fx(plug_position: int) -> void :
	var attachment: BoneAttachment3D = _position_plugs.get(plug_position)
	if attachment == null or attachment.get_child_count() == 0:
		return
	for child in attachment.get_child(0).get_children():
		if child is KoPlugFx and not child.is_queued_for_deletion():
			(child as KoPlugFx).set_main({}, null)
			(child as KoPlugFx).set_tails([])
	for child in attachment.get_children():
		if child is KoPlugTrace:
			(child as KoPlugTrace).reset_color()



func plug_fx_extent(plug_position: int) -> Vector3:
	var attachment: BoneAttachment3D = _position_plugs.get(plug_position)
	if attachment == null or attachment.get_child_count() == 0:
		return Vector3.ONE
	var instance: = attachment.get_child(0) as MeshInstance3D
	var plug: Dictionary = instance.get_meta("plug")
	if not plug.has("fx_mesh"):
		return Vector3.ONE
	return KoPlugFx.original_bounds(plug["fx_mesh"]).size




func plug_trace_entry() -> Dictionary:
	if animation_player == null or _current_animation < 0\
	or _current_animation >= _animation_entries.size():
		return {}
	if _upper_animation >= 0 and _upper_animation < _animation_entries.size()\
	and upper_animation_player != null and upper_animation_player.is_playing():
		return _animation_entries[_upper_animation]
	return _animation_entries[_current_animation]



func plug_trace_frame() -> float:
	return _lower_frame(_animation_entries[_current_animation])




func _lower_frame(lower: Dictionary) -> float:
	var start: float = lower["start"]
	var time: = animation_player.current_animation_position\
	if animation_player.current_animation != "" else 0.0
	return minf(start + time * float(lower["fps"]), float(lower["end"]))




func joint_pose_at(bone_index: int, frame: float) -> Transform3D:
	var pose: = Transform3D.IDENTITY
	var index: = bone_index
	while index >= 0 and index < _bones.size():
		var bone: Dictionary = _bones[index]
		pose = _bone_local_at(bone, frame) * pose
		index = bone["parent"]
	return pose

func _bone_local_at(bone: Dictionary, frame: float) -> Transform3D:
	var position: Vector3 = bone["position"]
	var rotation: Quaternion = bone["rotation"]
	var scale: Vector3 = bone["scale"]

	var key_position: Dictionary = bone["key_position"]
	var positions: PackedVector3Array = key_position["values"]
	if not positions.is_empty():
		position = _sample_vector(positions, FRAME_BASE / float(key_position["rate"]), frame)

	var key_rotation: Dictionary = bone["key_rotation"]
	var rotations: PackedVector4Array = key_rotation["values"]
	if not rotations.is_empty():
		var sample: = _key_sample(frame, FRAME_BASE / float(key_rotation["rate"]), 
			rotations.size())
		rotation = _rotation_key(rotations, sample[0])
		if sample[1] > 0.0:
			rotation = rotation.slerp(_rotation_key(rotations, sample[0] + 1), sample[1])

	var key_scale: Dictionary = bone["key_scale"]
	var scales: PackedVector3Array = key_scale["values"]
	if not scales.is_empty():
		scale = _sample_vector(scales, FRAME_BASE / float(key_scale["rate"]), frame)

	return _make_transform(position, rotation, scale)

static func _sample_vector(values: PackedVector3Array, step: float, frame: float) -> Vector3:
	var sample: = _key_sample(frame, step, values.size())
	var value: Vector3 = values[sample[0]]
	if sample[1] > 0.0:
		value = value.lerp(values[sample[0] + 1], sample[1])
	return value





func attach_clan_addon(race: int, grade: int) -> bool:
	var path: = "%s/clanaddon_%03d_%d.n3plug" % [MODEL_DIR, race, grade]\
	if grade >= 1 and grade <= 5 else ""
	if _plug_kept(_position_plugs.get(PLUG_POS_KNIGHTS_GRADE), path):
		return true
	detach_plug(PLUG_POS_KNIGHTS_GRADE)
	return path != "" and _attach_plug_file(path, null, PLUG_POS_KNIGHTS_GRADE)



var shadow_poser_skins: Array = []






func shadow_meshes() -> Array[MeshInstance3D]:
	var meshes: Array[MeshInstance3D] = []
	if skeleton == null:
		return meshes

	for child in skeleton.get_children():
		var part: = child as MeshInstance3D
		if part != null and part.has_meta("part") and not part.is_queued_for_deletion()\
		and not bool(part.get_meta("covered", false)):
			meshes.append(part)

	for attachment in _plugs:
		for child in attachment.get_children():
			if child is MeshInstance3D and not child is KoPlugTrace:
				meshes.append(child as MeshInstance3D)
				break
	return meshes

func _build_animations(animations: Array[Dictionary]) -> void :
	animation_player = AnimationPlayer.new()
	animation_player.name = "AnimationPlayer"
	add_child(animation_player)
	animation_player.mixer_applied.connect(_on_first_pose_applied, CONNECT_ONE_SHOT)

	_animation_entries = animations.duplicate()
	var library: = AnimationLibrary.new()



	animation_names.resize(animations.size())
	_sound_times.resize(animations.size())
	_strike_times.resize(animations.size())
	_blend_times.resize(animations.size())
	_loop_delays.resize(animations.size())




	var shared_library = _cache_entry.get("library")
	if shared_library != null:
		_library = shared_library
		animation_names = _cache_entry["names"]
		_sound_times = _cache_entry["sound_times"]
		_strike_times = _cache_entry["strike_times"]
		_blend_times = _cache_entry["blend_times"]
		_loop_delays = _cache_entry["loop_delays"]
		animation_player.add_animation_library("", _library)
		_build_upper_player()
		return

	for index in animations.size():

		var entry: Dictionary = animations[index]
		var fps: float = entry["fps"]
		var sound0: float = entry["sound0"]
		var sound1: float = entry["sound1"]
		_sound_times[index] = Vector2(
			(sound0 - entry["start"]) / fps\
			if sound0 > entry["start"] and fps > 0.0 else 0.0, 
			(sound1 - entry["start"]) / fps\
			if sound1 > entry["start"] and fps > 0.0 else 0.0)

		var strike0: float = entry["strike0"]
		var strike1: float = entry["strike1"]
		_strike_times[index] = Vector2(
			(strike0 - entry["start"]) / fps\
			if strike0 > entry["start"] and fps > 0.0 else 0.0, 
			(strike1 - entry["start"]) / fps\
			if strike1 > entry["start"] and fps > 0.0 else 0.0)
		_blend_times[index] = entry["blend"]




		_loop_delays[index] = 1 if int(entry["blend_flags"]) & 1\
		and _is_looping(index) and entry["blend"] > 0.0\
		and entry["end"] > entry["start"] and fps > 0.0 else 0





		animation_names[index] = "ani_%d" % index\
		if _has_frames(entry) else ""

	_library = library
	_cache_entry["library"] = library
	_cache_entry["names"] = animation_names
	_cache_entry["sound_times"] = _sound_times
	_cache_entry["strike_times"] = _strike_times
	_cache_entry["blend_times"] = _blend_times
	_cache_entry["loop_delays"] = _loop_delays

	animation_player.add_animation_library("", library)
	_build_upper_player()



var _library: AnimationLibrary





func _ensure_animation(animation_id: int, name: String) -> bool:
	if _library == null:
		return false
	if _library.has_animation(name):
		return true

	var animation: = _build_animation(_animation_entries[animation_id], animation_id)
	if animation == null:
		return false
	_library.add_animation(name, animation)
	return true




func _build_upper_player() -> void :
	if not _is_player or _bones.size() <= UPPER_BONE_LAST:
		return

	upper_animation_player = AnimationPlayer.new()
	upper_animation_player.name = "UpperAnimationPlayer"
	add_child(upper_animation_player)




	_upper_library = AnimationLibrary.new()
	upper_animation_player.add_animation_library("", _upper_library)


func _upper_animation_name(animation_id: int) -> String:
	if _upper_library == null or animation_id < 0\
	or animation_id >= _animation_entries.size():
		return ""

	var name: = "upper_%d" % animation_id
	if _upper_library.has_animation(name):
		return name

	var animation: = _build_animation(_animation_entries[animation_id], 
		animation_id, UPPER_BONE_FIRST, UPPER_BONE_LAST)
	if animation == null:
		return ""



	animation.loop_mode = Animation.LOOP_NONE
	_upper_lengths[animation_id] = animation.length
	_upper_library.add_animation(name, animation)
	return name



func _build_animation(entry: Dictionary, animation_id: int, 
		bone_first: int = 0, bone_last: int = -1) -> Animation:
	var start: float = entry["start"]
	var end: float = entry["end"]
	var fps: float = entry["fps"]
	if not _has_frames(entry):
		return null

	var animation: = Animation.new()



	animation.length = (end - start) / fps if end > start else 1.0 / fps
	animation.loop_mode = Animation.LOOP_LINEAR\
	if _is_looping(animation_id) and not _has_loop_delay(animation_id)\
	else Animation.LOOP_NONE

	var last: = _bones.size() - 1 if bone_last < 0 else mini(bone_last, 
		_bones.size() - 1)
	for index in range(bone_first, last + 1):
		var bone: Dictionary = _bones[index]
		var path: = "Skeleton3D:%s" % bone["name"]

		_add_vector_track(animation, path, bone["key_position"], start, end, fps, 
			Animation.TYPE_POSITION_3D)
		_add_rotation_track(animation, path, bone["key_rotation"], start, end, fps)
		_add_vector_track(animation, path, bone["key_scale"], start, end, fps, 
			Animation.TYPE_SCALE_3D)

	return animation




func _has_frames(entry: Dictionary) -> bool:
	var start: float = entry["start"]
	var end: float = entry["end"]
	if float(entry["fps"]) <= 0.0:
		return false
	return end > start or (_select_stage and end == start)



func _is_looping(animation_id: int) -> bool:
	if _select_stage:
		return false
	if _is_player:
		return animation_id in LOOPING_ANIMATIONS\
		or animation_id in GameData.BREATH_ANIMATIONS
	return animation_id in NPC_LOOPING_ANIMATIONS


func _has_loop_delay(animation_id: int) -> bool:
	return animation_id >= 0 and animation_id < _loop_delays.size()\
	and _loop_delays[animation_id] != 0






func _start_loop_delay() -> void :
	var name: = animation_names[_current_animation]
	var blend: = _blend_times[_current_animation]
	animation_player.play(name, blend, 0.0)
	_blend_hold = _BlendHold.new(name, blend)
	_previous_time = 0.0
	_once_clock = 0.0




static func _key_sample(frame: float, step: float, count: int) -> Array:
	var index: = int(frame / step)
	if index >= count - 1:
		return [count - 1, 0.0]
	return [index, (frame - index * step) / step]






static func _track_frames(start: float, end: float, step: float, 
		count: int) -> PackedFloat32Array:
	var frames: = PackedFloat32Array([start])
	var first: = floori(start / step) + 1
	while first * step <= start:
		first += 1
	var last: = mini(ceili(end / step) - 1, count - 1)
	while last * step >= end:
		last -= 1
	for i in range(maxi(first, 0), last + 1):
		frames.append(i * step)
	frames.append(end)
	return frames

func _add_vector_track(animation: Animation, path: String, keys: Dictionary, 
		start: float, end: float, fps: float, type: Animation.TrackType) -> void :
	var values: PackedVector3Array = keys["values"]
	if values.is_empty():
		return

	var step: float = FRAME_BASE / float(keys["rate"])
	var track: = animation.add_track(type)
	animation.track_set_path(track, path)

	for frame in _track_frames(start, end, step, values.size()):
		var sample: = _key_sample(frame, step, values.size())
		var value: Vector3 = values[sample[0]]
		if sample[1] > 0.0:
			value = value.lerp(values[sample[0] + 1], sample[1])

		var time: float = (frame - start) / fps
		if type == Animation.TYPE_POSITION_3D:
			animation.position_track_insert_key(track, time, KoWorld.to_scene(value))
		else:
			animation.scale_track_insert_key(track, time, value)

func _add_rotation_track(animation: Animation, path: String, keys: Dictionary, 
		start: float, end: float, fps: float) -> void :
	var values: PackedVector4Array = keys["values"]
	if values.is_empty():
		return

	var step: float = FRAME_BASE / float(keys["rate"])
	var track: = animation.add_track(Animation.TYPE_ROTATION_3D)
	animation.track_set_path(track, path)

	for frame in _track_frames(start, end, step, values.size()):
		var sample: = _key_sample(frame, step, values.size())
		var value: = _rotation_key(values, sample[0])
		if sample[1] > 0.0:

			value = value.slerp(_rotation_key(values, sample[0] + 1), sample[1])

		animation.rotation_track_insert_key(track, (frame - start) / fps, 
			KoWorld.rotation_to_scene(value))





static func _rotation_key(values: PackedVector4Array, index: int) -> Quaternion:
	if index < 0 or index >= values.size():
		return Quaternion.IDENTITY

	var raw: Vector4 = values[index]
	var value: = Quaternion(raw.x, raw.y, raw.z, raw.w)
	return value if value.length_squared() > 0.0001 else Quaternion.IDENTITY



















func attach_plug(item_id: int, plug_position: int = -1) -> bool:
	if item_id <= 0:
		return false

	var path: = item_plug_path(item_id)
	if _plug_kept(_position_plugs.get(plug_position), path):


		_plug_items[plug_position] = item_id
		_refresh_upgrade_glow()
		return true
	detach_plug(plug_position)

	if path == "" or not _attach_plug_file(path, null, plug_position, 
			_hand_joint(item_id, plug_position), _is_hand(plug_position)):
		return false
	if plug_position >= 0:
		_plug_items[plug_position] = item_id
	_refresh_upgrade_glow()
	return true





static func _plug_kept(attachment: Node, path: String) -> bool:
	return attachment != null and path != "" and attachment.get_meta("file", "") == path


static func _is_hand(plug_position: int) -> bool:
	return plug_position == PLUG_POS_RIGHTHAND or plug_position == PLUG_POS_LEFTHAND





static func item_resource_name(item_id: int, race: int) -> String:
	var entry = GameData.item(item_id)
	if entry == null or int(entry.get("resrc", 0)) == 0:
		return ""
	var resrc: = int(entry.get("resrc", 0))
	var extension: = GameData.item_extension(item_id)
	if int(extension.get("resrc", 0)) != 0:
		resrc = int(extension.get("resrc", 0))
	return "%d_%04d_%02d_%d" % [resrc / 10000000, 
		(resrc / 1000) % 10000 + maxi(race, 0), (resrc / 10) % 100, resrc % 10]


static func item_plug_path(item_id: int) -> String:
	var resource: = item_resource_name(item_id, -1)
	return "" if resource == "" else "%s/plug_%s.n3plug" % [MODEL_DIR, resource]









func _hand_joint(item_id: int, plug_position: int) -> int:
	if not _is_hand(plug_position):
		return -1

	var kind: = "joint_rh"
	if plug_position == PLUG_POS_LEFTHAND:
		var entry = GameData.item(item_id)
		var item_class: = 0 if entry == null else int(entry.get("class", 0))
		kind = "joint_lh2" if item_class == GameData.ITEM_CLASS_SHIELD else "joint_lh"
	return GameData.player_look_joint(look_id, kind) if _is_player\
	else GameData.npc_look_joint(look_id, kind)


var _position_plugs: Dictionary = {}


var _plug_items: Dictionary = {}



func attach_select_plug(name: String, plug_position: int) -> bool:
	return _attach_plug_file("%s/plug_chrselect_%s.n3plug" % [MODEL_DIR, name], 
		null, plug_position)













func attach_cape(race: int, cape_id: int) -> bool:
	_cape_race = race
	_clan_cape = cape_id
	var tinted: = _cape_tint.a > 0.0
	var worn: = KoKingCapeRules.PLAIN_CAPE_ID if tinted else KoKingCapeRules.worn_cape(cape_id, _rank)
	var white: = not tinted and KoKingCapeRules.white_ground(_rank)
	var path: = "%s/cloak_%03d.n3plug" % [MODEL_DIR, race] if worn >= 0 else ""
	if _plug_kept(_cape, path) and int(_cape.get_meta("cape_id", -1)) == worn\
	and bool(_cape.get_meta("cape_white", false)) == white\
	and _cape.get_meta("cape_tint", KoEventModules.NO_CAPE_COLOUR) == _cape_tint:
		return true

	clear_cape()
	if path == "":
		return false

	var material: = ShaderMaterial.new()
	material.shader = KoMaterial.CLOAK_SHADER



	var colour: Texture2D
	if tinted:
		colour = tinted_cape_colour(_cape_tint, Settings.tex_lod_chr)
	elif white:
		colour = white_cape_colour(worn, Settings.tex_lod_chr)
	else:
		colour = KoMaterial.load_texture("%s/item/cloak_c_%02d.n3tex" % [TEXTURE_DIR, worn % 100], Settings.tex_lod_chr)
	if colour == null:
		return false
	material.set_shader_parameter("albedo", colour)

	var pattern_id: = worn / 100
	if pattern_id > 0:
		var pattern: = KoMaterial.load_texture("%s/item/cloak_m_%02d.n3tex"
			%[TEXTURE_DIR, pattern_id], Settings.tex_lod_chr)
		if pattern != null:
			material.set_shader_parameter("pattern", pattern)
			material.set_shader_parameter("has_pattern", true)


	if _cape_symbol != null and not tinted:
		_set_cape_symbol_parameters(material, _cape_symbol)

	if not _attach_plug_file(path, material):
		return false

	_cape = _plugs[_plugs.size() - 1]
	_cape.set_meta("cape_id", worn)
	_cape.set_meta("cape_white", white)
	_cape.set_meta("cape_tint", _cape_tint)
	return true



func set_cape_tint(colour: Color) -> void :
	if colour.a <= 0.0:
		colour = KoEventModules.NO_CAPE_COLOUR
	if colour == _cape_tint:
		return
	_cape_tint = colour
	if _cape_race >= 0:
		attach_cape(_cape_race, _clan_cape)



func set_rank(rank: int) -> void :
	if rank == _rank:
		return
	_rank = rank
	if _cape_race >= 0:
		attach_cape(_cape_race, _clan_cape)





static var _white_cape_colours: Dictionary = {}

static func white_cape_colour(cape_id: int, lod: int) -> Texture2D:
	var path: = "%s/item/cloak_c_%02d.n3tex" % [TEXTURE_DIR, cape_id % 100]
	var key: = "%s@%d" % [path, lod]
	var cached: WeakRef = _white_cape_colours.get(key)
	if cached != null and cached.get_ref() != null:
		return cached.get_ref()

	var white: = _white_cape_image(path, lod)
	if white == null:
		return null
	white.generate_mipmaps()
	var texture: = ImageTexture.create_from_image(white)
	_white_cape_colours[key] = weakref(texture)
	return texture



static func _white_cape_image(path: String, lod: int) -> Image:
	var image: = KoTextureLoader.read_image(path)
	if image == null:
		return null
	if lod > 0 and image.has_mipmaps():
		var reduced: = KoMaterial.skip_mip_levels(image, lod)
		if reduced != null:
			image = reduced
	if image.is_compressed():
		image.decompress()
	image.clear_mipmaps()
	image.convert(Image.FORMAT_RGBA8)
	return Image.create_from_data(image.get_width(), image.get_height(), false, Image.FORMAT_RGBA8, 
		KoKingCapeRules.whiten_rgba8(image.get_data()))




static var _tinted_cape_colours: Dictionary = {}

static func tinted_cape_colour(colour: Color, lod: int) -> Texture2D:
	var key: = "%s@%d" % [colour.to_html(false), lod]
	var cached: WeakRef = _tinted_cape_colours.get(key)
	if cached != null and cached.get_ref() != null:
		return cached.get_ref()

	var white: = _white_cape_image("%s/item/cloak_c_%02d.n3tex" % [TEXTURE_DIR, KoKingCapeRules.PLAIN_CAPE_ID % 100], 
		lod)
	if white == null:
		return null
	var tinted: = Image.create_from_data(white.get_width(), white.get_height(), false, Image.FORMAT_RGBA8, 
		tint_rgba8(white.get_data(), colour))
	tinted.generate_mipmaps()
	var texture: = ImageTexture.create_from_image(tinted)
	_tinted_cape_colours[key] = weakref(texture)
	return texture



static func tint_rgba8(pixels: PackedByteArray, colour: Color) -> PackedByteArray:
	var channels: = [colour.r8, colour.g8, colour.b8]
	var tinted: = pixels.duplicate()
	for i in range(0, tinted.size(), 4):
		for channel: int in 3:
			tinted[i + channel] = (tinted[i + channel] * int(channels[channel]) + 127) / 255
	return tinted





func set_cape_symbol(texture: Texture2D) -> void :
	if texture == _cape_symbol:
		return
	_cape_symbol = texture

	if _cape == null or _cape_tint.a > 0.0:
		return
	for node in _cape.get_children():

		var mesh_node: = node as MeshInstance3D
		if mesh_node == null or not mesh_node.has_meta(SHARED_MATERIAL_META):
			continue
		var material: = (mesh_node.get_meta(SHARED_MATERIAL_META) as ShaderMaterial).duplicate() as ShaderMaterial
		_set_cape_symbol_parameters(material, texture)
		_set_node_material(mesh_node, shared_material(material))



static func _set_cape_symbol_parameters(material: ShaderMaterial, texture: Texture2D) -> void :
	material.set_shader_parameter("has_symbol", true if texture != null else null)
	material.set_shader_parameter("clan_symbol", texture)


func clear_cape() -> void :
	if _cape == null:
		return

	_plugs.erase(_cape)
	_cape.queue_free()
	_cape = null





func _load_plug_file(path: String) -> Dictionary:
	var cached: Dictionary = _plug_cache.fetch(path, {})
	if not cached.is_empty():
		return cached

	var file: = FileAccess.open(path, FileAccess.READ)
	if file == null:
		return {}

	if file.get_buffer(4).get_string_from_ascii() != "N3PL":
		push_error("Plug imzasi hatali: " + path)
		return {}

	if file.get_32() != PLUG_VERSION:
		push_error("Desteklenmeyen plug surumu (yeniden donustur): " + path)
		return {}

	var joint_index: = file.get_32()
	var position: = _read_vector3(file)

	var matrix: = []
	for _i in 9:
		matrix.append(file.get_float())
	var scale: = _read_vector3(file)

	var texture_path: = _read_string(file)
	var flags: = file.get_32()


	var positions: PackedVector3Array = KoWorld.to_scene_array(file.get_var())
	var normals: PackedVector3Array = KoWorld.to_scene_array(file.get_var())
	var uvs: PackedVector2Array = file.get_var()
	var indices: PackedInt32Array = file.get_var()
	var fx_positions: PackedVector3Array = file.get_var()
	var fx_normals: PackedVector3Array = file.get_var()
	var fx_uvs: PackedVector2Array = file.get_var()
	var fx_indices: PackedInt32Array = file.get_var()
	var trace_step: = file.get_32()
	var trace_color: = file.get_32()
	var trace0: = file.get_float()
	var trace1: = file.get_float()
	file.close()

	var arrays: = []
	arrays.resize(Mesh.ARRAY_MAX)
	arrays[Mesh.ARRAY_VERTEX] = positions
	arrays[Mesh.ARRAY_NORMAL] = normals
	arrays[Mesh.ARRAY_TEX_UV] = uvs
	arrays[Mesh.ARRAY_INDEX] = indices

	var mesh: = ArrayMesh.new()
	mesh.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arrays)

	var plug: = {"path": path, "joint": joint_index, "position": position, "matrix": matrix, "scale": scale, 
		"texture": texture_path, "flags": flags, "mesh": mesh, "trace_step": trace_step, 
		"trace_color": trace_color, "trace": Vector2(trace0, trace1)}



	if not fx_indices.is_empty():
		var fx_arrays: = []
		fx_arrays.resize(Mesh.ARRAY_MAX)
		fx_arrays[Mesh.ARRAY_VERTEX] = KoWorld.to_scene_array(fx_positions)
		fx_arrays[Mesh.ARRAY_NORMAL] = KoWorld.to_scene_array(fx_normals)
		fx_arrays[Mesh.ARRAY_TEX_UV] = fx_uvs
		fx_arrays[Mesh.ARRAY_INDEX] = fx_indices
		var fx_mesh: = ArrayMesh.new()
		fx_mesh.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, fx_arrays)
		plug["fx_mesh"] = fx_mesh
		plug["fx_axis"] = fx_normals[0]

	_plug_cache.store(path, plug)
	return plug






func _attach_plug_file(path: String, material: ShaderMaterial = null, 
		plug_position: int = -1, joint_override: int = -1, hand_scale: bool = false) -> bool:
	if skeleton == null:
		return false

	var plug: = _load_plug_file(path)
	if plug.is_empty():
		return false

	var joint_index: int = plug["joint"]
	if joint_override >= 0:
		joint_index = joint_override
	var scale: Vector3 = plug["scale"]
	if hand_scale:
		scale = Vector3.ONE * (joint_height / 1.8 * scale.y)

	if joint_index < 0 or joint_index >= skeleton.get_bone_count():
		push_warning("Plug eklemi iskelette yok: %d" % joint_index)
		return false

	var flags: int = plug["flags"]
	var instance: = MeshInstance3D.new()
	instance.mesh = plug["mesh"]


	if material != null:
		KoMaterial.set_character_render_flags(material, flags)
	_set_node_material(instance, shared_material(material) if material != null else _record_material(plug))
	instance.transform = _plug_transform(plug["matrix"], plug["position"], scale)

	instance.set_meta("trace", plug["trace"])

	instance.set_meta("plug", plug)
	instance.set_meta("lease", _plug_cache.lease(path))

	var attachment: = BoneAttachment3D.new()
	attachment.bone_idx = joint_index

	attachment.set_meta("file", path)
	skeleton.add_child(attachment)
	attachment.add_child(instance)


	var trace_step: int = plug["trace_step"]
	if trace_step > 1:
		var trace: = KoPlugTrace.new()
		trace.setup(self, joint_index, instance.transform, trace_step, plug["trace_color"], 
			plug["trace"].x, plug["trace"].y)
		attachment.add_child(trace)

	_plugs.append(attachment)
	if plug_position >= 0:
		_position_plugs[plug_position] = attachment
	return true


func get_plugs() -> Array[BoneAttachment3D]:
	return _plugs




func center() -> Vector3:
	return position + Vector3(0.0, model_height * scale.y * 0.5, 0.0)




func _measure_joints() -> void :
	var origins: = PackedVector3Array()
	if skeleton != null:
		for index in skeleton.get_bone_count():
			origins.append(skeleton.get_bone_global_rest(index).origin)
	_set_joint_box(origins)






func regenerate_collision_mesh(frame: float) -> void :
	var origins: = PackedVector3Array()
	if skeleton != null:
		for index in _bones.size():
			origins.append(joint_pose_at(index, frame).origin)
	_set_joint_box(origins)




func basic_end_frame() -> float:
	var animation: = _state_animation()
	if animation < 0 or animation >= _animation_entries.size():
		return 0.0
	return float(_animation_entries[animation]["end"])




func _regenerate_at_animation_end() -> void :
	if _current_animation < 0 or _current_animation >= _animation_entries.size():
		return
	regenerate_collision_mesh(float(_animation_entries[_current_animation]["end"]))



func _set_joint_box(origins: PackedVector3Array) -> void :
	joint_height = 0.0
	joint_radius = 0.0
	joint_box = AABB()
	joints_span_body = true
	if origins.is_empty():
		return

	var lowest: = Vector3(INF, INF, INF)
	var highest: = Vector3( - INF, - INF, - INF)
	for origin in origins:
		lowest = Vector3(minf(lowest.x, origin.x), minf(lowest.y, origin.y), 
			minf(lowest.z, origin.z))
		highest = Vector3(maxf(highest.x, origin.x), maxf(highest.y, origin.y), 
			maxf(highest.z, origin.z))

	if lowest.x == INF:
		return


	var thin: = 0
	for axis in 3:
		if highest[axis] - lowest[axis] < 0.5:
			highest[axis] += 0.25
			lowest[axis] -= 0.25
			if axis != 1:
				thin += 1

	joints_span_body = thin < 2

	joint_height = highest.y
	joint_box = AABB(lowest, highest - lowest)

	joint_radius = (highest - lowest).length() * 0.5



func drawn_box() -> AABB:
	var size: = _bounds_max - _bounds_min
	if size.x <= 0.0 or size.y <= 0.0 or size.z <= 0.0:
		return AABB()
	return AABB(_bounds_min, size)




func pick_box() -> AABB:
	if joints_span_body:
		return joint_box
	var drawn: = drawn_box()
	return joint_box if drawn.size == Vector3.ZERO else drawn



func symbol_center() -> Vector3:
	if joints_span_body:
		return global_position
	var center: = pick_box().get_center()
	return global_transform * Vector3(center.x, 0.0, center.z)


const MIRROR_Z: = Transform3D(Basis(Vector3(1, 0, 0), Vector3(0, 1, 0), Vector3(0, 0, -1)), 
	Vector3.ZERO)









func check_collision_by_box(from: Vector3, to: Vector3) -> Dictionary:
	if skeleton == null or skeleton.get_bone_count() <= 0:
		return {"hit": false, "has_point": false, "point": Vector3.ZERO, "normal": Vector3.ZERO}
	var low: = joint_box.position
	var high: = joint_box.end
	var matrix: = MIRROR_Z * skeleton.global_transform * MIRROR_Z
	var cube: = {
		"vertices": KoCollision.cube_vertices(Vector3(low.x, low.y, - high.z), 
			Vector3(high.x, high.y, - low.z)), 
		"indices": PackedInt32Array(KoCollision.CUBE_INDICES), 
		"matrix": matrix, 
		"inverse": matrix.affine_inverse(), 
	}
	var hit: = KoCollision.vmesh_collision(cube, KoWorld.to_world(from), KoWorld.to_world(to))
	if hit["has_point"]:
		hit["point"] = KoWorld.to_scene(hit["point"])
	return hit








func check_collision_precisely(origin: Vector3, direction: Vector3) -> bool:
	if _lod >= 3:
		return true
	if skeleton == null:
		return false

	var world_origin: = KoWorld.to_world(origin)
	var world_direction: = KoWorld.to_world(origin + direction) - world_origin
	for child in skeleton.get_children():
		var instance: = child as MeshInstance3D
		if instance != null and instance.has_meta("part") and bool(instance.get_meta("shown", false))\
		and _skin_hit(instance, world_origin, world_direction):
			return true
	return false

func _skin_hit(instance: MeshInstance3D, origin: Vector3, direction: Vector3) -> bool:
	var levels: Array = (instance.get_meta("part") as Dictionary).get("levels", [])
	if levels.is_empty() or instance.skin == null:
		return false
	var data: Dictionary = levels[clampi(_lod, 0, levels.size() - 1)]
	var positions: PackedVector3Array = data["positions"]
	var bones: PackedInt32Array = data["bones"]
	var weights: PackedFloat32Array = data["weights"]
	var indices: PackedInt32Array = data["indices"]
	if indices.is_empty():
		return false

	var skin: = instance.skin
	var matrices: Array[Transform3D] = []
	for bind in skin.get_bind_count():
		matrices.append(skeleton.get_bone_global_pose(skin.get_bind_bone(bind))
			* skin.get_bind_pose(bind))

	var to_scene: = skeleton.global_transform
	var influences: = weights.size() / maxi(positions.size(), 1)
	var world: = PackedVector3Array()
	world.resize(positions.size())
	for vertex in positions.size():
		var skinned: = Vector3.ZERO
		for k in influences:
			var weight: = weights[vertex * influences + k]
			if weight > 0.0:
				skinned += (matrices[bones[vertex * influences + k]] * positions[vertex]) * weight
		world[vertex] = KoWorld.to_world(to_scene * skinned)

	for face in range(0, indices.size(), 3):
		if KoCollision.intersects(origin, direction, world[indices[face]], 
				world[indices[face + 1]], world[indices[face + 2]]):
			return true
	return false



func plug_trace(plug_position: int) -> Vector2:
	var instance: = _plug_instance(plug_position)
	return Vector2.ZERO if instance == null else instance.get_meta("trace", Vector2.ZERO)





func plug_trace_point(plug_position: int, trace: float) -> Vector3:
	var instance: = _plug_instance(plug_position)
	if instance == null:
		return root_position()
	return instance.global_transform * Vector3(0.0, trace, 0.0)






func check_collision_to_target_by_plug(target: KoCharacter, plug_position: int) -> Dictionary:
	var trace: = plug_trace(plug_position)
	if target == null or trace.x >= trace.y or target.is_dying():
		return {"hit": false, "has_point": false, "point": Vector3.ZERO, "normal": Vector3.ZERO}
	var start: = plug_trace_point(plug_position, trace.x)
	var end: = plug_trace_point(plug_position, trace.y)
	end += (end - start) * 1.0
	return target.check_collision_by_box(start, end)

func _plug_instance(plug_position: int) -> Node3D:
	var attachment: BoneAttachment3D = _position_plugs.get(plug_position)
	if attachment == null or attachment.get_child_count() == 0:
		return null
	return attachment.get_child(0) as Node3D




func head_anchor_height() -> float:
	return joint_height * scale.y




func radius() -> float:
	return joint_radius * scale.y




func root_height() -> float:
	if skeleton == null or skeleton.get_bone_count() == 0:
		return 0.0
	return skeleton.get_bone_global_pose(0).origin.y * scale.y



func root_position() -> Vector3:
	if skeleton == null or skeleton.get_bone_count() == 0:
		return global_position
	return skeleton.global_transform * skeleton.get_bone_global_pose(0).origin






enum ActionState{BASIC, ATTACK, SPELLMAGIC}
var action_state: = ActionState.BASIC


var _state_next: = ActionState.BASIC




var attack_continue: = Callable()










var magic_animation: = -1






var disguised_body: = false






func skill_motion(table_animation: int, at_enemy: bool) -> int:
	if not disguised_body or table_animation < 0:
		return table_animation
	return disguise_skill_clip(at_enemy, randi() % 2)







static func disguise_skill_clip(at_enemy: bool, roll: int) -> int:
	return ANI_NPC_ATTACK0 + clampi(roll, 0, 1) if at_enemy else -1


static func is_disguise_attack_clip(animation_id: int) -> bool:
	return animation_id == ANI_NPC_ATTACK0 or animation_id == ANI_NPC_ATTACK0 + 1



func play_spell(animation_id: int, freeze_time: float = 0.0) -> void :


	if _dying:
		return
	clear_animation_queue()
	action_state = ActionState.SPELLMAGIC
	_state_next = ActionState.BASIC
	magic_animation = animation_id
	var clip: = animation_id
	var blend: = -1.0
	if disguised_body:





		if not is_disguise_attack_clip(animation_id):
			clip = ANI_BREATH
		blend = 0.0
		_current_animation = -1
		if animation_player != null:
			animation_player.stop()
	if play_animation(clip, blend, freeze_time):
		_once_and_freeze = true
		_start_once_clock()






func enter_spell_state() -> bool:
	if _dying or _sitting:
		return false
	action_state = ActionState.SPELLMAGIC
	_state_next = ActionState.BASIC
	clear_animation_queue()
	return true




func play_strike(animation_id: int) -> void :
	queue_animation(animation_id, true)
	if _current_animation == animation_id:
		_skill_clip = KoSkillRules.SKILL_CLIP_STRIKE



func strike_outlasts(magic_type: int, moral: int, cast_time: int) -> bool:
	return KoSkillRules.strike_outlasts(magic_type, moral, cast_time, _skill_clip, rest_seconds())








const CAST_FREEZE_TIME: = 10.0



var _silent_archery_cast: = false

var _skill_clip: = KoSkillRules.SKILL_CLIP_NONE

var _cast_end_animation: = -1



var _cast_rest_time: = 0.0


func skill_clip() -> int:
	return _skill_clip



func rest_seconds() -> float:
	if animation_player == null or not animation_player.is_playing():
		return 0.0
	var left: = animation_player.current_animation_length - animation_player.current_animation_position
	if _blend_hold != null:
		left += maxf(_blend_hold.blend - _blend_hold.clock, 0.0)
	return maxf(left, 0.0)


func _clip_seconds(animation_id: int) -> float:
	if animation_id < 0 or animation_id >= animation_names.size():
		return 0.0
	var name: = animation_names[animation_id]
	if name == "" or not _ensure_animation(animation_id, name):
		return 0.0
	return _library.get_animation(name).length









func begin_cast(animation_id: int, read_seconds: float = 0.0, spell_fit: bool = false,
		silent_archery: bool = false) -> void :
	if _skill_clip == KoSkillRules.SKILL_CLIP_REST:
		_finish_cast_rest()
	if silent_archery:
		if _dying:
			return
		clear_animation_queue()
		action_state = ActionState.SPELLMAGIC
		_state_next = ActionState.BASIC
		magic_animation = animation_id
		_silent_archery_cast = true
		_draw_speed = 1.0
		_spell_fit = spell_fit
		play_animation(_state_animation(), -1.0, 0.0, false)
		_skill_clip = KoSkillRules.SKILL_CLIP_READING
		return
	_silent_archery_cast = false
	play_spell(animation_id, CAST_FREEZE_TIME)
	_draw_speed = 1.0
	_spell_fit = false

	if action_state == ActionState.SPELLMAGIC and _current_animation == animation_id:
		_skill_clip = KoSkillRules.SKILL_CLIP_READING
		_spell_fit = spell_fit
		_draw_speed = draw_speed_of(animation_id, read_seconds, spell_fit)





var _draw_speed: = 1.0



var _spell_fit: = false




func draw_speed_of(animation_id: int, read_seconds: float, spell_fit: bool = false) -> float:
	if animation_id < 0 or animation_id >= _animation_entries.size():
		return 1.0
	var at: = 0.0
	if spell_fit:
		at = _strike_times[animation_id].x if animation_id < _strike_times.size() else 0.0
	else:
		var release: int = DRAW_RELEASE_CLIPS.get(animation_id, -1)
		if release < 0 or release >= _animation_entries.size():
			return 1.0
		var read: Dictionary = _animation_entries[animation_id]
		at = KoSkillRules.release_offset(float(read["start"]), float(read["end"]), float(read["fps"]), 
			float(_animation_entries[release]["start"]))
	var blend: float = _blend_times[animation_id] if animation_id < _blend_times.size() else 0.0
	return KoSkillRules.draw_clip_speed(blend, at, read_seconds)












func end_cast(read_heal: bool, end_animation: int) -> void :
	if _silent_archery_cast:
		_silent_archery_cast = false
		_skill_clip = KoSkillRules.SKILL_CLIP_NONE
		_spell_fit = false
		_once_and_freeze = false
		_freeze_remaining = 0.0
		action_state = ActionState.BASIC
		_state_next = ActionState.BASIC
		clear_animation_queue()
		play_animation(_state_animation(), -1.0, 0.0, false)
		return
	if end_animation < 0 or _skill_clip == KoSkillRules.SKILL_CLIP_REST:
		return
	if disguised_body:
		_end_disguised_cast()
		return
	if KoSkillRules.cast_clip_plays_out(read_heal, _spell_fit, _skill_clip, end_animation, rest_seconds(), 
			_clip_seconds(end_animation)):
		_skill_clip = KoSkillRules.SKILL_CLIP_REST
		_cast_end_animation = end_animation
		_cast_rest_time = 0.0
		_freeze_remaining = 0.0
		return
	play_spell(end_animation)












func _end_disguised_cast() -> void :
	if action_state == ActionState.ATTACK:
		return
	if action_state == ActionState.SPELLMAGIC and is_disguise_attack_clip(_current_animation)\
	and rest_seconds() > 0.0:
		action_state = ActionState.ATTACK
		_state_next = ActionState.BASIC
		_freeze_remaining = 0.0
		return


	_once_and_freeze = false
	_freeze_remaining = 0.0
	_skill_clip = KoSkillRules.SKILL_CLIP_NONE
	play_basic()




func _finish_cast_rest() -> void :
	_skill_clip = KoSkillRules.SKILL_CLIP_NONE


	var replaces: = _current_animation != _cast_end_animation or not animation_player.is_playing()
	play_spell(_cast_end_animation)
	if not replaces or _current_animation != _cast_end_animation:
		return


	var length: = animation_player.current_animation_length
	var start: = minf(KoSkillRules.end_animation_start(_cast_rest_time, length), maxf(length - 0.0001, 0.0))
	if start > 0.0:
		animation_player.seek(start, true)
		_previous_time = start
		_once_clock = start



var _once_and_freeze: = false





var _once_clock: = 0.0



func _start_once_clock() -> void :
	_once_clock = animation_player.current_animation_position if animation_player != null else 0.0








const ONCE_CLOCK_SLACK: = 0.001

static func once_clip_ended(previous: float, now: float, clock: float, length: float) -> bool:
	return now < previous or clock >= length + ONCE_CLOCK_SLACK


func is_sitting() -> bool:
	return _sitting




func joint_position(joint_index: int) -> Vector3:
	if skeleton == null or joint_index < 0\
	or joint_index >= skeleton.get_bone_count():
		return global_position
	return (skeleton.global_transform\
	* skeleton.get_bone_global_pose(joint_index)).origin





func detach_plug(plug_position: int) -> void :
	var node: BoneAttachment3D = _position_plugs.get(plug_position)
	if node == null:
		return

	_position_plugs.erase(plug_position)
	_plug_items.erase(plug_position)
	_plugs.erase(node)
	node.queue_free()








func _plug_transform(matrix: Array, position: Vector3, scale: Vector3) -> Transform3D:
	var m02: float = - matrix[2]
	var m12: float = - matrix[5]
	var m20: float = - matrix[6]
	var m21: float = - matrix[7]

	var basis: = Basis(
		Vector3(matrix[0], matrix[1], m02), 
		Vector3(matrix[3], matrix[4], m12), 
		Vector3(m20, m21, matrix[8]))

	return Transform3D(basis.scaled_local(scale), KoWorld.to_scene(position * scale))










var move_speed_delta: = 1.0
var attack_speed_delta: = 1.0




var move_state: = false
var _move_running: = true
var _move_backward: = false




var _animation_queue: Array[int] = []



func queue_animation(animation_id: int, immediately: bool = false) -> void :

	if _dying:
		return

	if immediately:
		_animation_queue.clear()
		play_animation(animation_id)
		return

	_animation_queue.append(animation_id)

func clear_animation_queue() -> void :
	_animation_queue.clear()







func play_animation(animation_id: int, blend: float = -1.0, 
		freeze_time: float = 0.0, stop_upper: bool = true) -> bool:
	if animation_player == null or animation_id < 0\
	or animation_id >= animation_names.size():
		return false

	var name: = animation_names[animation_id]
	if name == "":
		return false



	if _current_animation == animation_id and (animation_player.is_playing()
			or _has_loop_delay(animation_id)):
		return true

	if blend < 0.0:
		blend = _blend_times[animation_id]\
		if animation_id < _blend_times.size() else 0.25

	if not _ensure_animation(animation_id, name):
		return false





	animation_player.play(name, blend, 0.0 if blend > 0.0 else 1.0)
	_blend_hold = _BlendHold.new(name, blend) if blend > 0.0 else null
	_current_animation = animation_id
	_previous_time = 0.0
	_once_clock = 0.0
	_freeze_remaining = freeze_time
	_animation_ended = false
	_once_and_freeze = false


	_skill_clip = KoSkillRules.SKILL_CLIP_NONE



	if stop_upper:
		stop_upper_animation()
	return true



var _freeze_remaining: = 0.0





func play_upper_animation(animation_id: int, freeze_time: float = 0.0) -> bool:
	if upper_animation_player == null or animation_id == _upper_animation:
		return false

	var name: = _upper_animation_name(animation_id)
	if name == "":
		return false

	var blend: float = _blend_times[animation_id]\
	if animation_id < _blend_times.size() else 0.25




	var clip: Animation = _upper_library.get_animation(name)
	clip.length = float(_upper_lengths[animation_id]) + freeze_time + blend
	_upper_previous_time = 0.0




	if not upper_animation_player.is_playing():
		var seed: = _upper_animation_name(_current_animation)
		if seed != "":


			var seed_clip: Animation = _upper_library.get_animation(seed)
			seed_clip.length = float(_upper_lengths[_current_animation])

			upper_animation_player.play(seed)
			upper_animation_player.seek(minf(
				animation_player.current_animation_position, seed_clip.length), 
				true)


	upper_animation_player.play(name, blend, 0.0 if blend > 0.0 else 1.0)
	_upper_blend_hold = _BlendHold.new(name, blend) if blend > 0.0 else null
	_upper_animation = animation_id
	return true

func stop_upper_animation() -> void :
	if upper_animation_player == null or _upper_animation < 0:
		return

	upper_animation_player.stop()
	_upper_animation = -1
	_upper_blend_hold = null





class _BlendHold:
	extends RefCounted
	var name: String
	var blend: float
	var clock: = 0.0
	var ended: = false

	func _init(animation_name: String, blend_time: float) -> void :
		name = animation_name
		blend = blend_time

var _blend_hold: _BlendHold
var _upper_blend_hold: _BlendHold



func _tick_blend_hold(player: AnimationPlayer, hold: _BlendHold, delta: float, 
		speed: float) -> _BlendHold:
	if hold == null or player == null:
		return null
	if player.current_animation != hold.name:
		return null
	if hold.ended:
		player.play(hold.name, 0.0, 1.0)
		return null
	hold.clock += KoWorld.frame_seconds(delta) * speed
	if hold.clock > hold.blend:
		hold.ended = true
	return hold


func is_blend_held() -> bool:
	return _blend_hold != null

func current_animation() -> int:
	return _current_animation










var _duration_color: = Color.WHITE
var _duration_time: = 0.0
var _duration_time_cur: = 0.0

func set_duration_color(color: Color, seconds: float) -> void :
	_duration_color = color
	_duration_time = seconds
	_duration_time_cur = 0.0



func _tick_scale(delta: float) -> void :
	var current: = scale.y
	if is_equal_approx(current, _scale_to_set):
		return

	var step: = absf(_scale_to_set - _scale_prev) * delta
	var next: = current + (step if _scale_to_set > current else - step)
	if (_scale_to_set > current and next > _scale_to_set)\
	or (_scale_to_set < current and next < _scale_to_set):
		next = _scale_to_set

	scale = Vector3.ONE * next




func _tick_flicker(delta: float) -> void :

	if (stealth_state != 0 or operator_drawn == KoOperatorVisibilityRules.DRAWN_FAINT)\
	and not _dying and not _dead:
		set_alpha_factor(KoSkillRules.STEALTH_ALPHA)
		return

	var factor: = _flicker if _flicker != 1.0 else BLINK_FLICKER if blink_shown else 1.0
	if factor == 1.0 or _dying or _dead:
		return

	_flicker_time += delta
	if _flicker_time >= 1.0:
		_flicker_time = 0.0

	set_alpha_factor(factor if _flicker_time < 0.5 else factor * 0.5)

func _tick_duration_color(delta: float) -> void :
	if _duration_time <= 0.0:
		return

	if _duration_time_cur > _duration_time:
		_duration_time = 0.0
		_duration_time_cur = 0.0
		_set_instance_color(Color.WHITE, 1.0)
	else:
		_set_instance_color(_duration_color, _duration_time_cur / _duration_time)

	_duration_time_cur += delta



func _set_instance_color(color: Color, mix: float) -> void :
	var tint: = Vector3(color.r, color.g, color.b)
	var plain: = tint == Vector3.ONE and mix == 1.0
	set_material_values({"duration_color": null if plain else tint, "duration_mix": null if plain else mix})





var _scale_to_set: = 1.0
var _scale_prev: = 1.0





var _flicker: = 1.0
var _flicker_time: = 0.0


const BLINK_FLICKER: = 0.7





var blink_shown: = false:
	set(value):
		if value == blink_shown:
			return
		blink_shown = value
		_flicker_time = 0.0

		if not value and _flicker == 1.0 and stealth_state == 0 and not _dying and not _dead\
		and operator_drawn != KoOperatorVisibilityRules.DRAWN_FAINT:
			set_alpha_factor(1.0)





var _sitting: = false





var operator_drawn: = KoOperatorVisibilityRules.DRAWN_NORMAL:
	set(value):
		if value == operator_drawn:
			return
		var was_faint: = operator_drawn == KoOperatorVisibilityRules.DRAWN_FAINT
		operator_drawn = value

		if was_faint and stealth_state == 0 and _flicker == 1.0 and not _dying and not _dead:
			set_alpha_factor(1.0)


func is_unseen() -> bool:
	return hidden_by_stealth or operator_drawn == KoOperatorVisibilityRules.DRAWN_NOT






var stealth_state: = 0:
	set(value):
		if value == stealth_state:
			return
		stealth_state = value

		if value == 0 and _flicker == 1.0 and not _dying and not _dead\
		and operator_drawn != KoOperatorVisibilityRules.DRAWN_FAINT:
			set_alpha_factor(1.0)
var hidden_by_stealth: = false



var culled: = false




var asleep: = false

func set_asleep(value: bool) -> void :
	if asleep == value:
		return
	asleep = value
	if value:
		_write_first_pose()
	var mode: = Node.PROCESS_MODE_DISABLED if value else Node.PROCESS_MODE_INHERIT
	for child in get_children():
		child.process_mode = mode
	if not value:
		flush_merged()
	if value:
		if not child_order_changed.is_connected(_on_children_changed_asleep):
			child_order_changed.connect(_on_children_changed_asleep)
	elif child_order_changed.is_connected(_on_children_changed_asleep):
		child_order_changed.disconnect(_on_children_changed_asleep)


var _anim_interval: = 0.0
var _anim_wait: = 0.0

func set_animation_interval(seconds: float) -> void :
	if _anim_interval == seconds:
		return
	_anim_interval = seconds
	_anim_wait = 0.0
	_apply_animation_callback_mode()



func _apply_animation_callback_mode() -> void :
	var mode: = AnimationMixer.ANIMATION_CALLBACK_MODE_PROCESS_MANUAL if _anim_interval > 0.0\
	else AnimationMixer.ANIMATION_CALLBACK_MODE_PROCESS_IDLE
	if animation_player != null and animation_player.callback_mode_process != mode:
		animation_player.callback_mode_process = mode
	if upper_animation_player != null and upper_animation_player.callback_mode_process != mode:
		upper_animation_player.callback_mode_process = mode


var _plug_fx_enabled: = true

func set_plug_fx_enabled(value: bool) -> void :
	if _plug_fx_enabled == value:
		return
	_plug_fx_enabled = value
	var mode: = Node.PROCESS_MODE_INHERIT if value else Node.PROCESS_MODE_DISABLED
	for attachment in _plugs:
		if not is_instance_valid(attachment):
			continue
		for child in attachment.get_children():
			if child is KoPlugTrace:
				(child as Node3D).visible = value
				child.process_mode = mode
			for effect in child.get_children():
				if effect is KoPlugFx:
					(effect as Node3D).visible = value
					effect.process_mode = mode


var _plug_tails_enabled: = true

func set_plug_tails_enabled(value: bool) -> void :
	if _plug_tails_enabled == value:
		return
	_plug_tails_enabled = value
	for attachment in _plugs:
		if not is_instance_valid(attachment):
			continue
		for child in attachment.get_children():
			for effect in child.get_children():
				if effect is KoPlugFx:
					(effect as KoPlugFx).tails_enabled = value


func _on_children_changed_asleep() -> void :
	for child in get_children():
		if child.process_mode != Node.PROCESS_MODE_DISABLED:
			child.process_mode = Node.PROCESS_MODE_DISABLED


var look_id: = 0


func scale_to(target: float) -> void :
	_scale_to_set = target
	_scale_prev = scale.y



func set_flicker(factor: float) -> void :
	_flicker = clampf(factor, 0.1, 1.0)
	_flicker_time = 0.0
	if _flicker == 1.0:
		set_alpha_factor(1.0)

func flicker_factor() -> float:
	return _flicker







func apply_abnormal(state: int) -> void :
	match state:
		ABNORMAL_NORMAL:
			scale_to(1.0)
			set_flicker(1.0)
		ABNORMAL_GIANT:
			scale_to(2.0)
			set_flicker(1.0)
		ABNORMAL_DWARF:
			scale_to(0.5)
			set_flicker(1.0)
		ABNORMAL_BLINKING:
			set_flicker(BLINK_FLICKER)

const ABNORMAL_NORMAL: = 1
const ABNORMAL_GIANT: = 2
const ABNORMAL_DWARF: = 3
const ABNORMAL_BLINKING: = 4







var _alpha_factor: = 1.0




func use_texture_alpha() -> void :
	set_material_values({"texture_alpha": true})

func set_alpha_factor(factor: float) -> void :
	if factor == _alpha_factor:
		return
	_alpha_factor = factor
	for node in _material_nodes():
		_apply_material(node, {})









static var _shared_materials: Dictionary = {}

const SHARED_PRUNE_MIN: = 256
static var _shared_prune_at: = SHARED_PRUNE_MIN

static var _uniform_names: Dictionary = {}



static var _uniform_defaults: Dictionary = {}

const SHARED_MATERIAL_META: = "shared_material"
const OWN_SOURCE_META: = "own_material_source"



static func shared_material(material: ShaderMaterial) -> ShaderMaterial:
	var key: = material_key(material)
	var weak: WeakRef = _shared_materials.get(key)
	var found: ShaderMaterial = null if weak == null else weak.get_ref()
	if found != null:
		return found
	if _shared_materials.size() >= _shared_prune_at:
		KoSessionCache.prune_dead(_shared_materials)
		_shared_prune_at = maxi(SHARED_PRUNE_MIN, _shared_materials.size() * 2)
	_shared_materials[key] = weakref(material)
	return material



static func material_key(material: ShaderMaterial) -> String:
	var names: PackedStringArray = _uniform_names.get(material.shader, PackedStringArray())
	if names.is_empty():
		var found: Array = []
		for uniform: Dictionary in material.shader.get_shader_uniform_list():
			names.append(uniform["name"])
			found.append(RenderingServer.shader_get_parameter_default(material.shader.get_rid(), uniform["name"]))
		_uniform_names[material.shader] = names
		_uniform_defaults[material.shader] = found
	var defaults: Array = _uniform_defaults[material.shader]
	var parts: = PackedStringArray([str(material.shader.get_instance_id()), str(KoMaterial.draw_priority(material))])
	for index in names.size():
		var value: Variant = material.get_shader_parameter(names[index])
		if value == null:
			value = defaults[index]
		parts.append("#%d" % (value as Object).get_instance_id() if value is Object else var_to_str(value))
	return "|".join(parts)


static func _record_material(record: Dictionary) -> ShaderMaterial:
	if not record.has("built_material"):
		record["built_material"] = shared_material(_make_material(record["texture"], record["flags"]))
	return record["built_material"]




var _material_values: Dictionary = {}



func set_material_values(values: Dictionary) -> void :
	var changed: = {}
	for name: String in values:
		var value: Variant = values[name]
		if value == null:
			if not _material_values.has(name):
				continue
			_material_values.erase(name)
		elif _material_values.has(name) and _material_values[name] == value:
			continue
		else:
			_material_values[name] = value
		changed[name] = value
	if changed.is_empty():
		return
	for node in _material_nodes():
		_apply_material(node, changed)



func _material_nodes() -> Array[MeshInstance3D]:
	if KoPerfMonitor.on: KoPerfMonitor.find_children += 1
	var nodes: Array[MeshInstance3D] = []
	for node in find_children("*", "MeshInstance3D", true, false):
		if node.has_meta(SHARED_MATERIAL_META):
			nodes.append(node)
	return nodes


func _set_node_material(node: MeshInstance3D, shared: ShaderMaterial) -> void :
	node.set_meta(SHARED_MATERIAL_META, shared)
	_apply_material(node, _material_values)





func _apply_material(node: MeshInstance3D, changed: Dictionary) -> void :
	var shared: ShaderMaterial = node.get_meta(SHARED_MATERIAL_META)
	var fading: = _alpha_factor < 1.0
	if not fading and _material_values.is_empty():
		if node.material_override != shared:
			node.material_override = shared

			node.remove_meta(OWN_SOURCE_META)
		return
	var own: = node.material_override as ShaderMaterial
	if own == null or own == shared or node.get_meta(OWN_SOURCE_META, null) != shared\
	or (own.shader != shared.shader) != fading:
		own = KoMaterial.character_fade_variant(shared) if fading else shared.duplicate() as ShaderMaterial
		node.set_meta(OWN_SOURCE_META, shared)
		node.material_override = own
		changed = _material_values
	for name: String in changed:
		var value: Variant = changed[name]
		own.set_shader_parameter(name, shared.get_shader_parameter(name) if value == null else value)
	if fading:
		own.set_shader_parameter("alpha_factor", _alpha_factor)



var _right_hand_item: = 0
var _right_hand_class: = GameData.ITEM_CLASS_UNKNOWN


var _left_hand_item: = 0
var _left_hand_class: = GameData.ITEM_CLASS_UNKNOWN


var _breath_base: = GameData.ANI_BREATH




func set_hands(right_item_id: int, left_item_id: int) -> void :
	_right_hand_item = right_item_id
	_right_hand_class = GameData.item_class(right_item_id)
	_left_hand_item = left_item_id
	_left_hand_class = GameData.item_class(left_item_id)
	_breath_base = GameData.breath_animation(_right_hand_class, 
		GameData.item_weight(right_item_id), GameData.item_class(left_item_id))
	if not move_state and not _dying:
		play_animation(_state_animation())



const SOUND_BLOW: = 100


func hand_item(right: bool) -> int:
	return _right_hand_item if right else _left_hand_item







var _snd_move: KoSound.SoundObject
var _snd_attack0: KoSound.SoundObject
var _snd_struck0: KoSound.SoundObject
var _snd_breathe0: KoSound.SoundObject
var _snd_blow: KoSound.SoundObject

var _sound_all_set: = false

var sound_look_id: = -1

var _need_sound0: = false
var _need_sound1: = false

func _sound_looks() -> Dictionary:
	return SoundMgr.look_sounds(sound_look_id if sound_look_id >= 0 else look_id)




func set_sound_and_init() -> void :

	if _sound_all_set:
		return
	var looks: = _sound_looks()
	if looks.is_empty():
		return
	_sound_all_set = true
	if _snd_move == null:
		_snd_move = SoundMgr.create_obj(int(looks.get("move", 0)))
	if _snd_struck0 == null:
		_snd_struck0 = SoundMgr.create_obj(int(looks.get("struck", 0)))
	if _snd_breathe0 == null:
		_snd_breathe0 = SoundMgr.create_obj(int(looks.get("breathe", 0)))
	if _snd_blow == null:
		_snd_blow = SoundMgr.create_obj(SOUND_BLOW)
	var weapon: = int(_plug_items.get(PLUG_POS_RIGHTHAND, 0))
	if weapon <= 0:
		weapon = int(_plug_items.get(PLUG_POS_LEFTHAND, 0))
	set_sound_plug(weapon)




func set_sound_plug(item_id: int) -> void :
	SoundMgr.release_obj(_snd_attack0)
	_snd_attack0 = null
	var entry = GameData.item(item_id) if item_id > 0 else null
	if entry != null:
		_snd_attack0 = SoundMgr.create_obj(int(entry.get("sound0", 0)))
	else:
		_snd_attack0 = SoundMgr.create_obj(int(_sound_looks().get("attack", 0)))


func release_sound() -> void :
	if not _sound_all_set:
		return
	_sound_all_set = false
	_release_sound_objects()

func _release_sound_objects() -> void :
	for object in [_snd_move, _snd_attack0, _snd_struck0, _snd_breathe0, _snd_blow]:
		SoundMgr.release_obj(object)
	_snd_move = null
	_snd_attack0 = null
	_snd_struck0 = null
	_snd_breathe0 = null
	_snd_blow = null



func play_blow_sound() -> void :
	if _snd_blow != null and not is_unseen():
		_snd_blow.play(KoWorld.to_world(global_position))


func play_struck_sound() -> void :
	if _snd_struck0 != null and not is_unseen():
		_snd_struck0.play(KoWorld.to_world(global_position))



func _is_basic_state() -> bool:
	if _dying or _sitting or is_attacking() or action_state != ActionState.BASIC:
		return false
	for animation in [_current_animation, _upper_animation]:
		if _is_struck_or_guard_animation(animation):
			return false
	return true

func _is_struck_or_guard_animation(animation_id: int) -> bool:
	if animation_id < 0:
		return false
	if _is_player:
		return (animation_id >= ANI_STRUCK0 and animation_id < ANI_STRUCK0 + 3)\
		or animation_id == ANI_GUARD
	return (animation_id >= ANI_NPC_STRUCK0 and animation_id < ANI_NPC_STRUCK0 + 3)\
	or animation_id == ANI_NPC_GUARD







func _tick_sound() -> void :
	if not (_need_sound0 or _need_sound1):
		return



	if is_unseen():
		return
	var position: = KoWorld.to_world(global_position)

	if is_attacking():
		if _snd_attack0 != null:
			_snd_attack0.play(position)

	if not move_state:
		if _dying and not _dead and _need_sound0:
			var looks: = SoundMgr.look_sounds(look_id)
			SoundMgr.play_once_and_release(int(looks.get("dead" if randi() % 2 == 1
				else "dead1", 0)), position)
		elif _is_basic_state() and _need_sound0:
			if _snd_breathe0 != null:
				_snd_breathe0.play(position)
		return

	if _snd_move != null:
		if _need_sound0:
			_snd_move.play(position)
		if _need_sound1:
			_snd_move.play(position)


func hand_class(right: bool) -> int:
	return _right_hand_class if right else _left_hand_class





const ROTATE_RADIANS_PER_SEC: = 1.5 * PI
var _yaw_to_reach: = 0.0


func rotate_to(yaw: float, immediately: bool = false) -> void :
	_yaw_to_reach = wrapf(yaw, - PI, PI)
	if immediately:
		rotation.y = _yaw_to_reach



func yaw_target() -> float:
	return _yaw_to_reach


func tick_yaw(delta: float) -> void :
	if _dying:
		return
	var gap: = wrapf(_yaw_to_reach - rotation.y, - PI, PI)
	if gap == 0.0:
		return
	var step: = ROTATE_RADIANS_PER_SEC * delta
	if absf(gap) <= step:
		rotation.y = _yaw_to_reach
	else:
		rotation.y = wrapf(rotation.y + signf(gap) * step, - PI, PI)






func apply_movement_state(moving: bool, running: bool = true,
		backward: bool = false) -> void :
	if _dying:
		return
	if moving == move_state and ( not moving
			or (running == _move_running and backward == _move_backward)):
		return
	if moving:
		_sitting = false
	move_state = moving
	_move_running = running
	_move_backward = backward


	if not _silent_archery_cast:
		action_state = ActionState.BASIC
		_state_next = ActionState.BASIC
	clear_animation_queue()


	play_animation(_state_animation(), -1.0, 0.0, false)
	if _silent_archery_cast:
		action_state = ActionState.SPELLMAGIC
		_state_next = ActionState.BASIC
		_skill_clip = KoSkillRules.SKILL_CLIP_READING



func _state_animation() -> int:


	if _sitting:
		return ANI_SITDOWN_BREATH
	if not move_state:
		return idle_animation()
	if _move_backward:
		return ANI_WALK_BACKWARD
	return ANI_RUN if _move_running else ANI_WALK




var combat_stance: = false








func set_combat_stance(active: bool) -> void :
	combat_stance = active

func idle_animation() -> int:


	if npc_race:
		return ANI_BREATH if randi() % 10 != 0\
		else ANI_NPC_TALK0 + randi() % NPC_TALK_COUNT
	if combat_stance and _breath_base < animation_names.size()\
	and animation_names[_breath_base] != "":
		return _breath_base
	return ANI_BREATH








func play_attack(looping: bool = false) -> void :


	if _dying or _sitting or action_state == ActionState.SPELLMAGIC:
		return

	action_state = ActionState.ATTACK
	_state_next = ActionState.ATTACK if looping else ActionState.BASIC
	clear_animation_queue()



	if not _is_player:
		_play_attack_animation(ANI_NPC_ATTACK0 + randi() % 2)
		return

	if move_state and upper_animation_player != null:
		play_upper_animation(ANI_ATTACK_WEAPON_MOVE if _right_hand_item > 0
			else ANI_ATTACK_NAKED_MOVE)
		return

	_play_attack_animation(GameData.attack_animation(_right_hand_class, _breath_base))




func _play_attack_animation(animation_id: int) -> void :
	play_animation(animation_id, 0.0 if animation_id == _current_animation else -1.0)





func play_basic() -> void :
	if _dying:
		return
	action_state = ActionState.BASIC
	_state_next = ActionState.BASIC
	clear_animation_queue()
	if _sitting:
		return
	play_animation(_state_animation())






func sit_down(immediate: bool = false) -> void :
	if _dying:
		return
	_sitting = true
	action_state = ActionState.BASIC
	_state_next = ActionState.BASIC
	clear_animation_queue()


	if not _is_player:
		play_animation(ANI_BREATH)
		return
	if immediate:
		play_animation(ANI_SITDOWN_BREATH, 0.0)
		return

	play_animation(ANI_SITDOWN)
	queue_animation(ANI_SITDOWN_BREATH)






func stand_up(immediate: bool = false) -> void :
	if _dying:
		return
	_sitting = false
	action_state = ActionState.BASIC
	_state_next = ActionState.BASIC
	clear_animation_queue()
	if not _is_player:
		play_animation(ANI_BREATH)
		return
	play_animation(ANI_STANDUP, 0.0 if immediate else -1.0)




var target_id: = -1


var guard_success: = false



var time_after_death: = 0.0




enum DyingState{KEEP_POSITION, DISJOINT, KNOCK_DOWN}
var _dying_state: = DyingState.KEEP_POSITION

var _dying_direction: = Vector3.ZERO


var _time_dying: = 0.0


var _dead: = false




func play_struck() -> void :





	if _dying or not _accepts_struck_or_guard():
		return

	if not _is_player:
		play_animation(ANI_NPC_STRUCK0 + randi() % 3)
		return

	var animation: = ANI_STRUCK0 + randi() % 3
	if upper_animation_player != null:
		play_upper_animation(animation)
		return

	play_animation(animation)




func play_guard() -> void :
	if _dying or not _accepts_struck_or_guard():
		return
	if not _is_player:
		play_animation(ANI_NPC_GUARD, -1.0, GUARD_FREEZE_TIME)
		return
	if upper_animation_player != null:
		play_upper_animation(ANI_GUARD, GUARD_FREEZE_TIME)
		return
	play_animation(ANI_GUARD, -1.0, GUARD_FREEZE_TIME)

const GUARD_FREEZE_TIME: = 1.5



func _accepts_struck_or_guard() -> bool:
	return not is_attacking() and action_state != ActionState.SPELLMAGIC and not is_sitting()










func play_dying(state: DyingState = DyingState.KEEP_POSITION, 
		direction: Vector3 = Vector3.ZERO) -> void :
	if _dead:
		return
	move_state = false
	_sitting = false
	action_state = ActionState.BASIC
	_state_next = ActionState.BASIC
	_dying_state = state
	_dying_direction = direction
	clear_animation_queue()



	var monster_body: = npc_race or not _is_player
	var animation: = ANI_NPC_DEAD0 if monster_body else ANI_DEAD_NEATLY
	if state == DyingState.DISJOINT:
		animation = ANI_NPC_DEAD1 if monster_body else ANI_DEAD_ROLL
	elif state == DyingState.KNOCK_DOWN:
		animation = ANI_NPC_DEAD1 if monster_body else ANI_DEAD_KNOCKDOWN
	play_animation(animation, 0.0)
	_dying = true



func judge_animation_dying() -> int:
	return ANI_NPC_DEAD0 if npc_race or not _is_player else ANI_DEAD_NEATLY + randi() % 3





func play_dying_action() -> void :
	if _dying:
		return
	move_state = false
	_sitting = false
	action_state = ActionState.BASIC
	_state_next = ActionState.BASIC
	_dying_state = DyingState.KEEP_POSITION
	clear_animation_queue()
	play_animation(judge_animation_dying(), 0.0)
	_dying = true






func force_dead() -> void :
	var animation: = judge_animation_dying()
	if animation != _current_animation:
		move_state = false
		_sitting = false
		action_state = ActionState.BASIC
		_state_next = ActionState.BASIC
		clear_animation_queue()
		if play_animation(animation, 0.0):
			_fix_to_last_frame()
		_regenerate_at_animation_end()
	elif _current_animation >= 0 and _current_animation < _animation_entries.size():


		regenerate_collision_mesh(_lower_frame(_animation_entries[_current_animation]))
	_dying = true
	_dead = true




func is_dying() -> bool:
	return _dying




func is_dead() -> bool:
	return _dead


const TIME_ITEM_BOX_REMAIN: = 30.0




static func item_box_shown(has_bundle: bool, dead: bool, time_after_death: float) -> bool:
	return has_bundle and dead and time_after_death < TIME_ITEM_BOX_REMAIN




var npc_race: = false





var _animation_ended: = false





func force_basic() -> void :
	if animation_player == null or _dying:
		return
	_silent_archery_cast = false
	action_state = ActionState.BASIC
	_state_next = ActionState.BASIC
	clear_animation_queue()
	var previous: = _current_animation
	_current_animation = -1
	var next: = _state_animation()
	if not play_animation(next, 0.0):
		_current_animation = previous
		return
	if _has_loop_delay(next):

		animation_player.seek(animation_player.current_animation_length, true)
		return
	_on_animation_cycle_end()




func revive() -> void :
	_dying = false
	_dead = false
	_sitting = false
	_silent_archery_cast = false
	action_state = ActionState.BASIC
	_state_next = ActionState.BASIC
	_time_dying = 0.0
	time_after_death = 0.0
	guard_success = false
	set_alpha_factor(1.0)
	corpse_hidden = false
	play_animation(_state_animation())



var corpse_hidden: = false:
	set(value):
		corpse_hidden = value
		if value:
			visible = false

func _exit_tree() -> void :

	_release_sound_objects()
	_sound_all_set = false





func _process(delta: float) -> void :
	if not KoPerfMonitor.on:
		_tick_frame(delta)
		return
	var begin: = Time.get_ticks_usec()
	_tick_frame(delta)
	KoPerfMonitor.char_process_usec += Time.get_ticks_usec() - begin
	KoPerfMonitor.char_process_calls += 1

func _tick_frame(delta: float) -> void :
	flush_merged()
	_tick_duration_color(delta)
	_tick_scale(delta)
	_tick_flicker(delta)

	if time_after_death > 0.0:
		time_after_death += delta
	_tick_dying(delta)

	if animation_player == null:
		return
	if _animation_paused:

		if not _pose_written:
			_write_first_pose()
		return




	var ani_speed_delta: = 1.0
	if move_state:
		ani_speed_delta = move_speed_delta
	elif action_state == ActionState.ATTACK:
		ani_speed_delta = attack_speed_delta
	elif _skill_clip == KoSkillRules.SKILL_CLIP_READING:


		ani_speed_delta = _draw_speed

	animation_player.speed_scale = ani_speed_delta
	if upper_animation_player != null:
		upper_animation_player.speed_scale = ani_speed_delta



	if _skill_clip == KoSkillRules.SKILL_CLIP_REST:
		_cast_rest_time += delta * ani_speed_delta



	if _anim_interval > 0.0:
		_apply_animation_callback_mode()
		_anim_wait += delta
		if _anim_wait >= _anim_interval:
			animation_player.advance(_anim_wait)
			if _blend_hold == null:
				_once_clock += _anim_wait * ani_speed_delta
			if upper_animation_player != null:
				upper_animation_player.advance(_anim_wait)
			_anim_wait = 0.0

	_blend_hold = _tick_blend_hold(animation_player, _blend_hold, delta, ani_speed_delta)
	_upper_blend_hold = _tick_blend_hold(upper_animation_player, _upper_blend_hold, 
		delta, ani_speed_delta)

	_tick_upper_animation()

	if animation_player.is_playing():
		_need_sound0 = false
		_need_sound1 = false
		_check_frame_events()

		if _anim_interval <= 0.0 and _blend_hold == null:
			_once_clock += delta * ani_speed_delta
		_tick_sound()
		_tick_rejudge()
		return



	if _dying:
		_complete_dying()
		return


	if _freeze_remaining > 0.0:
		_freeze_remaining -= KoWorld.frame_seconds(delta) * ani_speed_delta
		return


	if _skill_clip == KoSkillRules.SKILL_CLIP_REST:
		_finish_cast_rest()
		return



	if _has_loop_delay(_current_animation) and not _once_and_freeze and not _select_stage:
		var ended: = _current_animation
		if _upper_animation < 0:
			_on_animation_cycle_end()
		if _current_animation == ended and not animation_player.is_playing():
			_start_loop_delay()
		return

	if _current_animation < 0\
	or (_is_looping(_current_animation) and not _once_and_freeze):
		return



	if _select_stage:
		_animation_ended = true
		return
	_once_and_freeze = false




	if _upper_animation >= 0:
		return



	if not _animation_queue.is_empty():
		play_animation(_animation_queue.pop_front())
		return

	_action_next()



func _tick_upper_animation() -> void :
	if _upper_animation < 0:
		return

	if not upper_animation_player.is_playing():
		stop_upper_animation()

		if not _dying and _animation_queue.is_empty():
			_action_next()






func _tick_dying(delta: float) -> void :
	if not _dying or _dead:
		return

	if _dying_state != DyingState.KEEP_POSITION:
		var push: = 0.0
		if _time_dying <= 0.2:
			push = 5.0
		elif _time_dying < 0.4:
			push = 5.0 * (0.4 - _time_dying)
		if push > 0.0:
			var step: = push * (0.3 + 0.7 / maxf(radius(), 0.001))
			position -= _dying_direction * (step * delta)

	_time_dying += delta





	if dying_completes(_time_dying, _animation_seconds(), not _animation_paused, false):
		_complete_dying()



static func dying_completes(time_dying: float, animation_seconds: float, 
		animation_advancing: bool, animation_ended: bool) -> bool:
	return animation_ended or ( not animation_advancing and time_dying >= animation_seconds)



func _animation_seconds() -> float:
	if animation_player == null or animation_player.current_animation == "":
		return 0.0
	return animation_player.current_animation_length



func _complete_dying() -> void :
	if _dead:
		return
	_fix_to_last_frame()
	_regenerate_at_animation_end()
	_dead = true






func _fix_to_last_frame() -> void :
	if animation_player == null or animation_player.current_animation == "":
		return
	var was_active: = animation_player.active
	animation_player.active = true
	animation_player.seek(animation_player.current_animation_length, true)
	animation_player.stop(true)
	animation_player.active = was_active






func _check_frame_events() -> void :
	var now: = animation_player.current_animation_position
	var upper_playing: = _upper_animation >= 0 and upper_animation_player != null\
	and upper_animation_player.is_playing()
	var upper_now: = upper_animation_player.current_animation_position\
	if upper_playing else 0.0






	var sound_animation: = _upper_animation if upper_playing else _current_animation
	var sound_previous: = _upper_previous_time if upper_playing else _previous_time
	var sound_now: = upper_now if upper_playing else now
	if sound_animation >= 0 and sound_animation < _sound_times.size():
		var moments: = _sound_times[sound_animation]
		_need_sound0 = moments[0] > 0.0 and sound_previous < moments[0]\
		and sound_now >= moments[0]
		_need_sound1 = moments[1] > 0.0 and sound_previous < moments[1]\
		and sound_now >= moments[1]

	if upper_playing:
		if _crosses_strike(_upper_animation, _upper_previous_time, upper_now):
			_emit_strike_frame()
		_upper_previous_time = upper_now
	elif _crosses_strike(_current_animation, _previous_time, now):
		_emit_strike_frame()
	elif _once_and_freeze and once_clip_ended(_previous_time, now, _once_clock, 
			animation_player.current_animation_length):



		_hold_last_frame()
		return
	elif _crossed_cycle_end(_previous_time, now):




		var ended_animation: = _current_animation
		_on_animation_cycle_end()



		if _current_animation != ended_animation:
			return

	_previous_time = now



func _emit_strike_frame() -> void :
	if KoSkillRules.strike_frame_counts(_skill_clip, _spell_fit):
		strike_frame.emit()


func _hold_last_frame() -> void :
	var end: = maxf(animation_player.current_animation_length - 0.0001, 0.0)
	animation_player.seek(end, true)
	animation_player.pause()
	_previous_time = end



func _crossed_cycle_end(previous: float, now: float) -> bool:
	return now < previous






func _on_animation_cycle_end() -> void :
	if not _animation_queue.is_empty():
		play_animation(_animation_queue.pop_front())
		return


	_animation_ended = not _has_loop_delay(_current_animation)
	_action_next()







func _tick_rejudge() -> void :
	if not _animation_ended or _dying or _upper_animation >= 0\
	or not _animation_queue.is_empty():
		return
	_action_next()







func _action_next() -> void :
	if _state_next == ActionState.ATTACK:
		action_state = ActionState.ATTACK
		if attack_continue.is_valid() and attack_continue.call():
			play_attack(true)
			return
		if _upper_animation < 0 and _current_animation >= 0\
		and not animation_player.is_playing():
			play_animation(_current_animation, 0.0)
		_animation_ended = true
		return
	action_state = ActionState.BASIC
	_rejudge_state_animation()




func _rejudge_state_animation() -> void :
	var next: = _state_animation()
	play_animation(next, 0.0 if next == _current_animation else -1.0)

func _crosses_strike(animation_id: int, previous: float, now: float) -> bool:
	if animation_id < 0 or animation_id >= _strike_times.size():
		return false
	var moments: = _strike_times[animation_id]
	for moment in [moments.x, moments.y]:
		if moment > 0.0 and previous < moment and now >= moment:
			return true
	return false




func is_attacking() -> bool:
	return action_state == ActionState.ATTACK
