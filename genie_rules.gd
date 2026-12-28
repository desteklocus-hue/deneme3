class_name KoGenieRules
extends RefCounted




















const MIN_LEVEL: = 10
const _d31ae49184: = 5

const _6bbecb3a97: = 60


const _25a80998e6: = 20


const _edbed8a05f: = 910110000
const _14b0b47d2a: = 500090
const _20177a5285: = 910111000


const _92777467f4: = 0
const _55093fd449: = 1
const _08477df58a: = 2
const _9d269d1649: = 3
const _e296ead4fc: = 4
const _1fdb407b24: = 5

const _a77eac3bf9: = 7

const _9ef503784f: = 8


const _9eb44e07f2: = 9


const _acae0a2807: = 0
const _4a2b933a34: = 1
const _ed7dbf0a60: = 2
const _70d32def38: = 3
const _0ee19d1e1b: = 4


const _ffa5188494: = 6

const _a171c5fa3f: = 7

const _f9af59db35: = 8

const _8911c2e809: = 9


const _c38c026d2a: = 2654435769
const _4a382994bb: = 2135587861
const _6d3e910d45: = 73244475
const _1bc082325f: = 65535


static func _a832c6439c(value: int) -> int:
	var mixed: = value & 4294967295
	for _round in 2:
		mixed ^= mixed >> 16
		mixed = (mixed * _6d3e910d45) & 4294967295
	return mixed ^ (mixed >> 16)


static func _f1f639f9e0(salt: int, _e8e26c95da: int, work: int) -> PackedInt64Array:
	return PackedInt64Array([salt & 4294967295, (_e8e26c95da ^ _a832c6439c(salt ^ _c38c026d2a)) & 4294967295, 
		(work ^ _a832c6439c(salt ^ _4a382994bb)) & 4294967295])


static func _e2a72ca7ca(work: int, act: int) -> int:
	return (work & 65535) | (1 << act) | (mini((work >> 16) + 1, _1bc082325f) << 16)





static func _ad41137c28(in_bag: int, stackable: bool) -> int:
	if in_bag <= 0:
		return 0
	return in_bag if stackable else _89ca8d82c4 + 1

static func _de2a35ffa6(character_class: int) -> bool:
	return character_class % 100 >= _d31ae49184






static func _d90b3820b4(zone: int) -> bool:
	if zone >= 101 and zone <= 111:
		return false
	return not KoPkMapRules.is_pk_map(zone) and zone != 48 and not KoForgottenTempleShared.is_temple_zone(zone) and zone != 30


static func _3de5870037(running: bool, level: int, character_class: int, dead: bool, busy: bool, 
		zone_allowed: bool) -> int:
	if running:
		return _a77eac3bf9
	if level < MIN_LEVEL:
		return _55093fd449
	if not _de2a35ffa6(character_class):
		return _08477df58a
	if dead:
		return _9d269d1649
	if busy:
		return _e296ead4fc
	if not zone_allowed:
		return _1fdb407b24
	return _92777467f4


static func _9bf813f8f8(level: int, character_class: int) -> bool:
	return level >= MIN_LEVEL and _de2a35ffa6(character_class)


static func _d742156d72(seconds_left: int) -> int:
	if seconds_left <= 0:
		return 0
	return (seconds_left + _6bbecb3a97 - 1) / _6bbecb3a97




static func _b5b0eee9d1(running: bool, ticked: bool, durability: int, max_durability: int, 
		has_hammer: bool) -> bool:
	return running and ticked and has_hammer and max_durability > 0 and durability < max_durability\
	and durability * 100 <= max_durability * _25a80998e6







const _824a926f7d: = 6
const _597aded7a2: = 4
const _663ef0f48e: = 12

const _29a0256487: = 12
const _0b991d91b3: = 32
const _f684222d55: = 2
const _45eb84bf8d: = 108 + _29a0256487 * _0b991d91b3

const _becdda78a3: = 1
const _cb9e346dc9: = 2
const _73f1740a2c: = 4
const _c0b6484b98: = 8
const _260a3d640a: = 16

const _cfbe8ff871: = 32


const _fcdfe637ab: = 64
const _c0c80513ef: = 127

const _d4bce8e422: = 1
const _5f53de94a4: = 2
const _12498d7267: = 4
const _e9a33890fa: = 8
const _9d628758dc: = 16
const _b3d2ffb91a: = 32
const _ba81278625: = 64

const _122c97131a: = 127

const PERCENT_MAX: = 100
const _fedc26007b: = 10
const _2594d63c98: = 100
const _89ca8d82c4: = 99
const _bc5f0e7958: = (1 << _663ef0f48e) - 1

const _32f67fc790: = 60
const _a4c876ca43: = 30
const _9a126ece57: = 80
const _7a823fcb21: = 50
const _727a56279a: = 10
const _160d5df9f6: = 10




const _a824dcd806: = 0
const _579d65c842: = 1
const _d27405b20a: = 2

const _79cbfd63f7: = 2
const _773417ffb5: = (1 << _79cbfd63f7) - 1

const _58936316a6: = _663ef0f48e


static func _50cbee5915(value: int) -> int:
	return value if value == _579d65c842 or value == _d27405b20a else _a824dcd806


static func walks(movement: int) -> bool:
	return movement != _579d65c842





static func _c986e48920(attack_on: bool, movement: int) -> bool:
	return walks(movement) and (attack_on or movement == _d27405b20a)



static func _8a508f5557(running: bool, movement: int) -> bool:
	return running and movement == _579d65c842



static func _cf37bf9a11(current: int, which: int, on: bool) -> int:
	if on:
		return which
	return _a824dcd806 if current == which else current

static func _93ec136152(count: int, value: Variant) -> Array:
	var list: = []
	list.resize(count)
	list.fill(value)
	return list



static func _6e8ff0de3c() -> Dictionary:
	return {
		"switches": 0, "others": 0, 
		"recover_percent": _32f67fc790, 
		"hp_potion_percent": _a4c876ca43, "mp_potion_percent": _9a126ece57, 
		"attack_range": _7a823fcb21, "activity_range": _727a56279a, 
		"hp_potion_min": _160d5df9f6, "mp_potion_min": _160d5df9f6, 
		"support_party": 0, "movement": _a824dcd806, 
		"attack": _93ec136152(_824a926f7d, 0), "recover": _93ec136152(_597aded7a2, 0), 
		"support": _93ec136152(_663ef0f48e, 0), 
		"hp_potion": 0, "mp_potion": 0, 
		"targets": _93ec136152(_29a0256487, ""), 
	}








static func _4b943dddf1(name: String) -> String:
	var kept: = ""
	for index in range(name.length()):
		var code: = name.unicode_at(index)
		if code == 0:
			break
		if code < 32 or code > 126 or (code == 32 and kept.is_empty()):
			continue
		if kept.length() < _0b991d91b3 - 1:
			kept += char(code)
	while kept.ends_with(" "):
		kept = kept.left(kept.length() - 1)
	return kept


static func _7b84a947a5(first: String, second: String) -> bool:
	return first.to_lower() == second.to_lower()


static func target_index(settings: Dictionary, name: String) -> int:
	var clean: = _4b943dddf1(name)
	if clean.is_empty():
		return -1
	var targets: Array = settings["targets"]
	for index in range(_29a0256487):
		if not String(targets[index]).is_empty() and _7b84a947a5(String(targets[index]), clean):
			return index
	return -1

static func _a66c633196(settings: Dictionary) -> int:
	var count: = 0
	for name: String in settings["targets"]:
		if not name.is_empty():
			count += 1
	return count


static func _603f62c9b9(settings: Dictionary) -> void :
	var kept: = []
	var targets: Array = settings["targets"]
	for index in range(mini(targets.size(), _29a0256487)):
		var clean: = _4b943dddf1(String(targets[index]))
		if clean.is_empty():
			continue
		var twice: = false
		for other: String in kept:
			if _7b84a947a5(other, clean):
				twice = true
				break
		if not twice:
			kept.append(clean)
	while kept.size() < _29a0256487:
		kept.append("")
	settings["targets"] = kept


const _46d1835b56: = 0
const _a5842e417e: = 1
const _1ae2945fd4: = 2
const _7a77ca0433: = 3


static func _ddb0f3b70e(settings: Dictionary, name: String) -> int:
	var clean: = _4b943dddf1(name)
	if clean.is_empty():
		return _46d1835b56

	_603f62c9b9(settings)
	var index: = target_index(settings, clean)
	if index >= 0:
		settings["targets"][index] = ""
		_603f62c9b9(settings)
		return _1ae2945fd4

	var count: = _a66c633196(settings)
	if count >= _29a0256487:
		return _7a77ca0433
	settings["targets"][count] = clean
	return _a5842e417e





static func _2565a7ec42(settings: Dictionary, in_sight: Array, boss_names: Array) -> Array[String]:
	var rows: Array[String] = []
	for name: String in settings["targets"]:
		if not name.is_empty() and ( not _5e596e984f(boss_names, name) or _5e596e984f(in_sight, name)):
			rows.append(name)
	for name in in_sight:
		if rows.size() >= _29a0256487:
			break
		if target_index(settings, str(name)) < 0:
			rows.append(str(name))
	return rows


static func _5e596e984f(names: Array, name: String) -> bool:
	for other in names:
		var clean: = _4b943dddf1(str(other))
		if not clean.is_empty() and _7b84a947a5(clean, name):
			return true
	return false


static func sanitize(settings: Dictionary) -> void :
	settings["switches"] = int(settings["switches"]) & _c0c80513ef
	settings["others"] = int(settings["others"]) & _122c97131a
	settings["recover_percent"] = clampi(int(settings["recover_percent"]), 0, PERCENT_MAX)
	settings["hp_potion_percent"] = clampi(int(settings["hp_potion_percent"]), 0, PERCENT_MAX)
	settings["mp_potion_percent"] = clampi(int(settings["mp_potion_percent"]), 0, PERCENT_MAX)
	settings["attack_range"] = clampi(int(settings["attack_range"]), _fedc26007b, _2594d63c98)
	settings["activity_range"] = clampi(int(settings["activity_range"]), _fedc26007b, _2594d63c98)
	settings["hp_potion_min"] = clampi(int(settings["hp_potion_min"]), 0, _89ca8d82c4)
	settings["mp_potion_min"] = clampi(int(settings["mp_potion_min"]), 0, _89ca8d82c4)
	settings["support_party"] = int(settings["support_party"]) & _bc5f0e7958
	settings["movement"] = _50cbee5915(int(settings["movement"]))
	_603f62c9b9(settings)




static func encode(settings: Dictionary) -> PackedByteArray:
	var out: = PackedByteArray()
	out.resize(_45eb84bf8d)
	out[0] = _f684222d55
	out[1] = int(settings["switches"]) & 255
	out[2] = int(settings["others"]) & 255
	out[3] = int(settings["recover_percent"]) & 255
	out[4] = int(settings["hp_potion_percent"]) & 255
	out[5] = int(settings["mp_potion_percent"]) & 255
	out[6] = int(settings["attack_range"]) & 255
	out[7] = int(settings["activity_range"]) & 255
	out[8] = int(settings["hp_potion_min"]) & 255
	out[9] = int(settings["mp_potion_min"]) & 255
	out.encode_u16(10, (int(settings["support_party"]) & _bc5f0e7958)
		| (int(settings["movement"]) << _58936316a6))

	var at: = 12
	for group: String in ["attack", "recover", "support"]:
		for id: int in settings[group]:
			out.encode_u32(at, id)
			at += 4
	out.encode_u32(at, int(settings["hp_potion"]))
	out.encode_u32(at + 4, int(settings["mp_potion"]))
	at += 8

	for name: String in settings["targets"]:
		var letters: = _4b943dddf1(name).to_ascii_buffer()
		for index in range(letters.size()):
			out[at + index] = letters[index]
		at += _0b991d91b3
	return out



static func decode(block: PackedByteArray) -> Array:
	var settings: = _6e8ff0de3c()
	if block.size() != _45eb84bf8d or block[0] != _f684222d55:
		return [false, settings]

	settings["switches"] = block[1]
	settings["others"] = block[2]
	settings["recover_percent"] = block[3]
	settings["hp_potion_percent"] = block[4]
	settings["mp_potion_percent"] = block[5]
	settings["attack_range"] = block[6]
	settings["activity_range"] = block[7]
	settings["hp_potion_min"] = block[8]
	settings["mp_potion_min"] = block[9]
	var word: = block.decode_u16(10)
	settings["support_party"] = word & _bc5f0e7958
	settings["movement"] = (word >> _58936316a6) & _773417ffb5

	var at: = 12
	for group: String in ["attack", "recover", "support"]:
		var ids: Array = settings[group]
		for index in range(ids.size()):
			ids[index] = block.decode_u32(at)
			at += 4
	settings["hp_potion"] = block.decode_u32(at)
	settings["mp_potion"] = block.decode_u32(at + 4)
	at += 8

	var targets: Array = settings["targets"]
	for slot in range(_29a0256487):
		var name: = ""
		for index in range(_0b991d91b3):
			var code: = block[at + index]
			if code == 0:
				break
			name += char(code)
		targets[slot] = name
		at += _0b991d91b3

	sanitize(settings)
	return [true, settings]


const _e82964e683: = 0
const _e5c6de0675: = 1
const _6f6b08b7c7: = 2
const _29a123906b: = 3
const _65a31bf1fe: = 4

const _eeb04772b1: = 1
const _21881e9c17: = 2
const _9458ec011e: = 3
const _575c98b247: = 4
const _b8f289675a: = 6
const _78c104dcf3: = 7






const BUFF_MAX_HP: = 1
const BUFF_AC: = 2
const BUFF_ATTACK: = 4
const BUFF_SPEED: = 6
const BUFF_ABILITY: = 7
const _1284a1dacc: = 11
const BUFF_WEAPON_DAMAGE: = 13
const BUFF_WEAPON_AC: = 14

static func _e41eda9c07(buff_type: int) -> bool:
	return buff_type == BUFF_MAX_HP or buff_type == BUFF_AC or buff_type == BUFF_ATTACK\
	or buff_type == BUFF_SPEED or buff_type == BUFF_ABILITY or buff_type == _1284a1dacc\
	or buff_type == BUFF_WEAPON_DAMAGE or buff_type == BUFF_WEAPON_AC



static func _34b6a7c677(moral: int) -> bool:
	return moral != _eeb04772b1 and moral != _b8f289675a



static func _fb32cb4f87(effect_on: bool, scroll_suspended: bool) -> bool:
	return effect_on or scroll_suspended




static func _9ff0a12bc4(item_skill: bool, recovery_item: bool, direct_type: int, first_amount: int, 
		lasting_amount: int) -> bool:
	if direct_type != 1:
		return false
	return recovery_item if item_skill else (first_amount > 0 or lasting_amount > 0)



static func _ebc693a9c2(health_needed: int) -> bool:
	return health_needed > 0



static func _b44bf7f604(moral: int, is_self: bool) -> bool:
	return moral != _9458ec011e if is_self else moral != _eeb04772b1


static func _b3c0e37ff4(value: int, maximum: int) -> int:
	return PERCENT_MAX if maximum <= 0 else clampi(value * 100 / maximum, 0, PERCENT_MAX)




static func _0915971ff1(value: int, maximum: int, set_percent: int) -> bool:
	return value < maximum and _b3c0e37ff4(value, maximum) <= set_percent


static func _3375e6eec6(health: int, max_health: int, recover_percent: int) -> bool:
	return _0915971ff1(health, max_health, recover_percent)



static func _005eb0b82e(moral: int) -> bool:
	return moral == _b8f289675a








static func _a10a1e2cc7(kind: int, item_skill: bool, type1: int, type2: int, moral: int, 
		heals_health: bool, restores_mana: bool, costs_health: bool, buff_type: int) -> bool:
	var friendly: = moral == _eeb04772b1 or moral == _21881e9c17 or moral == _9458ec011e\
	or moral == _575c98b247
	match kind:
		_e82964e683:
			return not item_skill and moral == _78c104dcf3
		_e5c6de0675:
			return not item_skill and (friendly or _005eb0b82e(moral)) and type1 == 3 and heals_health\
			and not costs_health
		_6f6b08b7c7:
			if item_skill:
				return moral == _eeb04772b1 and (type1 == 4 or type2 == 4) and _e41eda9c07(buff_type)
			return (friendly or moral == _b8f289675a) and (type1 == 4 or type2 == 4)
		_29a123906b:
			return item_skill and heals_health
		_65a31bf1fe:
			return item_skill and restores_mana
	return false












const _83671205b5: = ["attack", "recover", "support", "hp_potion", "mp_potion"]




static func _efc3e81a64(need_skill: int, character_class: int) -> bool:
	return need_skill == 0 or KoSkillRules.class_owns_skill(need_skill, character_class)



static func _c41f860378(settings: Dictionary, character_class: int, need_skill_of: Callable) -> bool:
	var changed: = false
	for key: String in _83671205b5:
		var value = settings[key]
		if value is Array:
			var ids: Array = value
			for index in range(ids.size()):
				var fitted: = KoSkillRules.fitted_skill(int(ids[index]), character_class, need_skill_of)
				if fitted != int(ids[index]):
					ids[index] = fitted
					changed = true
		else:
			var fitted: = KoSkillRules.fitted_skill(int(value), character_class, need_skill_of)
			if fitted != int(value):
				settings[key] = fitted
				changed = true
	return changed


const _d2f6dd0d67: = 0.25
const _0147bb465c: = 3.0

const _ad5454c4b7: = 3.0
const _1e8d137029: = 30.0



const _4f2af9d472: = 1.0

const _aa15e9df6a: = 0.5

const _9075a9bbfc: = -1
const _2c71c52c4b: = -2
const _75190e5e7f: = 1.0

const _ae44512bcd: = 1.5

const _1e1f91271a: = 1.0

const _fca424d9fc: = _d2f6dd0d67
const _a8c5854c7a: = 2.0
const _1b826b2711: = 2.0




const _302a3a3ee4: = 0
const _3b7376ec6a: = 1
const _45f8fb5ba4: = 2



static func _6cce75b760(usable: bool, wait_seconds: float) -> int:
	if not usable:
		return _302a3a3ee4
	if wait_seconds <= 0.0:
		return _45f8fb5ba4
	return _3b7376ec6a if wait_seconds <= _ae44512bcd else _302a3a3ee4








static func _c9a2073245(state: int, answer_awaited: bool) -> int:
	return _3b7376ec6a if answer_awaited and state == _45f8fb5ba4 else state













const _d6a7139a64: = 2


const _6f810f3c9d: = 1.0



static func _e9dcc56789(distance: float, radius: int) -> bool:
	return radius <= 0 or distance <= float(radius) - _6f810f3c9d


static func _f8a28f739f(needy_in_radius: int) -> bool:
	return needy_in_radius >= _d6a7139a64


const _0074b8f1fc: = 0
const _a1d0181dc1: = 1
const _03a96a85b2: = 2

static func _66cc32070a(group_skill: bool, needy_in_radius: int) -> int:
	if not group_skill:
		return _0074b8f1fc
	return _a1d0181dc1 if _f8a28f739f(needy_in_radius) else _03a96a85b2








static func _746be89397(bodies: Array, radius: int, recover_percent: int, caster_state: int, 
		caster_id: int) -> Array:
	var needy: = 0
	var awaited: = false
	for body: Array in bodies:
		if not bool(body[3]) or not _e9dcc56789(float(body[2]), radius)\
		or not _3375e6eec6(int(body[0]), int(body[1]), recover_percent):
			continue
		needy += 1
		awaited = awaited or bool(body[4])
	var use: = _66cc32070a(true, needy)
	if needy == 0:
		return [-1, false, use, 0]
	var state: = _c9a2073245(caster_state, awaited)
	if state == _45f8fb5ba4:
		return [caster_id, false, use, needy]
	return [-1, state == _3b7376ec6a, use, needy]












static func _7d62aed986(moral: int) -> bool:
	return moral == _b8f289675a




static func _9db05c461c(caught: bool, distance: float, radius: int) -> bool:
	return caught and _e9dcc56789(distance, radius)





static func _3ed4c376ff(moral: int, target: int) -> int:
	return -1 if _7d62aed986(moral) else target


























const _7a7c4be3bb: = 300



const _b2588318ef: = 120.0

static func _14324baea2(duration_seconds: int) -> bool:
	return duration_seconds >= _7a7c4be3bb



static func _a2169cbd4a(asks_for_recast: bool, member_health: int) -> bool:
	return asks_for_recast and member_health <= 0


static func _8ea1d94d74() -> Dictionary:
	return {
		"own_held": false, 
		"own_is_party": false, 
		"own_taken_off": false, 
		"own_caught": true, 
		"awaited": false, 
		"members_wait": false, 
		"lacking": 0, 
		"risen": 0, 
		"duration": 0, 
		"extra_rests": false, 
		"own_left": 0.0, 
	}




static func _fb6aa8e870(look: Dictionary) -> bool:
	if look["awaited"] or (look["own_taken_off"] and not look["own_held"]):
		return false
	if not look["own_held"]:
		return bool(look["own_caught"])
	if int(look["risen"]) > 0 and _14324baea2(int(look["duration"])):
		return true
	if int(look["lacking"]) > 0 and _14324baea2(int(look["duration"]))\
	and float(look["own_left"]) > _b2588318ef and not look["extra_rests"]:
		return true
	return not look["own_is_party"] and int(look["lacking"]) > 0 and not look["members_wait"]



static func _1a0adb9551(seconds_since: float, duration: float) -> bool:
	return seconds_since >= 0.0 and seconds_since < duration



static func _cd6c629e83(seconds_since: float, duration: float) -> float:
	return duration - seconds_since if _1a0adb9551(seconds_since, duration) else 0.0



const _31581e9ee2: = 60.0



static func _7076092d2c(moral: int, buff_type: int) -> bool:
	return moral == _eeb04772b1 and buff_type == BUFF_SPEED




static func _7c3e04d6e2(moral: int, buff_type: int, item_skill: bool, seconds_since_pace: float) -> bool:
	return buff_type == BUFF_SPEED and (item_skill or not _7076092d2c(moral, buff_type))\
	and seconds_since_pace >= 0.0 and seconds_since_pace < _31581e9ee2




static func _a5b0955bf7(took_item: bool, took_buff_type: int, item_skill: bool, buff_type: int) -> bool:
	return buff_type != 0 and took_item == item_skill and took_buff_type == buff_type



static func _1e4c43296f(held: bool, taken_off: bool, waits: bool, pace_holds_off: bool) -> bool:
	return not held and not taken_off and not waits and not pace_holds_off




static func _7c810a2063(no_effect: bool, detail: int) -> bool:
	return no_effect or detail == KoSkillRules.FAIL_DETAIL_SAME_EFFECT




static func _9710b82798(group_support: bool, own_caught: bool) -> bool:
	return group_support and not own_caught




static func _400647c646(group_support: bool, answer: int, own_held: bool) -> bool:
	if answer == _079adabdfb:
		return not own_held
	return group_support and (answer == _8b61f78d41 or answer == _e12ed6426e)















static func _2692497dd6(skill_id: int, opener_item: int) -> bool:
	return KoTransformRules.is_opener(skill_id) and opener_item == KoTransformRules.ITEM_SCROLL




static func _79b29aba1e(skill_id: int, listed_opener: int) -> bool:
	return KoTransformRules.is_disguise_family(skill_id) and not KoTransformRules.is_opener(skill_id)\
	and listed_opener == KoTransformRules.ITEM_SCROLL and not KoTransformRules.is_withdrawn_monster(skill_id)




static func _d972706044(level: int, need_level: int, class_allowed: bool) -> int:
	return KoTransformRules.TEXT_LEVEL if level < need_level else KoTransformRules.TEXT_CLASS if not class_allowed else 0

static func _94616dd69c(level: int, need_level: int, class_allowed: bool) -> bool:
	return _d972706044(level, need_level, class_allowed) == 0




static func _071b02f110(transformed: bool, waiting: bool, scrolls: int, zone_allowed: bool, fits: bool) -> bool:
	return not transformed and not waiting and scrolls > 0 and zone_allowed and fits


const _d62ddc3473: = 0
const _251ac4a26d: = 1
const _f5f69758d7: = 2







static func _1e46f95c47(at_target: int, without_target: int, in_reach: bool) -> int:
	if at_target != _302a3a3ee4 or without_target == _302a3a3ee4:
		return _d62ddc3473
	return _f5f69758d7 if in_reach else _251ac4a26d




static func _54d2295aa9(shot: bool, shot_place: int, attackable: bool) -> int:
	if shot:
		return shot_place
	return _d62ddc3473 if attackable else _251ac4a26d


const _4b035c5ee4: = 0
const _2c7d782453: = 1
const _128c879232: = 2
const _a64e8924bd: = 3
const _e764d0fab5: = 4
const _0cad32acf2: = 5
const _4002ac15e6: = 6


const _cf5677783c: = 0
const _9498aad1aa: = 1
const _fda731fa33: = 2

const _88b56e746b: = 4
const _41b9344efa: = 5
const _989589be67: = 6
const _8c1733a9fc: = 7
const _3d698292ff: = 8
const _1e5d4bcee9: = 9
const _06abad0104: = 10


const _14b49b345f: = 11

const _7140b98bde: = 12

const _1846622dbd: = 13


const _386dfb1dbd: = 14













static func _8344883c5c() -> Dictionary:
	return {
		"settings": _6e8ff0de3c(), 
		"running": false, "dead": false, "held": false, "manual": false, "casting": false, 
		"health": 100, "max_health": 100, "mana": 100, "max_mana": 100, 
		"hp_potions": 0, "mp_potions": 0, 
		"out_of_arrows": false, "party_broken": false, "only_survivor": false, "_8c7e96d74a": false, 
		"hp_potion_ready": false, "mp_potion_ready": false, 
		"recover_target": _93ec136152(_597aded7a2, -1), "recover_pending": false, 
		"recover_use": _93ec136152(_597aded7a2, _0074b8f1fc), 
		"support_target": _93ec136152(_663ef0f48e, -1), "support_pending": false, 
		"attack_target": -1, "attack_state": _93ec136152(_824a926f7d, _302a3a3ee4), 
		"_1441a84a0d": false, 
		"attack_place": _93ec136152(_824a926f7d, _d62ddc3473), "plain_place": _d62ddc3473, 
		"at_anchor": true, "can_go_home": true, 
		"since_attack_skill": -1.0, 
	}




static func _e32d60f0e3(health: int, max_health: int) -> bool:
	return health > 0 and health * 2 >= max_health




static func _29cebf2974(filter_on: bool, listed: bool, _467271baea: bool) -> bool:
	return not filter_on or listed or _467271baea











const _5f2958747f: = 5.0


const _2c3ca5dbc5: = 20.0



static func _467271baea(seconds_since_hit: float) -> bool:
	return seconds_since_hit >= 0.0 and seconds_since_hit <= _5f2958747f




static func _3f3e3ab9d8(skills_only: bool, plain_reaches: bool, skill_reaches: bool) -> bool:
	return ( not skills_only and plain_reaches) or skill_reaches










static func _283ffa80b7(monster_family: bool, boss: bool) -> bool:
	return monster_family and not boss







static func _4eb42b47c5(monster: bool, alive: bool, hostile: bool, distance: float, 
		distance_from_anchor: float, attack_range: int, activity_range: int, reach: float, 
		given_up: bool, wanted: bool, _467271baea: bool, walks: bool, _3f3e3ab9d8: bool) -> bool:
	if not monster or not alive or not hostile:
		return false
	if not walks and not _3f3e3ab9d8:
		return false
	if _467271baea:
		return distance_from_anchor <= float(activity_range) + reach + _2c3ca5dbc5
	return wanted and not given_up\
	and distance <= float(attack_range) and distance_from_anchor <= float(activity_range) + reach






static func _8c7e96d74a(hands: Array) -> bool:
	for hand: Array in hands:
		if GameData.is_weapon_class(int(hand[0])) and int(hand[1]) <= 0:
			return true
	return false


static func _3bba7a20ab(now: Dictionary) -> int:
	var settings: Dictionary = now["settings"]
	var others: = int(settings["others"])
	if (others & _d4bce8e422) != 0 and int(settings["hp_potion"]) != 0\
	and int(now["hp_potions"]) < int(settings["hp_potion_min"]):
		return _2c7d782453
	if (others & _5f53de94a4) != 0 and int(settings["mp_potion"]) != 0\
	and int(now["mp_potions"]) < int(settings["mp_potion_min"]):
		return _128c879232
	if (others & _12498d7267) != 0 and now["out_of_arrows"]:
		return _a64e8924bd
	if (others & _e9a33890fa) != 0 and now["party_broken"]:
		return _e764d0fab5
	if (others & _9d628758dc) != 0 and now["only_survivor"]:
		return _0cad32acf2
	if (others & _b3d2ffb91a) != 0 and now["_8c7e96d74a"]:
		return _4002ac15e6
	return _4b035c5ee4



static func _1586481532(now: Dictionary, use: int) -> int:
	var settings: Dictionary = now["settings"]
	for slot in range(_597aded7a2):
		if int(settings["recover"][slot]) != 0 and int(now["recover_use"][slot]) == use\
		and int(now["recover_target"][slot]) >= 0:
			return slot
	return -1















const _b74a31494d: = 1.0



static func _e9fd2e1cf9(since_attack_skill: float) -> bool:
	return since_attack_skill < 0.0 or since_attack_skill >= _b74a31494d




















static func _1441a84a0d(shot: bool, attackable: bool, walking: bool, awaited_skill_reads: bool) -> bool:
	return shot or ( not attackable and (awaited_skill_reads or not walking))















static func _b0a598e4d5(now: Dictionary) -> Array:
	if not now["running"] or now["dead"] or now["held"] or now["manual"]:
		return [_9498aad1aa, -1, -1]

	var settings: Dictionary = now["settings"]
	var switches: = int(settings["switches"])
	var others: = int(settings["others"])
	var walking: = walks(int(settings["movement"]))

	var reason: = _3bba7a20ab(now)
	if reason != _4b035c5ee4 and now["can_go_home"]:
		return [_fda731fa33, reason, -1]

	if (switches & _73f1740a2c) != 0 and now["hp_potion_ready"]\
	and _0915971ff1(int(now["health"]), int(now["max_health"]), int(settings["hp_potion_percent"])):
		return [_88b56e746b, -1, -1]

	if (switches & _c0b6484b98) != 0 and now["mp_potion_ready"]\
	and _0915971ff1(int(now["mana"]), int(now["max_mana"]), int(settings["mp_potion_percent"])):
		return [_41b9344efa, -1, -1]

	if now["casting"]:
		return [_9498aad1aa, -1, -1]




	if (switches & _cb9e346dc9) != 0:
		var slot: = _1586481532(now, _a1d0181dc1)
		if slot < 0:
			slot = _1586481532(now, _0074b8f1fc)
		if slot >= 0:
			return [_989589be67, slot, int(now["recover_target"][slot])]
		if now["recover_pending"]:
			return [_14b49b345f, -1, -1]
		slot = _1586481532(now, _03a96a85b2)
		if slot >= 0:
			return [_989589be67, slot, int(now["recover_target"][slot])]

	if (switches & _260a3d640a) != 0:
		for slot in range(_663ef0f48e):
			if int(settings["support"][slot]) != 0 and int(now["support_target"][slot]) >= 0:
				return [_8c1733a9fc, slot, int(now["support_target"][slot])]
		if now["support_pending"]:
			return [_14b49b345f, -1, -1]

	if (switches & _becdda78a3) != 0:
		var target: = int(now["attack_target"])
		if target >= 0:

			var due: = _e9fd2e1cf9(float(now["since_attack_skill"]))
			var soon: = false
			for slot in range(_824a926f7d):
				if int(settings["attack"][slot]) == 0:
					continue
				if int(now["attack_state"][slot]) == _45f8fb5ba4 and due:
					return [_3d698292ff, slot, target]
				soon = soon or int(now["attack_state"][slot]) != _302a3a3ee4
			var skills_only: = (switches & _fcdfe637ab) != 0
			if soon and (now["_1441a84a0d"] or skills_only):
				return [_14b49b345f, -1, target]


			if not skills_only:
				var plain_place: = int(now["plain_place"])
				var blocked: = plain_place == _f5f69758d7 or ( not walking and plain_place == _251ac4a26d)
				return [_1846622dbd if blocked else _1e5d4bcee9, -1, target]



			var out_of_reach: = false
			for slot in range(_824a926f7d):
				if int(settings["attack"][slot]) == 0:
					continue
				if int(now["attack_place"][slot]) == _f5f69758d7:
					return [_1846622dbd, -1, target]
				out_of_reach = out_of_reach or int(now["attack_place"][slot]) == _251ac4a26d
			if out_of_reach:
				return [_7140b98bde if walking else _1846622dbd, -1, target]
			return [_14b49b345f, -1, target]



	if not walking:
		return [_386dfb1dbd, -1, -1]
	if not now["at_anchor"] and _c986e48920((switches & _becdda78a3) != 0, int(settings["movement"])):
		return [_06abad0104, -1, -1]

	return [_cf5677783c, -1, -1]



static func _ef8352ce76(failed_reading: bool, own_echo_awaited: bool) -> bool:
	return not (failed_reading and own_echo_awaited)




static func _89bd726ab0(failed_reading: bool, mana_left: int, mana_cost: int) -> bool:
	return failed_reading and mana_cost > 0 and mana_left < mana_cost



static func _f44e88bf5f(refusals_in_a_row: int) -> float:
	var wait: = _75190e5e7f
	for _i in range(1, refusals_in_a_row):
		if wait >= _1e8d137029:
			break
		wait *= 2.0
	return minf(wait, _1e8d137029)




const _8b61f78d41: = 0
const _e12ed6426e: = 1
const _8927eae3e1: = 2
const _079adabdfb: = 3
const _423da97c88: = 4


const _784018f88c: = 3.0









static func _e9fb67228b(answer: int, cast_seconds: float, effect_seconds: float) -> float:
	match answer:
		_8b61f78d41:
			return cast_seconds + _784018f88c
		_8927eae3e1, _423da97c88:
			return effect_seconds
		_079adabdfb:

			return _1e8d137029
	return 0.0



const _8ba29d7d8b: = _784018f88c

const _cf32fd4cae: = 60.0












static func _82ca34e7a8() -> Dictionary:
	return {"what": _9075a9bbfc, "best": 0.0, "seconds": 0.0}


static func _dd5433f8ee(act: int) -> bool:
	return act == _1e5d4bcee9 or act == _7140b98bde or act == _06abad0104


static func _f6341d7082(walk: Dictionary, act: int) -> Dictionary:
	return walk if _dd5433f8ee(act) else _82ca34e7a8()




static func _72a363eb1e(walk: Dictionary, what: int, distance: float) -> bool:
	if int(walk["what"]) != what or distance < float(walk["best"]) - _aa15e9df6a:
		walk["what"] = what
		walk["best"] = distance
		walk["seconds"] = 0.0
		return false
	walk["seconds"] = float(walk["seconds"]) + _d2f6dd0d67
	return float(walk["seconds"]) > _ad5454c4b7




static func _31151c196f(walk: Dictionary, shift_metres: float) -> Dictionary:
	if int(walk["what"]) != _2c71c52c4b:
		return walk
	return {"what": _2c71c52c4b, "best": float(walk["best"]) + shift_metres, "seconds": float(walk["seconds"])}






static func _72c699498a(walking: bool, move_target_id: int, to_anchor_point: bool) -> bool:
	return walking and (move_target_id >= 0 or not to_anchor_point)



static func _9d78f9de42(walk: Dictionary, elsewhere: bool) -> Dictionary:
	return _82ca34e7a8() if elsewhere else walk








static func _221694684b(movement: int) -> bool:
	return movement != _d27405b20a


const _365fe75968: = 2





static func _34b72fd02b(from_start: float, activity_range: int) -> bool:
	return from_start <= float(_365fe75968 * activity_range)








static func _e81499276b() -> Dictionary:
	return {"what": _9075a9bbfc, "seconds": 0.0}



static func _d958fccb54(block: Dictionary, act: int) -> Dictionary:
	return block if act == _1846622dbd else _e81499276b()




static func _61b6de756e(block: Dictionary, what: int, _467271baea: bool) -> bool:
	if int(block["what"]) != what or _467271baea:
		block["what"] = what
		block["seconds"] = 0.0
		return false
	block["seconds"] = float(block["seconds"]) + _d2f6dd0d67
	return float(block["seconds"]) > _4f2af9d472








const _30e457327e: = 0
const _150cedbe7c: = 1
const _2e93e5ebce: = 2




static func _71b33efd71(movement: int, in_party: bool, is_leader: bool, leader_in_sight: bool) -> int:
	if movement == _579d65c842:
		return _150cedbe7c
	if movement == _d27405b20a and in_party and not is_leader and leader_in_sight:
		return _2e93e5ebce
	return _30e457327e












const _bcfd47d12d: = 10.0



static func _a62e8f5ffa(jump_metres: float) -> bool:
	return jump_metres >= _bcfd47d12d



static func _96378ce380(phase: float) -> float:
	var p: = phase - float(int(phase))
	return 1.0 - 4.0 * p if p < 0.5 else -3.0 + 4.0 * p









const _6c3ca5a038: = 0
const _eeff03cce9: = 1
const _3660c5acf4: = 2
const _e753363ebb: = 3
const _88014786d5: = 4
const _b20626396a: = 5
const _0671b12c8d: = 6
const _669dccbd96: = 7
const _686e2fb820: = 8
const _4d5c6e0603: = 9
const _3270c23f82: = 10
const _b2389e9bde: = 11
const _bb94d96dbe: = 12
const _67d94fb952: = 13
const _0e29f987b1: = 14
const _9481f096be: = 15


const _8e62c55cfc: = {
	_eeff03cce9: "Waiting: loading", 
	_3660c5acf4: "Waiting: stunned", 
	_e753363ebb: "Waiting: trade/stall", 
	_88014786d5: "Waiting: dialog", 
	_b20626396a: "Waiting: spell aim", 
	_0671b12c8d: "Paused: manual move", 
	_669dccbd96: "Going to town", 
	_686e2fb820: "Returning to place", 
	_4d5c6e0603: "Too far from mob area", 
	_3270c23f82: "Waiting for MP", 
	_b2389e9bde: "Waiting for skill", 
	_bb94d96dbe: "Moving into range", 
	_67d94fb952: "Target blocked", 
	_0e29f987b1: "Target out of reach", 
	_9481f096be: "No target nearby", 
}


const _5c83c2a667: = 1.0


const _10e448a5fc: = 6.0



static func _40f90c2ec5(loading: bool, stunned: bool, trading: bool, aiming: bool) -> int:
	if loading:
		return _eeff03cce9
	if stunned:
		return _3660c5acf4
	if trading:
		return _e753363ebb
	if aiming:
		return _b20626396a
	return _88014786d5


static func _e4dba59bd6(seconds_since_line: float) -> bool:
	return seconds_since_line >= 0.0 and seconds_since_line <= _10e448a5fc





static func _362410eeb5(action: Array, now: Dictionary, held_kind: int, out_of_area: bool, mana_short: bool) -> int:
	var act: = int(action[0])
	if not now["running"] or now["dead"]:
		return _6c3ca5a038
	if act == _9498aad1aa:
		if now["held"]:
			return held_kind
		return _0671b12c8d if now["manual"] else _6c3ca5a038
	if act == _fda731fa33:
		return _669dccbd96
	if act == _06abad0104:
		return _686e2fb820
	if out_of_area:
		return _4d5c6e0603
	var settings: Dictionary = now["settings"]
	match act:
		_14b49b345f:
			return _3270c23f82 if int(action[2]) >= 0 and mana_short and not _a2f54603a0(now) else _b2389e9bde
		_7140b98bde:
			return _bb94d96dbe
		_1846622dbd:
			return _67d94fb952 if _20aff3ce5e(now) else _0e29f987b1
		_386dfb1dbd, _cf5677783c:
			return _9481f096be if (int(settings["switches"]) & _becdda78a3) != 0 else _6c3ca5a038
	return _6c3ca5a038


static func _a2f54603a0(now: Dictionary) -> bool:
	for slot in range(_824a926f7d):
		if int(now["settings"]["attack"][slot]) != 0 and int(now["attack_state"][slot]) != _302a3a3ee4:
			return true
	return false


static func _20aff3ce5e(now: Dictionary) -> bool:
	if (int(now["settings"]["switches"]) & _fcdfe637ab) == 0:
		return int(now["plain_place"]) == _f5f69758d7
	for slot in range(_824a926f7d):
		if int(now["settings"]["attack"][slot]) != 0 and int(now["attack_place"][slot]) == _f5f69758d7:
			return true
	return false


static func _f39151caa9(reason: int) -> String:
	return _8e62c55cfc.get(reason, "")


static func _39606f5683() -> Dictionary:
	return {"shown": _6c3ca5a038, "next": _6c3ca5a038, "since": 0.0}



static func _8dfc47a3a6(wait: Dictionary, reason: int, at: float) -> Dictionary:
	var after: = wait.duplicate()
	if reason != int(after["next"]):
		after["next"] = reason
		after["since"] = at
	if int(after["shown"]) != reason and at - float(after["since"]) >= _5c83c2a667:
		after["shown"] = reason
	return after











const _909f7e0681: = 30.0

const _51b82e83a2: = 60.0

const _862019a12d: = 20

const _d0c5a0f731: = 86400

const _24047d5453: = "diag/genie"
const _1e36e9c339: = "wait"
const _62d80636ff: = "stop"

const _f1962e71af: = {
	_6c3ca5a038: "none", _eeff03cce9: "loading", _3660c5acf4: "stunned", _e753363ebb: "trade", _88014786d5: "dialog", 
	_b20626396a: "aim", _0671b12c8d: "manual", _669dccbd96: "town", _686e2fb820: "back", _4d5c6e0603: "area", 
	_3270c23f82: "mp", _b2389e9bde: "skill", _bb94d96dbe: "approach", _67d94fb952: "blocked", _0e29f987b1: "reach", 
	_9481f096be: "notarget", 
}


static func _3da8f4717c() -> Dictionary:
	return {"reason": _6c3ca5a038, "since": 0.0, "sent": 0, "last": -1.0}


static func _4f2c4bdbaf(record: Dictionary, at: float) -> bool:
	return int(record["sent"]) < _862019a12d\
	and (float(record["last"]) < 0.0 or at - float(record["last"]) >= _51b82e83a2)


static func _591a8101ea(record: Dictionary, at: float) -> void :
	record["sent"] = int(record["sent"]) + 1
	record["last"] = at



static func _3a286f9690(record: Dictionary, shown: int, at: float) -> Array:
	var after: = record.duplicate()
	if shown == int(after["reason"]):
		return [after, []]
	var ended: = int(after["reason"])
	var seconds: = at - float(after["since"])
	after["reason"] = shown
	after["since"] = at
	if ended == _6c3ca5a038 or seconds < _909f7e0681 or not _4f2c4bdbaf(after, at):
		return [after, []]
	_591a8101ea(after, at)
	return [after, [ended, seconds]]


static func _ba95a2e71c(record: Dictionary, at: float) -> Array:
	var after: = record.duplicate()
	var reason: = int(after["reason"])
	var seconds: = at - float(after["since"]) if reason != _6c3ca5a038 else 0.0
	after["reason"] = _6c3ca5a038
	after["since"] = at
	if not _4f2c4bdbaf(after, at):
		return [after, []]
	_591a8101ea(after, at)
	return [after, [reason, seconds]]


static func _7fb36cd374(represent: int) -> String:
	if represent == GameData.REPRESENT_WARRIOR:
		return "warrior"
	if represent == GameData.REPRESENT_ROGUE:
		return "rogue"
	if represent == GameData.REPRESENT_WIZARD:
		return "mage"
	if represent == GameData.REPRESENT_PRIEST:
		return "priest"
	return "other"




static func _942dc02e3b(event: String, class_key: String, reason: int, seconds: float, stop_reason: int, zone: int, 
		version: String) -> String:
	var short: = version.left(8).to_lower()
	var hex: = short.length() == 8
	for ch in short:
		hex = hex and ((ch >= "0" and ch <= "9") or (ch >= "a" and ch <= "f"))
	return "e=%s&c=%s&w=%s&s=%d&t=%d&z=%d&v=%s" % [
		_62d80636ff if event == _62d80636ff else _1e36e9c339, 
		class_key if class_key in ["warrior", "rogue", "mage", "priest"] else "other", 
		_f1962e71af.get(reason, "none"), 
		clampi(roundi(seconds), 0, _d0c5a0f731), 
		clampi(stop_reason, 0, 255) if event == _62d80636ff else 0, 
		clampi(zone, 0, 9999), 
		short if hex else "-"]



static func _af5e2c1eb0() -> String:
	var text: = ""
	var record: = _3da8f4717c()
	var step: = _3a286f9690(record, _3270c23f82, 10.0)
	record = step[0]
	text += str(step[1]) + ","
	step = _3a286f9690(record, _6c3ca5a038, 39.0)
	record = step[0]
	text += str(step[1]) + ","
	step = _3a286f9690(record, _3270c23f82, 40.0)
	record = step[0]
	step = _3a286f9690(record, _b2389e9bde, 70.0)
	record = step[0]
	text += str(step[1]) + ","

	step = _3a286f9690(record, _6c3ca5a038, 100.0)
	record = step[0]
	text += str(step[1]) + ","
	step = _3a286f9690(record, _b20626396a, 100.0)
	record = step[0]
	step = _3a286f9690(record, _6c3ca5a038, 130.0)
	record = step[0]
	text += str(step[1]) + ","
	text += "|"
	step = _3a286f9690(record, _4d5c6e0603, 150.0)
	record = step[0]
	step = _ba95a2e71c(record, 195.0)
	record = step[0]
	text += str(step[1]) + "," + str(int(record["reason"])) + ","
	step = _ba95a2e71c(record, 300.0)
	text += str(step[1]) + ","
	text += "|"
	record = _3da8f4717c()
	var sent: = 0
	for index in range(_862019a12d + 5):
		step = _ba95a2e71c(record, 100.0 * index)
		record = step[0]
		sent += 0 if (step[1] as Array).is_empty() else 1
	text += str(sent)
	text += "|"
	text += _942dc02e3b(_1e36e9c339, _7fb36cd374(GameData.REPRESENT_WIZARD), _3270c23f82, 45.4, _ed7dbf0a60, 21, "AB12cd34ef") + ";"
	text += _942dc02e3b(_62d80636ff, "Ali Veli", 99, -5.0, _4a2b933a34, 72, "x")
	return text



static func _731b2452ff() -> String:
	var text: = ""
	var now: = _base()
	now["running"] = false
	text += "%d," % _362410eeb5(_b0a598e4d5(now), now, _6c3ca5a038, true, true)
	now = _base()
	now["held"] = true
	text += "%d," % _362410eeb5(_b0a598e4d5(now), now, _3660c5acf4, true, false)
	now = _base()
	now["manual"] = true
	text += "%d," % _362410eeb5(_b0a598e4d5(now), now, _6c3ca5a038, true, false)
	now = _base()
	now["casting"] = true
	text += "%d," % _362410eeb5(_b0a598e4d5(now), now, _6c3ca5a038, true, true)
	now = _base()
	now["dead"] = true
	text += "%d," % _362410eeb5(_b0a598e4d5(now), now, _6c3ca5a038, false, false)

	now = _base()
	now["hp_potions"] = 0
	text += "%d," % _362410eeb5(_b0a598e4d5(now), now, _6c3ca5a038, true, false)
	now = _base()
	now["at_anchor"] = false
	text += "%d," % _362410eeb5(_b0a598e4d5(now), now, _6c3ca5a038, true, false)

	now = _base()
	now["attack_target"] = 10042
	text += "%d," % _362410eeb5(_b0a598e4d5(now), now, _6c3ca5a038, true, false)
	text += "%d," % _362410eeb5(_b0a598e4d5(now), now, _6c3ca5a038, false, false)

	now = _base()
	now["settings"]["switches"] = _c0c80513ef
	now["attack_target"] = 10042
	text += "%d," % _362410eeb5(_b0a598e4d5(now), now, _6c3ca5a038, false, true)
	text += "%d," % _362410eeb5(_b0a598e4d5(now), now, _6c3ca5a038, false, false)
	now["attack_state"][1] = _3b7376ec6a
	text += "%d," % _362410eeb5(_b0a598e4d5(now), now, _6c3ca5a038, false, true)
	now["attack_state"][1] = _45f8fb5ba4
	text += "%d," % _362410eeb5(_b0a598e4d5(now), now, _6c3ca5a038, false, true)

	now = _base()
	now["recover_pending"] = true
	text += "%d," % _362410eeb5(_b0a598e4d5(now), now, _6c3ca5a038, false, true)

	now = _base()
	now["settings"]["switches"] = _c0c80513ef
	now["attack_target"] = 10042
	now["attack_place"][0] = _251ac4a26d
	text += "%d," % _362410eeb5(_b0a598e4d5(now), now, _6c3ca5a038, false, false)
	now["settings"]["movement"] = _579d65c842
	text += "%d," % _362410eeb5(_b0a598e4d5(now), now, _6c3ca5a038, false, false)
	now["attack_place"][5] = _f5f69758d7
	text += "%d," % _362410eeb5(_b0a598e4d5(now), now, _6c3ca5a038, false, false)

	now = _base()
	now["attack_target"] = 10042
	now["plain_place"] = _f5f69758d7
	text += "%d," % _362410eeb5(_b0a598e4d5(now), now, _6c3ca5a038, false, false)
	now["plain_place"] = _251ac4a26d
	now["settings"]["movement"] = _579d65c842
	text += "%d," % _362410eeb5(_b0a598e4d5(now), now, _6c3ca5a038, false, false)

	now = _base()
	now["settings"]["movement"] = _579d65c842
	text += "%d," % _362410eeb5(_b0a598e4d5(now), now, _6c3ca5a038, false, false)
	now = _base()
	text += "%d," % _362410eeb5(_b0a598e4d5(now), now, _6c3ca5a038, false, false)
	now["settings"]["switches"] = _c0c80513ef & ~ _becdda78a3 & ~ _fcdfe637ab
	text += "%d," % _362410eeb5(_b0a598e4d5(now), now, _6c3ca5a038, false, false)

	now = _base()
	now["attack_target"] = 10042
	now["attack_state"][0] = _45f8fb5ba4
	text += "%d," % _362410eeb5(_b0a598e4d5(now), now, _6c3ca5a038, false, true)
	now = _base()
	now["health"] = 10
	now["hp_potion_ready"] = true
	text += "%d," % _362410eeb5(_b0a598e4d5(now), now, _6c3ca5a038, false, false)

	text += "|"
	for four: Array in [[true, true, true, true], [false, true, true, true], [false, false, true, true], 
			[false, false, false, true], [false, false, false, false]]:
		text += "%d," % _40f90c2ec5(four[0], four[1], four[2], four[3])

	text += "|"
	for seconds: float in [-1.0, 0.0, 5.0, 6.0, 6.5]:
		text += _bit(_e4dba59bd6(seconds))


	text += "|"
	var wait: = _39606f5683()
	var at: = 0.0
	for reason: int in [_3270c23f82, _3270c23f82, _3270c23f82, _3270c23f82, _3270c23f82, _6c3ca5a038, _3270c23f82, _6c3ca5a038, _6c3ca5a038, _6c3ca5a038, 
			_6c3ca5a038, _6c3ca5a038]:
		wait = _8dfc47a3a6(wait, reason, at)
		text += "%d," % int(wait["shown"])
		at += _d2f6dd0d67
	return text



static func _fbd69cc8d1() -> Dictionary:
	var settings: = _6e8ff0de3c()
	settings["switches"] = _c0c80513ef
	settings["others"] = _122c97131a
	settings["attack"][0] = 105520
	settings["attack"][1] = 105545
	settings["attack"][5] = 105570
	settings["recover"][0] = 111545
	settings["support"][0] = 111606
	settings["support"][3] = 111654
	settings["support_party"] = 1 << 3
	settings["hp_potion"] = 490014
	settings["mp_potion"] = 490020
	settings["targets"][0] = "Worm"
	settings["targets"][1] = "Dire Wolf"
	return settings

static func _bit(value: bool) -> String:
	return "1" if value else "0"



static func _058a794566() -> String:
	var text: = ""
	text += str(_3de5870037(false, 60, 212, false, false, true))
	text += str(_3de5870037(false, 60, 212, false, false, false))
	text += str(_3de5870037(true, 60, 212, false, false, false))
	text += str(_3de5870037(false, 9, 212, false, false, false))
	text += str(_3de5870037(false, 60, 204, false, false, false))
	text += str(_3de5870037(false, 60, 212, true, false, false))
	text += str(_3de5870037(false, 60, 212, false, true, false))

	text += "|"
	for reason: int in [_70d32def38, _f9af59db35, _8911c2e809]:
		text += str(reason)
	return text

static func rules_table() -> String:
	var text: = ""
	text += str(_3de5870037(false, 10, 105, false, false, _d90b3820b4(21)))
	text += str(_3de5870037(true, 10, 105, false, false, _d90b3820b4(21)))
	text += str(_3de5870037(false, 9, 105, false, false, _d90b3820b4(21)))
	text += str(_3de5870037(false, 60, 104, false, false, _d90b3820b4(21)))
	text += str(_3de5870037(false, 60, 212, true, false, _d90b3820b4(21)))
	text += str(_3de5870037(false, 60, 212, false, true, _d90b3820b4(21)))
	text += str(_3de5870037(false, 60, 212, false, false, _d90b3820b4(201)))
	text += str(_3de5870037(false, 9, 104, true, true, _d90b3820b4(201)))
	text += str(_3de5870037(false, 60, 104, true, true, _d90b3820b4(201)))
	text += str(_3de5870037(false, 60, 205, false, false, _d90b3820b4(1)))

	text += "|"
	for zone: int in [1, 2, 11, 12, 21, 30, 31, 32, 33, 48, 55, 56, 57, 58, 100, 101, 111, 112, 201]:
		text += _bit(_d90b3820b4(zone))

	text += "|"
	for job: int in [101, 104, 105, 112, 204, 212]:
		text += _bit(_9bf813f8f8(10, job))
	text += _bit(_9bf813f8f8(9, 112))

	text += "|"
	for left: int in [-1, 0, 1, 60, 61, 7200]:
		text += "%d," % _d742156d72(left)

	text += "|"
	text += _bit(_b5b0eee9d1(true, true, 1000, 5000, true))
	text += _bit(_b5b0eee9d1(true, true, 1001, 5000, true))
	text += _bit(_b5b0eee9d1(false, true, 1000, 5000, true))
	text += _bit(_b5b0eee9d1(true, false, 1000, 5000, true))
	text += _bit(_b5b0eee9d1(true, true, 1000, 5000, false))
	text += _bit(_b5b0eee9d1(true, true, 80, 80, true))
	text += _bit(_b5b0eee9d1(true, true, 0, 5000, true))
	text += _bit(_b5b0eee9d1(true, true, 20, 100, true))
	text += _bit(_b5b0eee9d1(true, true, 21, 100, true))
	text += _bit(_b5b0eee9d1(true, true, 0, 0, true))
	return text


static func _92bb67bf7a() -> String:
	var block: = encode(_fbd69cc8d1())
	var names_at: = _45eb84bf8d - _29a0256487 * _0b991d91b3
	var text: = "%d:" % block.size() + block.slice(0, names_at).hex_encode()

	text += "|"
	var read: = decode(block)
	text += _bit(read[0])
	for name: String in read[1]["targets"]:
		text += name + ","
	text += _bit(encode(read[1]) == block)

	text += "|"
	block.fill(255)
	block[0] = _f684222d55
	block[6] = 3
	read = decode(block)
	text += _bit(read[0])
	text += encode(read[1]).slice(0, 12).hex_encode()
	text += "%d,%d" % [int(read[1]["attack"][5]) & 255, _a66c633196(read[1])]

	text += "|"
	block = encode(_fbd69cc8d1())
	text += _bit(decode(block.slice(0, _45eb84bf8d - 1))[0])
	block[0] = _f684222d55 + 1
	read = decode(block)
	text += _bit(read[0])
	text += "%d,%d" % [int(read[1]["attack_range"]), int(read[1]["attack"][0])]
	return text


static func _82b94f3c5d() -> String:
	var text: = ""
	for name: String in ["  Worm  ", "Dire\tWolf", "ÇAĞ", "A123456789B123456789C123456789D123456789", 
			"", " a  b ", "A123456789B123456789C12345678 9", "   "]:
		text += "[%s]" % _4b943dddf1(name)

	text += "|"
	var settings: = _fbd69cc8d1()
	for name: String in ["worm", " DIRE WOLF ", "Dire", "Dire Wolf2", "", "Wormç"]:
		text += "%d," % target_index(settings, name)

	text += "|"
	settings = _6e8ff0de3c()
	for name: String in ["Worm", "WORM", "", "Worm", "Bandicoot"]:
		text += str(_ddb0f3b70e(settings, name))
	for index in range(_29a0256487 - 2):
		text += str(_ddb0f3b70e(settings, "Monster %d" % index))
	text += str(_ddb0f3b70e(settings, "One too many"))
	text += str(_ddb0f3b70e(settings, "monster 0"))
	text += str(_ddb0f3b70e(settings, "One too many"))
	text += ":%d:%s:%s" % [_a66c633196(settings), settings["targets"][0], settings["targets"][_29a0256487 - 1]]

	text += "|"
	settings = _6e8ff0de3c()
	settings["targets"] = ["", " Worm ", "worm", "ç", "Kecoon", "", "", "KECOON ", "", "", "", "Bulture"]
	sanitize(settings)
	for name: String in settings["targets"]:
		text += name + ","
	return text




static func _561c1d7818() -> String:
	var settings: = _6e8ff0de3c()
	settings["targets"][0] = "Worm"
	settings["targets"][1] = "Talos"
	settings["targets"][2] = "Bandicoot"
	var many: Array = []
	for index in range(_29a0256487):
		many.append("Monster %d" % index)
	var cases: = [[[], []], [["Kecoon"], ["talos "]], [["TALOS", "Kecoon"], ["Talos"]], [many, ["Worm"]], 
		[[], ["", "BANDICOOT"]]]
	var parts: = PackedStringArray()
	for entry: Array in cases:
		parts.append(",".join(PackedStringArray(_2565a7ec42(settings, entry[0], entry[1]))) + ",")
	return "|".join(parts)

static func _ac63255b88() -> String:

	var skills: = [
		[false, 1, 0, _78c104dcf3, false, false, false, 0], 
		[false, 3, 0, _78c104dcf3, false, false, false, 0], 
		[false, 3, 0, 10, true, false, false, 0], 
		[false, 3, 0, _21881e9c17, true, false, false, 0], 
		[false, 3, 0, _eeb04772b1, true, false, false, 0], 
		[false, 3, 0, _21881e9c17, false, false, false, 0], 
		[false, 3, 0, _575c98b247, true, false, true, 0], 
		[false, 3, 0, _575c98b247, true, false, false, 0], 
		[false, 3, 0, _b8f289675a, true, false, false, 0], 
		[false, 4, 0, _21881e9c17, false, false, false, BUFF_AC], 
		[false, 4, 0, _b8f289675a, false, false, false, 6], 
		[false, 3, 4, _78c104dcf3, false, false, false, 0], 
		[false, 1, 4, _eeb04772b1, false, false, false, 0], 
		[true, 3, 0, _eeb04772b1, true, false, false, 0], 
		[true, 3, 0, _eeb04772b1, false, true, false, 0], 
		[true, 4, 0, _eeb04772b1, false, false, false, 11], 
		[true, 4, 0, _eeb04772b1, false, false, false, BUFF_AC], 
		[true, 4, 0, _eeb04772b1, false, false, false, BUFF_ATTACK], 
		[true, 4, 0, _eeb04772b1, false, false, false, BUFF_ABILITY], 
		[true, 4, 0, _eeb04772b1, false, false, false, BUFF_WEAPON_DAMAGE], 
		[true, 4, 0, _eeb04772b1, false, false, false, BUFF_WEAPON_AC], 
		[true, 4, 0, _eeb04772b1, false, false, false, 6], 
		[true, 4, 0, 15, false, false, false, BUFF_AC], 
		[true, 4, 0, _21881e9c17, false, false, false, BUFF_ABILITY], 
	]
	var text: = ""
	for kind in range(5):
		for skill: Array in skills:
			text += _bit(_a10a1e2cc7(kind, skill[0], skill[1], skill[2], skill[3], skill[4], skill[5], skill[6], 
				skill[7]))
		text += "|"
	return text




static func _bf88041ee7() -> String:
	var text: = ""
	for character_class: int in [0, 101, 105, 106, 107, 108, 109, 110, 111, 112, 201, 206, 212, 113, 301]:
		text += "%d," % KoSkillRules.class_family_of(character_class)
	text += "|"
	for need_skill: int in [0, 1010, 1040, 2040, 1116, 1126, 2116, 1056, 1115]:
		for character_class: int in [111, 112, 211, 104, 105]:
			text += _bit(_efc3e81a64(need_skill, character_class))
		text += ","
	text += "|"
	for row: Array in [[0, 0, 112], [500031, 0, 112], [101001, 1010, 112], [112654, 1126, 112], [111654, 1116, 112], 
			[211654, 2116, 112], [111654, 1116, 212], [112570, 1127, 111], [105555, 1055, 112], [111654, 1116, 0], 
			[111654, 1116, 101], [123456, 1116, 112], [111002, 1110, 112], [103001, 1030, 209]]:
		text += "%d," % KoSkillRules.class_counterpart(row[0], row[1], row[2])
	text += "|"

	var table: = {111654: 1116, 112654: 1126, 212654: 2126, 111545: 1115, 112545: 1125, 112570: 1127, 105555: 1055, 
		101001: 1010, 500031: 0, 111999: 1116, 111777: 1115, 112777: 1135, 111002: 1110, 112002: 1120}
	var need_skill_of: = func(skill_id: int) -> int:
		return int(table.get(skill_id, -1))
	var settings: = _47970f0007([105555, 111777, 111999], [111545, 112545], [111654, 101001, 112570], 
		500031, 111654)
	text += _bit(_c41f860378(settings, 112, need_skill_of)) + ":" + _2e3e2c9ef9(settings) + "|"
	text += _bit(_c41f860378(settings, 112, need_skill_of)) + "|"
	settings = _47970f0007([], [111545], [111654], 0, 0)
	text += _bit(_c41f860378(settings, 212, need_skill_of)) + ":" + _2e3e2c9ef9(settings) + "|"
	settings = _47970f0007([], [], [112570, 112654], 0, 0)
	text += _bit(_c41f860378(settings, 111, need_skill_of)) + ":" + _2e3e2c9ef9(settings) + "|"
	settings = _47970f0007([111002], [], [101001], 0, 0)
	text += _bit(_c41f860378(settings, 112, need_skill_of)) + ":" + _2e3e2c9ef9(settings)
	return text

static func _47970f0007(attack: Array, recover: Array, support: Array, hp_potion: int, 
		mp_potion: int) -> Dictionary:
	var settings: = _6e8ff0de3c()
	for pair: Array in [["attack", attack], ["recover", recover], ["support", support]]:
		var ids: Array = settings[pair[0]]
		for index in range((pair[1] as Array).size()):
			ids[index] = pair[1][index]
	settings["hp_potion"] = hp_potion
	settings["mp_potion"] = mp_potion
	return settings


static func _2e3e2c9ef9(settings: Dictionary) -> String:
	var groups: = PackedStringArray()
	for key: String in ["attack", "recover", "support"]:
		var ids: = PackedStringArray()
		for id: int in settings[key]:
			ids.append(str(id))
		groups.append(",".join(ids))
	groups.append(str(settings["hp_potion"]))
	groups.append(str(settings["mp_potion"]))
	return "/".join(groups)

static func _1a9379161d() -> String:
	var text: = ""
	for moral: int in [_eeb04772b1, _21881e9c17, _9458ec011e, _575c98b247, _b8f289675a, _78c104dcf3, 15]:
		text += _bit(_34b6a7c677(moral))
	text += "|"
	for effect_on: bool in [false, true]:
		for suspended: bool in [false, true]:
			text += _bit(_fb32cb4f87(effect_on, suspended))
	text += "|"
	for buff_type in range(15):
		text += _bit(_e41eda9c07(buff_type))
	return text




static func _ea3050e0cb() -> String:
	var text: = ""
	for answer: int in [_8b61f78d41, _e12ed6426e, _8927eae3e1, _079adabdfb, _423da97c88]:
		text += str(answer)
	text += "|"
	for row: Array in [[_8b61f78d41, 0.0, 600.0], [_8b61f78d41, 1.5, 600.0], [_e12ed6426e, 1.5, 600.0], 
			[_8927eae3e1, 1.5, 600.0], [_8927eae3e1, 1.5, 120.0], [_079adabdfb, 1.5, 600.0], 
			[_423da97c88, 1.5, 30.0], [_423da97c88, 1.5, 0.0]]:
		text += "%d," % roundi(_e9fb67228b(row[0], row[1], row[2]) * 10.0)
	return text



static func _ad27c9d84b() -> String:
	var text: = ""
	for state: int in [_302a3a3ee4, _3b7376ec6a, _45f8fb5ba4]:
		for awaited: bool in [false, true]:
			text += str(_c9a2073245(state, awaited))
	return text



static func _297108016a() -> String:
	var text: = ""
	for moral: int in [_eeb04772b1, _21881e9c17, _9458ec011e, _575c98b247]:
		text += _bit(_b44bf7f604(moral, true)) + _bit(_b44bf7f604(moral, false))

	text += "|"
	for trio: Array in [[600, 1000, 60], [610, 1000, 60], [0, 1000, 0], [10, 1000, 0], [1000, 1000, 100]]:
		text += _bit(_3375e6eec6(trio[0], trio[1], trio[2]))

	text += "|"
	for pair: Array in [[false, 0.0], [true, 0.0], [true, -1.0], [true, 0.25], [true, 1.5], [true, 1.75], [false, 1.0]]:
		text += str(_6cce75b760(pair[0], pair[1]))

	text += "|"
	for filter_on: bool in [false, true]:
		for listed: bool in [false, true]:
			for _467271baea: bool in [false, true]:
				text += _bit(_29cebf2974(filter_on, listed, _467271baea))

	text += "|"
	for skill: Array in [[true, true, 1, 0, 0], [true, false, 1, 500, 0], [true, true, 2, 500, 0], 
			[false, false, 1, 60, 0], [false, false, 1, 0, 750], [false, false, 1, 0, 0], [false, false, 2, 200, 0], 
			[false, false, 1, -300, 0]]:
		text += _bit(_9ff0a12bc4(skill[0], skill[1], skill[2], skill[3], skill[4]))

	text += "|"
	for health: int in [0, 100, 10001]:
		text += _bit(_ebc693a9c2(health))

	text += "|"
	for failed_reading: bool in [false, true]:
		for own_echo: bool in [false, true]:
			text += _bit(_ef8352ce76(failed_reading, own_echo))

	text += "|"
	for pair: Array in [[_302a3a3ee4, _302a3a3ee4], [_302a3a3ee4, _3b7376ec6a], [_302a3a3ee4, _45f8fb5ba4], [_3b7376ec6a, _45f8fb5ba4], 
			[_45f8fb5ba4, _45f8fb5ba4]]:
		text += str(_1e46f95c47(pair[0], pair[1], false))
	return text



static func _27f32ede9f() -> String:
	var trios: Array = [[600, 1000, 60], [610, 1000, 60], [0, 1000, 0], [10, 1000, 0], [1000, 1000, 100], 
		[999, 1000, 100], [999, 1000, 99], [1000, 1000, 99], [0, 0, 100], [1200, 1000, 100]]
	var text: = ""
	for trio: Array in trios:
		text += _bit(_3375e6eec6(trio[0], trio[1], trio[2]))
	text += "|"
	for trio: Array in trios:
		text += _bit(_0915971ff1(trio[0], trio[1], trio[2]))

	text += "|"
	for percent: int in [0, 60, 99, 100]:
		text += _bit(_0915971ff1(1000, 1000, percent)) + _bit(_0915971ff1(999, 1000, percent))

	text += "|"
	for pair: Array in [[600, 1000], [999, 1000], [1000, 1000], [0, 0], [1200, 1000], [-5, 10]]:
		text += "%d," % _b3c0e37ff4(pair[0], pair[1])
	return text


static func _fefedf2e58() -> String:
	var now: = _base()
	now["settings"]["hp_potion_percent"] = PERCENT_MAX
	now["settings"]["mp_potion_percent"] = PERCENT_MAX
	now["hp_potion_ready"] = true
	now["mp_potion_ready"] = true
	now["health"] = 1000
	now["max_health"] = 1000
	now["mana"] = 1000
	now["max_mana"] = 1000
	var text: = _text(_b0a598e4d5(now))
	now["health"] = 999
	text += _text(_b0a598e4d5(now))
	now["health"] = 1000
	now["mana"] = 999
	text += _text(_b0a598e4d5(now))
	return text



static func _80e749453d() -> String:
	var text: = ""
	for trio: Array in [[_302a3a3ee4, _302a3a3ee4, true], [_302a3a3ee4, _302a3a3ee4, false], [_302a3a3ee4, _3b7376ec6a, false], 
			[_302a3a3ee4, _45f8fb5ba4, false], [_302a3a3ee4, _3b7376ec6a, true], [_302a3a3ee4, _45f8fb5ba4, true], 
			[_3b7376ec6a, _45f8fb5ba4, false], [_45f8fb5ba4, _45f8fb5ba4, true]]:
		text += str(_1e46f95c47(trio[0], trio[1], trio[2]))

	text += "|"
	for trio: Array in [[true, _d62ddc3473, false], [true, _251ac4a26d, true], [false, _f5f69758d7, true], 
			[true, _f5f69758d7, true], [false, _f5f69758d7, false], [false, _d62ddc3473, true]]:
		text += str(_54d2295aa9(trio[0], trio[1], trio[2]))
	return text



static func _9ed0ce39bc() -> String:
	var now: = _base()
	now["settings"]["switches"] = _c0c80513ef
	now["attack_target"] = 10042
	now["attack_place"][1] = _f5f69758d7
	var text: = _text(_b0a598e4d5(now))
	now["attack_place"][1] = _251ac4a26d
	text += _text(_b0a598e4d5(now))
	now["attack_place"][5] = _f5f69758d7
	text += _text(_b0a598e4d5(now))
	now["attack_state"][0] = _3b7376ec6a
	text += _text(_b0a598e4d5(now))
	now["attack_state"][0] = _45f8fb5ba4
	text += _text(_b0a598e4d5(now))

	text += "|"
	now = _base()
	now["attack_target"] = 10042
	now["plain_place"] = _f5f69758d7
	text += _text(_b0a598e4d5(now))
	now["plain_place"] = _251ac4a26d
	text += _text(_b0a598e4d5(now))
	now["plain_place"] = _d62ddc3473
	text += _text(_b0a598e4d5(now))
	return text




static func _f2e1b8a520() -> String:
	var text: = ""
	var block: = _e81499276b()
	for _turn in range(6):
		text += _bit(_61b6de756e(block, 10042, false))

	text += "|"
	block = _e81499276b()
	for _turn in range(5):
		_61b6de756e(block, 10042, false)
	text += _bit(_61b6de756e(block, 10043, false))
	text += ",%d:%d" % [int(block["what"]), roundi(float(block["seconds"]) * 100.0)]

	text += "|"
	block = _e81499276b()
	for _turn in range(5):
		_61b6de756e(block, 10042, false)
	for _turn in range(10):
		text += _bit(_61b6de756e(block, 10042, true))
	text += ",%d" % roundi(float(block["seconds"]) * 100.0)

	text += "|"
	block = _e81499276b()
	for _turn in range(3):
		_61b6de756e(block, 10042, false)
	block = _d958fccb54(block, _1846622dbd)
	text += "%d," % roundi(float(block["seconds"]) * 100.0)
	block = _d958fccb54(block, _1e5d4bcee9)
	text += "%d:%d" % [int(block["what"]), roundi(float(block["seconds"]) * 100.0)]

	text += "|" + _bit(_dd5433f8ee(_1846622dbd))
	return text

static func _base() -> Dictionary:
	var now: = _8344883c5c()
	now["settings"] = _fbd69cc8d1()

	now["settings"]["switches"] = _c0c80513ef & ~ _fcdfe637ab
	now["running"] = true
	now["hp_potions"] = 50
	now["mp_potions"] = 50
	return now

static func _text(action: Array) -> String:
	return "%d:%d:%d," % [action[0], action[1], action[2]]





static func _63ec5b7a60() -> String:
	var pairs: = [
		[[GameData.ITEM_CLASS_SWORD, 0], [GameData.ITEM_CLASS_UNKNOWN, 0]], 
		[[GameData.ITEM_CLASS_UNKNOWN, 0], [GameData.ITEM_CLASS_BOW, 0]], 
		[[GameData.ITEM_CLASS_SWORD, 4000], [GameData.ITEM_CLASS_AXE, 0]], 
		[[GameData.ITEM_CLASS_SWORD_2H, 0], [GameData.ITEM_CLASS_UNKNOWN, 0]], 
		[[GameData.ITEM_CLASS_BOW_CROSS, 0], [GameData.ITEM_CLASS_UNKNOWN, 0]], 
		[[GameData.ITEM_CLASS_SWORD, 4000], [GameData.ITEM_CLASS_SHIELD, 0]], 
		[[GameData.ITEM_CLASS_UNKNOWN, 0], [GameData.ITEM_CLASS_CONSUMABLE, 0]], 
		[[GameData.ITEM_CLASS_UNKNOWN, 0], [GameData.ITEM_CLASS_UNKNOWN, 0]], 
		[[GameData.ITEM_CLASS_SWORD, 4000], [GameData.ITEM_CLASS_BOW, 1]], 
	]
	var text: = ""
	for others: int in [_122c97131a, _122c97131a & ~ _b3d2ffb91a]:
		for hands: Array in pairs:
			var now: = _base()
			now["settings"]["others"] = others
			now["_8c7e96d74a"] = _8c7e96d74a(hands)
			text += "%d" % _3bba7a20ab(now)
		text += "|"
	return text

static func _ca4623aea1() -> String:
	var text: = ""
	var now: = _base()
	text += _text(_b0a598e4d5(now))

	for key: String in ["running", "dead", "held", "manual"]:
		now = _base()
		now[key] = key != "running"
		text += _text(_b0a598e4d5(now))

	now = _base()
	now["hp_potions"] = 9
	text += _text(_b0a598e4d5(now))
	now = _base()
	now["mp_potions"] = 9
	text += _text(_b0a598e4d5(now))
	for key: String in ["out_of_arrows", "party_broken", "only_survivor", "_8c7e96d74a"]:
		now = _base()
		now[key] = true
		text += _text(_b0a598e4d5(now))
	now = _base()
	now["hp_potions"] = 9
	now["_8c7e96d74a"] = true
	text += _text(_b0a598e4d5(now))
	now = _base()
	now["hp_potions"] = 10
	text += _text(_b0a598e4d5(now))
	now = _base()
	now["hp_potions"] = 0
	now["settings"]["others"] = _122c97131a & ~ _d4bce8e422
	text += _text(_b0a598e4d5(now))
	now = _base()
	now["hp_potions"] = 0
	now["settings"]["hp_potion"] = 0
	text += _text(_b0a598e4d5(now))

	now = _base()
	now["health"] = 30
	now["hp_potion_ready"] = true
	text += _text(_b0a598e4d5(now))
	now["health"] = 31
	text += _text(_b0a598e4d5(now))
	now = _base()
	now["mana"] = 80
	now["mp_potion_ready"] = true
	text += _text(_b0a598e4d5(now))
	now["health"] = 10
	now["hp_potion_ready"] = true
	text += _text(_b0a598e4d5(now))
	now["settings"]["switches"] = _c0c80513ef & ~ _73f1740a2c
	text += _text(_b0a598e4d5(now))


	text += "|"
	now = _base()
	now["casting"] = true
	now["attack_target"] = 10042
	now["attack_state"][0] = _45f8fb5ba4
	now["recover_target"][0] = 7
	now["support_target"][0] = 5
	text += _text(_b0a598e4d5(now))
	now["health"] = 30
	now["hp_potion_ready"] = true
	text += _text(_b0a598e4d5(now))
	now["hp_potions"] = 9
	text += _text(_b0a598e4d5(now))
	now = _base()
	now["casting"] = true
	now["at_anchor"] = false
	text += _text(_b0a598e4d5(now))


	text += "|"
	now = _base()
	now["recover_target"][0] = 7
	text += _text(_b0a598e4d5(now))
	now["recover_target"][0] = -1
	now["settings"]["recover"][2] = 111554
	now["recover_target"][2] = 3
	text += _text(_b0a598e4d5(now))
	now["recover_target"][0] = 7
	text += _text(_b0a598e4d5(now))
	now["settings"]["recover"][0] = 0
	text += _text(_b0a598e4d5(now))
	now = _base()
	now["recover_pending"] = true
	now["attack_target"] = 10042
	now["attack_state"][0] = _45f8fb5ba4
	text += _text(_b0a598e4d5(now))
	now["settings"]["switches"] = _c0c80513ef & ~ _cb9e346dc9
	text += _text(_b0a598e4d5(now))

	text += "|"
	now = _base()
	now["support_target"][3] = 9
	text += _text(_b0a598e4d5(now))
	now["support_target"][0] = 5
	text += _text(_b0a598e4d5(now))
	now["settings"]["switches"] = _c0c80513ef & ~ _260a3d640a
	text += _text(_b0a598e4d5(now))
	now = _base()
	now["support_pending"] = true
	now["attack_target"] = 10042
	now["attack_state"][0] = _45f8fb5ba4
	text += _text(_b0a598e4d5(now))
	now["recover_target"][0] = 7
	text += _text(_b0a598e4d5(now))


	text += "|"
	now = _base()
	now["attack_target"] = 10042
	now["attack_state"][1] = _45f8fb5ba4
	text += _text(_b0a598e4d5(now))
	now["attack_state"][0] = _45f8fb5ba4
	text += _text(_b0a598e4d5(now))
	now["attack_state"][0] = _3b7376ec6a
	text += _text(_b0a598e4d5(now))
	now["attack_state"][1] = _302a3a3ee4
	text += _text(_b0a598e4d5(now))
	now["_1441a84a0d"] = true
	text += _text(_b0a598e4d5(now))
	now["attack_state"][0] = _302a3a3ee4
	text += _text(_b0a598e4d5(now))
	now["attack_state"][5] = _45f8fb5ba4
	text += _text(_b0a598e4d5(now))
	now["attack_state"][5] = _3b7376ec6a
	text += _text(_b0a598e4d5(now))
	now["settings"]["attack"][5] = 0
	text += _text(_b0a598e4d5(now))
	now["recover_target"][0] = 7
	text += _text(_b0a598e4d5(now))
	now = _base()
	now["at_anchor"] = false
	text += _text(_b0a598e4d5(now))
	now["settings"]["switches"] = _c0c80513ef & ~ _becdda78a3
	text += _text(_b0a598e4d5(now))


	text += "|"
	now = _base()
	now["settings"]["switches"] = _c0c80513ef
	now["attack_target"] = 10042
	text += _text(_b0a598e4d5(now))
	now["attack_place"][0] = _251ac4a26d
	text += _text(_b0a598e4d5(now))
	now["attack_state"][1] = _3b7376ec6a
	text += _text(_b0a598e4d5(now))
	now["attack_state"][0] = _45f8fb5ba4
	text += _text(_b0a598e4d5(now))
	now = _base()
	now["settings"]["switches"] = _c0c80513ef
	now["at_anchor"] = false
	text += _text(_b0a598e4d5(now))




	text += "|"
	now = _base()
	now["attack_target"] = 10042
	now["attack_state"][0] = _45f8fb5ba4
	now["since_attack_skill"] = 0.75
	text += _text(_b0a598e4d5(now))
	now["_1441a84a0d"] = true
	text += _text(_b0a598e4d5(now))
	now["since_attack_skill"] = 1.0
	text += _text(_b0a598e4d5(now))
	now["since_attack_skill"] = 0.0
	text += _text(_b0a598e4d5(now))
	now["since_attack_skill"] = 0.99
	text += _text(_b0a598e4d5(now))
	now["recover_target"][0] = 7
	text += _text(_b0a598e4d5(now))
	now["recover_target"][0] = -1
	now["support_target"][0] = 5
	text += _text(_b0a598e4d5(now))
	now["support_target"][0] = -1
	now["health"] = 30
	now["hp_potion_ready"] = true
	text += _text(_b0a598e4d5(now))
	now = _base()
	now["settings"]["switches"] = _c0c80513ef
	now["attack_target"] = 10042
	now["attack_state"][1] = _45f8fb5ba4
	now["since_attack_skill"] = 0.5
	text += _text(_b0a598e4d5(now))
	now["since_attack_skill"] = 1.25
	text += _text(_b0a598e4d5(now))
	return text









static func _50af76a7b6() -> String:
	var text: = ""
	for moral: int in [_eeb04772b1, _21881e9c17, _9458ec011e, _575c98b247, _b8f289675a, _78c104dcf3, 10]:
		text += _bit(_005eb0b82e(moral))
	text += "|"
	for row: Array in [[0.0, 30], [29.0, 30], [29.5, 30], [30.0, 30], [19.0, 20], [19.5, 20], [500.0, 0]]:
		text += _bit(_e9dcc56789(float(row[0]), int(row[1])))
	text += "|"
	for needy in range(4):
		text += _bit(_f8a28f739f(needy))
	text += "|"
	text += str(_66cc32070a(false, 3))
	for needy: int in [0, 1, 2, 5]:
		text += str(_66cc32070a(true, needy))
	text += "|"

	var looks: = [
		[[[1000, 1000, 0.0, true, false], [500, 1000, 10.0, true, false], [500, 1000, 20.0, true, false]], 30, _45f8fb5ba4], 
		[[[1000, 1000, 0.0, true, false], [500, 1000, 10.0, true, false]], 30, _45f8fb5ba4], 
		[[[500, 1000, 0.0, true, false]], 30, _45f8fb5ba4], 
		[[[1000, 1000, 0.0, true, false], [610, 1000, 5.0, true, false]], 30, _45f8fb5ba4], 
		[[[500, 1000, 0.0, true, false], [500, 1000, 29.5, true, false]], 30, _45f8fb5ba4], 
		[[[500, 1000, 0.0, true, false], [500, 1000, 5.0, false, false]], 30, _45f8fb5ba4], 
		[[[500, 1000, 0.0, true, false], [500, 1000, 5.0, true, false]], 30, _302a3a3ee4], 
		[[[500, 1000, 0.0, true, false], [500, 1000, 5.0, true, true]], 30, _45f8fb5ba4], 
		[[[500, 1000, 0.0, true, false], [500, 1000, 5.0, true, false]], 30, _3b7376ec6a], 
		[[[500, 1000, 0.0, true, false], [500, 1000, 19.0, true, false], [500, 1000, 19.5, true, false]], 20, _45f8fb5ba4], 
		[[[500, 1000, 0.0, true, false], [1000, 1000, 5.0, true, true], [500, 1000, 8.0, true, false]], 30, _45f8fb5ba4], 
	]
	for row: Array in looks:
		var found: = _746be89397(row[0], int(row[1]), 60, int(row[2]), 1)
		text += "%d:%s:%d:%d," % [int(found[0]), _bit(bool(found[1])), int(found[2]), int(found[3])]


	text += "|"
	var now: = _base()
	now["settings"]["recover"][1] = 112560
	now["recover_target"][0] = 7
	now["recover_use"][1] = _a1d0181dc1
	now["recover_target"][1] = 1
	text += _text(_b0a598e4d5(now))
	now["recover_use"][1] = _03a96a85b2
	text += _text(_b0a598e4d5(now))
	now["recover_target"][0] = -1
	text += _text(_b0a598e4d5(now))
	now["recover_pending"] = true
	text += _text(_b0a598e4d5(now))
	now = _base()
	now["settings"]["recover"][1] = 112560
	now["recover_use"][1] = _a1d0181dc1
	now["recover_pending"] = true
	now["recover_target"][0] = 7
	text += _text(_b0a598e4d5(now))
	now = _base()
	now["settings"]["recover"][1] = 112560
	now["settings"]["recover"][2] = 112570
	now["recover_use"][1] = _03a96a85b2
	now["recover_target"][1] = 1
	now["recover_use"][2] = _a1d0181dc1
	now["recover_target"][2] = 1
	text += _text(_b0a598e4d5(now))
	now["settings"]["recover"][2] = 0
	text += _text(_b0a598e4d5(now))
	now = _base()
	now["settings"]["recover"][1] = 112560
	now["recover_use"][1] = _03a96a85b2
	now["recover_target"][1] = 1
	now["attack_target"] = 10042
	now["attack_state"][0] = _45f8fb5ba4
	text += _text(_b0a598e4d5(now))
	now["settings"]["switches"] = int(now["settings"]["switches"]) & ~ _cb9e346dc9
	text += _text(_b0a598e4d5(now))
	return text





static func _c13dc97c95() -> String:
	var text: = ""
	for moral: int in [_eeb04772b1, _21881e9c17, _9458ec011e, _575c98b247, _b8f289675a, _78c104dcf3, 10]:
		text += _bit(_7d62aed986(moral))
	text += "|"
	for row: Array in [[true, 0.0, 30], [true, 29.0, 30], [true, 29.5, 30], [true, 500.0, 0], 
			[false, 0.0, 30], [false, 29.0, 30], [false, 500.0, 0], [true, 34.0, 35]]:
		text += _bit(_9db05c461c(bool(row[0]), float(row[1]), int(row[2])))
	text += "|"
	for moral: int in [_eeb04772b1, _21881e9c17, _9458ec011e, _575c98b247, _b8f289675a, _78c104dcf3, 10]:
		text += "%d," % _3ed4c376ff(moral, 7)
	return text







static func _298a240351() -> String:
	var text: = ""
	for duration: int in [120, 299, 300, 600]:
		text += _bit(_14324baea2(duration))
	text += "|"
	for asks: bool in [true, false]:
		for health: int in [100, 0]:
			text += _bit(_a2169cbd4a(asks, health))
	text += "|"
	for changed: Dictionary in _320caa057a():
		var look: = _8ea1d94d74()
		look.merge(changed, true)
		text += _bit(_fb6aa8e870(look))
	text += "|"
	for row: Array in [[-1.0, 600.0], [0.0, 600.0], [599.5, 600.0], [600.0, 600.0], [0.0, 0.0]]:
		text += _bit(_1a0adb9551(float(row[0]), float(row[1])))
	text += "|"
	for row: Array in [[_eeb04772b1, BUFF_SPEED], [_21881e9c17, BUFF_SPEED], [_575c98b247, BUFF_SPEED], 
			[_eeb04772b1, BUFF_ATTACK], [_eeb04772b1, 40]]:
		text += _bit(_7076092d2c(int(row[0]), int(row[1])))
	text += "|"
	for row: Array in [[_21881e9c17, BUFF_SPEED, false, 0.0], [_21881e9c17, BUFF_SPEED, false, 59.5], 
			[_21881e9c17, BUFF_SPEED, false, 60.0], [_21881e9c17, BUFF_SPEED, false, -1.0], 
			[_eeb04772b1, BUFF_SPEED, true, 10.0], [_eeb04772b1, BUFF_SPEED, false, 10.0], 
			[_21881e9c17, BUFF_AC, false, 10.0]]:
		text += _bit(_7c3e04d6e2(int(row[0]), int(row[1]), bool(row[2]), float(row[3])))
	text += "|"
	for row: Array in [[false, BUFF_ATTACK, false, BUFF_ATTACK], [true, BUFF_ATTACK, false, BUFF_ATTACK], 
			[true, BUFF_ATTACK, true, BUFF_ATTACK], [false, BUFF_ATTACK, false, BUFF_AC], [false, 0, false, 0]]:
		text += _bit(_a5b0955bf7(bool(row[0]), int(row[1]), bool(row[2]), int(row[3])))
	text += "|"
	for bits in range(16):
		text += _bit(_1e4c43296f((bits & 8) != 0, (bits & 4) != 0, (bits & 2) != 0, (bits & 1) != 0))
	text += "|"
	for row: Array in [[true, 0], [false, 3], [true, 3], [false, 0], [false, 1], [false, 4]]:
		text += _bit(_7c810a2063(bool(row[0]), int(row[1])))
	text += "|"
	for group: bool in [false, true]:
		for answer: int in [_8b61f78d41, _e12ed6426e, _8927eae3e1, _079adabdfb, _423da97c88]:
			for own_held: bool in [false, true]:
				text += _bit(_400647c646(group, answer, own_held))
	text += "|"
	for group: bool in [false, true]:
		for own_caught: bool in [true, false]:
			text += _bit(_9710b82798(group, own_caught))
	text += "|"
	for since: float in [-1.0, 0.0, 480.0, 700.0]:
		text += "%d," % roundi(_cd6c629e83(since, 600.0))
	text += "|%d,%d,%d" % [_7a7c4be3bb, roundi(_31581e9ee2), roundi(_b2588318ef)]
	return text


static func _320caa057a() -> Array:
	return [
		{"duration": 120}, 
		{"duration": 120, "own_held": true, "own_is_party": true, "lacking": 3}, 
		{"duration": 120, "own_held": true, "own_is_party": true, "risen": 1}, 
		{"duration": 600, "own_held": true, "own_is_party": true, "risen": 1, "lacking": 1}, 
		{"duration": 600, "own_held": true, "own_is_party": true, "lacking": 3}, 
		{"duration": 120, "own_held": true, "lacking": 1}, 
		{"duration": 120, "own_held": true, "lacking": 1, "members_wait": true}, 
		{"duration": 120, "own_held": true}, 
		{"duration": 600, "own_held": true, "risen": 1, "lacking": 1, "members_wait": true}, 
		{"duration": 120, "own_taken_off": true, "lacking": 3}, 
		{"duration": 600, "own_taken_off": true, "own_held": true, "risen": 1}, 
		{"duration": 120, "own_taken_off": true, "own_held": true, "lacking": 1}, 
		{"duration": 120, "awaited": true}, 
		{"duration": 600, "awaited": true, "own_held": true, "risen": 1}, 
		{"duration": 120, "own_caught": false, "lacking": 3}, 
		{"duration": 120, "members_wait": true}, 

		{"duration": 600, "own_held": true, "own_is_party": true, "lacking": 1, "own_left": 121.0}, 
		{"duration": 600, "own_held": true, "own_is_party": true, "lacking": 1, "own_left": 120.0}, 
		{"duration": 600, "own_held": true, "own_is_party": true, "lacking": 1, "own_left": 500.0, "extra_rests": true}, 
		{"duration": 120, "own_held": true, "own_is_party": true, "lacking": 1, "own_left": 121.0}, 
		{"duration": 600, "own_held": true, "own_is_party": true, "own_left": 500.0}, 
		{"duration": 600, "own_held": true, "own_is_party": true, "risen": 1, "lacking": 1, "own_left": 500.0, "extra_rests": true}, 
		{"duration": 600, "own_held": true, "lacking": 1, "members_wait": true, "own_left": 500.0}, 
	]








static func _0723248125() -> String:
	var text: = ""
	for row: Array in [[472001, KoTransformRules.ITEM_SCROLL], [470001, 379090000], [471001, 379093000], [472001, 0], 
			[472020, KoTransformRules.ITEM_SCROLL], [101001, KoTransformRules.ITEM_SCROLL]]:
		text += _bit(_2692497dd6(int(row[0]), int(row[1])))
	text += "|"
	for row: Array in [[472020, KoTransformRules.ITEM_SCROLL], [472130, KoTransformRules.ITEM_SCROLL], [470020, 379090000], 
			[472001, KoTransformRules.ITEM_SCROLL], [472010, 0], [472290, KoTransformRules.ITEM_SCROLL], 
			[473020, KoTransformRules.ITEM_SCROLL], [472020, 379090000]]:
		text += _bit(_79b29aba1e(int(row[0]), int(row[1])))
	text += "|"
	var fits_rows: Array = [[59, 60, true], [60, 60, true], [60, 60, false], [1, 20, false], [80, 1, true]]
	for row: Array in fits_rows:
		text += "%d," % _d972706044(int(row[0]), int(row[1]), bool(row[2]))
	text += "|"
	for row: Array in fits_rows:
		text += _bit(_94616dd69c(int(row[0]), int(row[1]), bool(row[2])))
	text += "|"
	for row: Array in [[false, false, 1, true, true], [true, false, 1, true, true], [false, true, 1, true, true], 
			[false, false, 0, true, true], [false, false, -1, true, true], [false, false, 5, false, true], 
			[false, false, 5, true, false], [false, false, 99, true, true]]:
		text += _bit(_071b02f110(bool(row[0]), bool(row[1]), int(row[2]), bool(row[3]), bool(row[4])))
	text += "|%d,%d" % [int(_8ba29d7d8b * 1000.0), int(_cf32fd4cae * 1000.0)]
	return text

static func _9ee126411b() -> String:
	var text: = ""
	for act in range(13):
		text += _bit(_dd5433f8ee(act))

	text += "|"
	var walk: = _82ca34e7a8()
	for _turn in range(15):
		text += _bit(_72a363eb1e(walk, 10042, 10.0))

	text += "|"
	walk = _82ca34e7a8()
	for distance: float in [10.0, 10.0, 9.75, 9.25, 9.0, 8.75, 12.0]:
		_72a363eb1e(walk, 10042, distance)
		text += "%d," % roundi(float(walk["seconds"]) * 100.0)
	_72a363eb1e(walk, _2c71c52c4b, 12.0)
	text += "%d:%d" % [int(walk["what"]), roundi(float(walk["seconds"]) * 100.0)]

	text += "|"
	walk = _82ca34e7a8()
	for _turn in range(12):
		_72a363eb1e(walk, _2c71c52c4b, 10.0)
	walk = _f6341d7082(walk, _06abad0104)
	text += "%d," % roundi(float(walk["seconds"]) * 100.0)
	walk = _f6341d7082(walk, _88b56e746b)
	text += "%d:%d," % [int(walk["what"]), roundi(float(walk["seconds"]) * 100.0)]
	for _turn in range(15):
		text += _bit(_72a363eb1e(walk, _2c71c52c4b, 10.0))
	return text



static func _d25eb8a807() -> String:
	var text: = ""
	for row: Array in [[false, -1, false], [true, -1, false], [true, 10042, false], [true, 10042, true], [true, -1, true], 
			[false, -1, true]]:
		text += _bit(_72c699498a(row[0], row[1], row[2]))

	text += "|"
	for elsewhere: bool in [true, false]:
		var walk: = _9d78f9de42({"what": _2c71c52c4b, "best": 5.0, "seconds": 2.0}, elsewhere)
		text += "%d:%d:%d," % [int(walk["what"]), roundi(float(walk["best"]) * 100.0), 
			roundi(float(walk["seconds"]) * 100.0)]


	text += "|" + _cbfbc1fc44(4.0, 20.0, -1, {"what": 10042, "best": 16.0, "seconds": 0.5}, true, 0.0, _a824dcd806)

	text += "|" + _cbfbc1fc44(4.0, 20.0, -1, {"what": _2c71c52c4b, "best": 4.0, "seconds": 3.0}, true, 0.0, 
		_a824dcd806)

	text += "|" + _cbfbc1fc44(4.0, 20.0, -1, {"what": 10042, "best": 16.0, "seconds": 0.5}, false, 0.0, _a824dcd806)

	text += "|" + _cbfbc1fc44(4.0, NAN, 10042, {"what": 10042, "best": 3.0, "seconds": 0.5}, true, 0.0, _a824dcd806)

	text += "|" + _cbfbc1fc44(4.0, NAN, -1, _82ca34e7a8(), true, 0.0, _a824dcd806)

	text += "|" + _cbfbc1fc44(-3.0, 0.0, -1, _82ca34e7a8(), true, 1.0, _d27405b20a)
	return text







static func _08b391abf1() -> String:
	var text: = ""
	for movement: int in [_a824dcd806, _579d65c842, _d27405b20a]:
		text += _bit(_221694684b(movement))
	text += "|" + _cbfbc1fc44(6.0, NAN, -1, _82ca34e7a8(), false, 0.0, _a824dcd806)
	text += "|" + _cbfbc1fc44(_a8c5854c7a, NAN, -1, _82ca34e7a8(), false, 0.0, _a824dcd806)
	text += "|" + _cbfbc1fc44(_a8c5854c7a + 0.5, NAN, -1, _82ca34e7a8(), false, 0.0, _a824dcd806)
	text += "|" + _cbfbc1fc44(6.0, NAN, -1, _82ca34e7a8(), false, 0.0, _d27405b20a)
	text += "|" + _cbfbc1fc44(6.0, NAN, -1, _82ca34e7a8(), true, 0.0, _a824dcd806)
	text += "|"
	var walk: = _82ca34e7a8()
	for turn in range(20):
		if _72a363eb1e(walk, 10042, 6.0):
			text += str(turn)
			break


	text += "|"
	for pair: Array in [[4.0, 2], [4.5, 2], [6.0, 3], [6.25, 3], [0.0, 1]]:
		text += _bit(_34b72fd02b(pair[0], pair[1]))
	text += "|" + _cbfbc1fc44(4.0, NAN, -1, _82ca34e7a8(), false, 0.0, _a824dcd806, 0.0, 2)
	text += "|" + _cbfbc1fc44(4.5, NAN, -1, _82ca34e7a8(), false, 0.0, _a824dcd806, 0.0, 2)
	text += "|" + _cbfbc1fc44(4.0, NAN, -1, _82ca34e7a8(), false, 0.0, _a824dcd806, -3.0, 3)
	var landing: = 40.0
	var start: = landing if _a62e8f5ffa(landing) else 0.0
	text += "|" + _cbfbc1fc44(4.0, NAN, -1, _82ca34e7a8(), false, 0.0, _a824dcd806, start - landing, 2)
	return text








static func _cbfbc1fc44(pos: float, dest: float, dest_id: int, walk: Dictionary, open: bool, anchor_step: float, 
		movement: int, start: = 0.0, activity_range: = _727a56279a) -> String:
	var anchor: = 0.0
	var text: = ""
	for _turn in range(20):
		if anchor_step != 0.0:
			if dest == anchor:
				dest = anchor + anchor_step
			walk = _31151c196f(walk, anchor_step)
			anchor += anchor_step
		if absf(pos - anchor) <= _a8c5854c7a:
			return text + "@"
		var walking: = dest_id >= 0 or not is_nan(dest)
		var elsewhere: = _72c699498a(walking, dest_id, dest == anchor)
		walk = _9d78f9de42(walk, elsewhere)
		if _72a363eb1e(walk, _2c71c52c4b, absf(pos - anchor)):
			dest = NAN
			dest_id = -1
			if not _221694684b(movement):
				text += "1"
				continue
			if not _34b72fd02b(absf(pos - start), activity_range):
				return text + "!"
			anchor = pos
			walk = _82ca34e7a8()
			text += "^"
			continue
		text += "0"
		if not walking or elsewhere:
			dest = anchor
			dest_id = -1
		if open:
			pos = move_toward(pos, dest, 1.0)
	return text


static func _f520b564af() -> String:
	var text: = ""
	for pair: Array in [[0, 1000], [1, 1], [499, 1000], [500, 1000], [50, 101], [51, 101], [-5, 10], [1000, 1000], 
			[0, 0]]:
		text += _bit(_e32d60f0e3(pair[0], pair[1]))
	return text


static func warp_table() -> String:
	var text: = "%d|" % roundi(_bcfd47d12d)
	for jump: float in [0.0, 2.5, 9.75, 10.0, 40.0, 1500.0]:
		text += _bit(_a62e8f5ffa(jump))
	return text



static func _eb2b5a03ae() -> String:
	var text: = ""
	var now: = _base()
	now["hp_potions"] = 9
	now["can_go_home"] = false
	text += _text(_b0a598e4d5(now))
	now["health"] = 30
	now["hp_potion_ready"] = true
	text += _text(_b0a598e4d5(now))
	now["hp_potion_ready"] = false
	now["recover_target"][0] = 7
	text += _text(_b0a598e4d5(now))
	now["recover_target"][0] = -1
	now["attack_target"] = 10042
	now["attack_state"][0] = _45f8fb5ba4
	text += _text(_b0a598e4d5(now))

	text += "|"
	now["can_go_home"] = true
	text += _text(_b0a598e4d5(now))

	text += "|"
	now = _base()
	now["can_go_home"] = false
	text += _text(_b0a598e4d5(now))
	return text

static func _46a87a5fc2() -> String:
	var text: = ""
	text += _bit(_4eb42b47c5(true, true, true, 50.0, 12.0, 50, 10, 2.0, false, true, false, true, false))
	text += _bit(_4eb42b47c5(false, true, true, 5.0, 5.0, 50, 10, 2.0, false, true, false, true, false))
	text += _bit(_4eb42b47c5(true, false, true, 5.0, 5.0, 50, 10, 2.0, false, true, false, true, false))
	text += _bit(_4eb42b47c5(true, true, false, 5.0, 5.0, 50, 10, 2.0, false, true, false, true, false))
	text += _bit(_4eb42b47c5(true, true, true, 50.5, 5.0, 50, 10, 2.0, false, true, false, true, false))
	text += _bit(_4eb42b47c5(true, true, true, 5.0, 12.5, 50, 10, 2.0, false, true, false, true, false))
	text += _bit(_4eb42b47c5(true, true, true, 5.0, 5.0, 50, 10, 2.0, true, true, false, true, false))
	text += _bit(_4eb42b47c5(true, true, true, 30.0, 39.0, 50, 10, 30.0, false, true, false, true, false))
	text += _bit(_4eb42b47c5(true, true, true, 0.0, 0.0, 10, 10, 0.0, false, true, false, true, false))
	text += _bit(_4eb42b47c5(true, true, true, 5.0, 5.0, 50, 10, 2.0, false, false, false, true, false))

	text += "|"
	for npc_type: int in [0, 1, 2, 3, 4, 5, 6, 9, 10, 11, 21, 50, 255]:
		text += _bit(Op.is_monster_npc_type(npc_type))

	text += "|"
	var now: = _base()
	now["hp_potions"] = 0
	now["mp_potions"] = 0
	now["out_of_arrows"] = true
	now["party_broken"] = true
	now["only_survivor"] = true
	now["_8c7e96d74a"] = true
	for tick: int in [_d4bce8e422, _5f53de94a4, _12498d7267, _e9a33890fa, 
			_9d628758dc, _b3d2ffb91a, _ba81278625]:
		text += str(_3bba7a20ab(now))
		now["settings"]["others"] = int(now["settings"]["others"]) & ~ tick

	text += "|"
	for phase: float in [0.0, 0.125, 0.25, 0.375, 0.5, 0.625, 0.75, 0.875, 1.25]:
		text += "%d," % roundi(_96378ce380(phase) * 100.0)

	text += "|"
	for refusals: int in [0, 1, 2, 3, 4, 5, 6, 7, 40]:
		text += "%d," % roundi(_f44e88bf5f(refusals))
	return text



static func _cf021bccb0() -> String:
	var text: = ""
	text += _bit(_283ffa80b7(true, false))
	text += _bit(_283ffa80b7(true, true))
	text += _bit(_283ffa80b7(false, false))
	text += _bit(_283ffa80b7(false, true))

	text += "|"
	for flags: int in [0, 1, 2, 3, 65535]:
		text += _bit(Op.is_boss_flagged(flags))

	text += "|"
	text += _bit(_4eb42b47c5(_283ffa80b7(true, true), true, true, 5.0, 5.0, 50, 10, 2.0, false, true, true, true, 
		false))
	return text





static func _1363adb673() -> String:
	var text: = ""
	for since: float in [-1.0, 0.0, 0.25, 0.75, 0.99, 1.0, 1.25, 5.0]:
		text += _bit(_e9fd2e1cf9(since))
	for read_seconds: float in [0.0, 1.5, 1.0]:
		text += "|" + _3215054d84(read_seconds)
	return text



static func _3215054d84(read_seconds: float) -> String:
	var text: = ""
	var now: = _base()
	now["attack_target"] = 10042
	now["attack_state"][0] = _45f8fb5ba4
	var started_at: = -1.0
	for turn in range(41):
		var time: = turn * _d2f6dd0d67
		var since: = -1.0 if started_at < 0.0 else time - started_at
		now["since_attack_skill"] = since
		now["casting"] = started_at >= 0.0 and since < read_seconds
		if int(_b0a598e4d5(now)[0]) == _3d698292ff:
			started_at = time
			text += "%d," % roundi(time * 1000.0)
	return text







static func _f1bcf5863c() -> String:
	var text: = ""
	for row in range(16):
		text += _bit(_1441a84a0d((row & 8) != 0, (row & 4) != 0, (row & 2) != 0, (row & 1) != 0))

	text += "|"
	text += _text(_b0a598e4d5(_a05198657f(_3b7376ec6a, -1.0, false, false, true, false)))
	text += _text(_b0a598e4d5(_a05198657f(_45f8fb5ba4, 0.5, false, false, true, false)))
	text += _text(_b0a598e4d5(_a05198657f(_3b7376ec6a, -1.0, false, true, true, false)))
	var now: = _a05198657f(_302a3a3ee4, -1.0, false, false, true, false)
	for slot in range(_824a926f7d):
		now["settings"]["attack"][slot] = 0
	text += _text(_b0a598e4d5(now))
	text += _text(_b0a598e4d5(_a05198657f(_45f8fb5ba4, -1.0, false, false, true, false)))
	text += _text(_b0a598e4d5(_a05198657f(_3b7376ec6a, -1.0, true, false, true, true)))
	text += _text(_b0a598e4d5(_a05198657f(_3b7376ec6a, -1.0, false, false, true, true)))
	text += _text(_b0a598e4d5(_a05198657f(_3b7376ec6a, -1.0, false, true, true, true)))
	text += _text(_b0a598e4d5(_a05198657f(_3b7376ec6a, -1.0, false, false, false, false)))

	text += "|" + _bit(_283ffa80b7(true, true))
	text += "|" + _2907cf2ab4(_45f8fb5ba4) + "," + _2907cf2ab4(_302a3a3ee4)
	return text



static func _a05198657f(state: int, since: float, shot: bool, attackable: bool, walking: bool, 
		reads: bool) -> Dictionary:
	var now: = _base()
	if not walking:
		now["settings"]["movement"] = _579d65c842
	now["attack_target"] = 10042
	now["attack_state"][0] = state
	now["since_attack_skill"] = since
	now["plain_place"] = _54d2295aa9(shot, _d62ddc3473, attackable)
	now["_1441a84a0d"] = _1441a84a0d(shot, attackable, walking, reads)
	return now



static func _2907cf2ab4(state: int) -> String:
	var now: = _a05198657f(state, -1.0, false, false, true, false)
	var walk: = _82ca34e7a8()
	for turn in range(24):
		var act: = int(_b0a598e4d5(now)[0])
		if act == _3d698292ff:
			now["since_attack_skill"] = 0.0
		walk = _f6341d7082(walk, act)
		if _dd5433f8ee(act) and _72a363eb1e(walk, 10042, 6.0):
			return str(turn)
		if float(now["since_attack_skill"]) >= 0.0:
			now["since_attack_skill"] = float(now["since_attack_skill"]) + _d2f6dd0d67
	return "-"




static func _2c04035e91() -> String:
	var text: = ""
	for seconds: float in [-1.0, 0.0, 4.75, 5.0, 5.25]:
		text += _bit(_467271baea(seconds))

	text += "|"
	text += _bit(_4eb42b47c5(true, true, true, 50.5, 12.5, 50, 10, 2.0, true, false, true, true, false))
	text += _bit(_4eb42b47c5(true, true, true, 50.5, 32.5, 50, 10, 2.0, true, false, true, true, false))
	text += _bit(_4eb42b47c5(false, true, true, 50.5, 12.5, 50, 10, 2.0, true, false, true, true, false))
	text += _bit(_4eb42b47c5(true, false, true, 50.5, 12.5, 50, 10, 2.0, true, false, true, true, false))
	text += _bit(_4eb42b47c5(true, true, false, 50.5, 12.5, 50, 10, 2.0, true, false, true, true, false))
	return text






static func _d450365815() -> String:
	var text: = ""
	for value: int in [-1, 0, 1, 2, 3, 255]:
		text += str(_50cbee5915(value))

	text += "|"
	for movement: int in [_a824dcd806, _579d65c842, _d27405b20a]:
		text += _bit(walks(movement)) + _bit(_8a508f5557(false, movement)) + _bit(_8a508f5557(true, movement))

	text += "|"
	for current: int in [_a824dcd806, _579d65c842, _d27405b20a]:
		for which: int in [_579d65c842, _d27405b20a]:
			for on: bool in [false, true]:
				text += str(_cf37bf9a11(current, which, on))

	text += "|"

	for row: Array in [[_a824dcd806, true, false, true], [_579d65c842, false, false, false], 
			[_579d65c842, true, false, true], [_d27405b20a, true, false, true], [_d27405b20a, false, false, true], 
			[_d27405b20a, true, true, true], [_d27405b20a, true, false, false]]:
		text += str(_71b33efd71(row[0], row[1], row[2], row[3]))

	text += "|"
	for skills_only: bool in [false, true]:
		for plain: bool in [false, true]:
			for skill: bool in [false, true]:
				text += _bit(_3f3e3ab9d8(skills_only, plain, skill))


	text += "|"
	for movement: int in [_a824dcd806, _579d65c842, _d27405b20a]:
		text += _bit(_221694684b(movement))

	text += "|"
	for movement: int in [_a824dcd806, _579d65c842, _d27405b20a]:
		for attack_on: bool in [false, true]:
			text += _bit(_c986e48920(attack_on, movement))

	text += "|"
	for what: int in [_2c71c52c4b, 10042]:
		var shifted: = _31151c196f({"what": what, "best": 10.0, "seconds": 1.0}, 1.5)
		text += "%d:%d:%d," % [int(shifted["what"]), roundi(float(shifted["best"]) * 100.0), 
			roundi(float(shifted["seconds"]) * 100.0)]

	text += "|"
	var walk: = _82ca34e7a8()
	for turn in range(6):
		walk = _31151c196f(walk, 1.0 if turn > 0 else 0.0)
		text += _bit(_72a363eb1e(walk, _2c71c52c4b, 10.0))

	text += "|"
	walk = _82ca34e7a8()
	for turn in range(15):
		walk = _31151c196f(walk, 1.0 if turn > 0 else 0.0)
		text += _bit(_72a363eb1e(walk, _2c71c52c4b, 10.0 + turn))

	text += "|"
	var settings: = _6e8ff0de3c()
	settings["support_party"] = 1 << 3
	for movement: int in [0, 1, 2, 3]:
		settings["movement"] = movement
		sanitize(settings)
		var block: = encode(settings)
		text += block.slice(10, 12).hex_encode() + ":" + str(decode(block)[1]["movement"]) + ","
	settings = _6e8ff0de3c()
	settings["support_party"] = _bc5f0e7958
	var full: = encode(settings)
	full[11] = 255
	var read: Dictionary = decode(full)[1]
	text += "%d:%d" % [int(read["support_party"]), int(read["movement"])]

	text += "|"
	for pair: Array in [[false, false], [false, true], [true, false]]:
		text += _bit(_4eb42b47c5(true, true, true, 5.0, 5.0, 50, 10, 2.0, false, true, false, pair[0], pair[1]))
	for reaches: bool in [false, true]:
		text += _bit(_4eb42b47c5(true, true, true, 5.0, 5.0, 50, 10, 2.0, false, true, true, false, reaches))

	text += "|"
	var now: = _base()
	now["settings"]["movement"] = _579d65c842
	now["attack_target"] = 10042
	for place: int in [_251ac4a26d, _f5f69758d7, _d62ddc3473]:
		now["plain_place"] = place
		text += _text(_b0a598e4d5(now))
	now["settings"]["switches"] = _c0c80513ef
	now["attack_place"][0] = _251ac4a26d
	text += _text(_b0a598e4d5(now))
	now = _base()
	now["settings"]["movement"] = _579d65c842
	now["at_anchor"] = false
	text += _text(_b0a598e4d5(now))
	now["settings"]["switches"] = _c0c80513ef & ~ _becdda78a3
	text += _text(_b0a598e4d5(now))
	now = _base()
	now["settings"]["movement"] = _d27405b20a
	now["attack_target"] = 10042
	now["plain_place"] = _251ac4a26d
	text += _text(_b0a598e4d5(now))
	now["settings"]["switches"] = _c0c80513ef
	now["attack_place"][0] = _251ac4a26d
	text += _text(_b0a598e4d5(now))
	now = _base()
	now["settings"]["movement"] = _d27405b20a
	now["at_anchor"] = false
	text += _text(_b0a598e4d5(now))
	now["settings"]["switches"] = _c0c80513ef & ~ _becdda78a3
	text += _text(_b0a598e4d5(now))

	now = _base()
	now["at_anchor"] = false
	now["settings"]["switches"] = _c0c80513ef & ~ _becdda78a3
	text += _text(_b0a598e4d5(now))
	return text
