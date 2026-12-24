class_name KoGenieRules
extends RefCounted


















const MIN_LEVEL: = 10
const FIRST_JOB_CLASS_DIGIT: = 5

const SECONDS_PER_POINT: = 60


const HAMMER_PERCENT: = 20


const SPIRIT_ITEM: = 910110000
const SPIRIT_SKILL: = 500090
const HAMMER_ITEM: = 910111000


const START_OK: = 0
const START_LEVEL: = 1
const START_JOB: = 2
const START_DEAD: = 3
const START_BUSY: = 4
const START_ZONE: = 5

const START_RUNNING: = 7

const START_PREMIUM: = 8


const START_NOT_PREMIUM_CHAR: = 9


const STOP_NONE: = 0
const STOP_PLAYER: = 1
const STOP_DEAD: = 2
const STOP_ZONE: = 3
const STOP_BUSY: = 4


const STOP_TOWN: = 6

const STOP_HIDDEN: = 7

const STOP_PREMIUM: = 8





static func potion_count(in_bag: int, stackable: bool) -> int:
	if in_bag <= 0:
		return 0
	return in_bag if stackable else POTION_MIN_MAX + 1

static func has_first_job(character_class: int) -> bool:
	return character_class % 100 >= FIRST_JOB_CLASS_DIGIT



static func allowed_in_zone(zone: int) -> bool:
	if zone >= 101 and zone <= 111:
		return false
	return zone != 201 and zone != 48 and not KoForgottenTempleShared.is_temple_zone(zone) and zone != 30


static func start_refusal_of(running: bool, level: int, character_class: int, dead: bool, busy: bool, 
		zone: int) -> int:
	if running:
		return START_RUNNING
	if level < MIN_LEVEL:
		return START_LEVEL
	if not has_first_job(character_class):
		return START_JOB
	if dead:
		return START_DEAD
	if busy:
		return START_BUSY
	if not allowed_in_zone(zone):
		return START_ZONE
	return START_OK


static func is_entitled(level: int, character_class: int) -> bool:
	return level >= MIN_LEVEL and has_first_job(character_class)


static func points_shown(seconds_left: int) -> int:
	if seconds_left <= 0:
		return 0
	return (seconds_left + SECONDS_PER_POINT - 1) / SECONDS_PER_POINT




static func hammer_repairs(running: bool, ticked: bool, durability: int, max_durability: int, 
		has_hammer: bool) -> bool:
	return running and ticked and has_hammer and max_durability > 0 and durability < max_durability\
	and durability * 100 <= max_durability * HAMMER_PERCENT







const ATTACK_SLOTS: = 6
const RECOVER_SLOTS: = 4
const SUPPORT_SLOTS: = 12

const TARGET_SLOTS: = 12
const TARGET_NAME_BYTES: = 32
const SETTINGS_VERSION: = 2
const SETTINGS_BYTES: = 108 + TARGET_SLOTS * TARGET_NAME_BYTES

const SWITCH_ATTACK: = 1
const SWITCH_RECOVERY: = 2
const SWITCH_HP_POTION: = 4
const SWITCH_MP_POTION: = 8
const SWITCH_SUPPORT: = 16

const SWITCH_TARGETS: = 32


const SWITCH_SKILLS_ONLY: = 64
const SWITCH_ALL: = 127

const OTHER_HP_POTIONS: = 1
const OTHER_MP_POTIONS: = 2
const OTHER_ARROWS: = 4
const OTHER_PARTY_BROKEN: = 8
const OTHER_ONLY_SURVIVOR: = 16
const OTHER_WEAPON_BROKEN: = 32
const OTHER_HAMMER: = 64

const OTHER_ALL: = 127

const PERCENT_MAX: = 100
const RANGE_MIN: = 10
const RANGE_MAX: = 100
const POTION_MIN_MAX: = 99
const SUPPORT_PARTY_MASK: = (1 << SUPPORT_SLOTS) - 1

const DEFAULT_RECOVER_PERCENT: = 60
const DEFAULT_HP_PERCENT: = 30
const DEFAULT_MP_PERCENT: = 80
const DEFAULT_ATTACK_RANGE: = 50
const DEFAULT_ACTIVITY_RANGE: = 10
const DEFAULT_POTION_MIN: = 10




const MOVEMENT_FREE: = 0
const MOVEMENT_STAY: = 1
const MOVEMENT_FOLLOW: = 2

const MOVEMENT_BITS: = 2
const MOVEMENT_MASK: = (1 << MOVEMENT_BITS) - 1

const MOVEMENT_SHIFT: = SUPPORT_SLOTS


static func movement_of(value: int) -> int:
	return value if value == MOVEMENT_STAY or value == MOVEMENT_FOLLOW else MOVEMENT_FREE


static func walks(movement: int) -> bool:
	return movement != MOVEMENT_STAY





static func returns_to_place(attack_on: bool, movement: int) -> bool:
	return walks(movement) and (attack_on or movement == MOVEMENT_FOLLOW)



static func holds_place(running: bool, movement: int) -> bool:
	return running and movement == MOVEMENT_STAY



static func movement_after(current: int, which: int, on: bool) -> int:
	if on:
		return which
	return MOVEMENT_FREE if current == which else current

static func _filled(count: int, value: Variant) -> Array:
	var list: = []
	list.resize(count)
	list.fill(value)
	return list



static func default_settings() -> Dictionary:
	return {
		"switches": 0, "others": 0, 
		"recover_percent": DEFAULT_RECOVER_PERCENT, 
		"hp_potion_percent": DEFAULT_HP_PERCENT, "mp_potion_percent": DEFAULT_MP_PERCENT, 
		"attack_range": DEFAULT_ATTACK_RANGE, "activity_range": DEFAULT_ACTIVITY_RANGE, 
		"hp_potion_min": DEFAULT_POTION_MIN, "mp_potion_min": DEFAULT_POTION_MIN, 
		"support_party": 0, "movement": MOVEMENT_FREE, 
		"attack": _filled(ATTACK_SLOTS, 0), "recover": _filled(RECOVER_SLOTS, 0), 
		"support": _filled(SUPPORT_SLOTS, 0), 
		"hp_potion": 0, "mp_potion": 0, 
		"targets": _filled(TARGET_SLOTS, ""), 
	}








static func clean_target_name(name: String) -> String:
	var kept: = ""
	for index in range(name.length()):
		var code: = name.unicode_at(index)
		if code == 0:
			break
		if code < 32 or code > 126 or (code == 32 and kept.is_empty()):
			continue
		if kept.length() < TARGET_NAME_BYTES - 1:
			kept += char(code)
	while kept.ends_with(" "):
		kept = kept.left(kept.length() - 1)
	return kept


static func same_target_name(first: String, second: String) -> bool:
	return first.to_lower() == second.to_lower()


static func target_index(settings: Dictionary, name: String) -> int:
	var clean: = clean_target_name(name)
	if clean.is_empty():
		return -1
	var targets: Array = settings["targets"]
	for index in range(TARGET_SLOTS):
		if not String(targets[index]).is_empty() and same_target_name(String(targets[index]), clean):
			return index
	return -1

static func target_count(settings: Dictionary) -> int:
	var count: = 0
	for name: String in settings["targets"]:
		if not name.is_empty():
			count += 1
	return count


static func sanitize_targets(settings: Dictionary) -> void :
	var kept: = []
	var targets: Array = settings["targets"]
	for index in range(mini(targets.size(), TARGET_SLOTS)):
		var clean: = clean_target_name(String(targets[index]))
		if clean.is_empty():
			continue
		var twice: = false
		for other: String in kept:
			if same_target_name(other, clean):
				twice = true
				break
		if not twice:
			kept.append(clean)
	while kept.size() < TARGET_SLOTS:
		kept.append("")
	settings["targets"] = kept


const TOGGLE_NOTHING: = 0
const TOGGLE_ADDED: = 1
const TOGGLE_REMOVED: = 2
const TOGGLE_FULL: = 3


static func toggle_target(settings: Dictionary, name: String) -> int:
	var clean: = clean_target_name(name)
	if clean.is_empty():
		return TOGGLE_NOTHING

	sanitize_targets(settings)
	var index: = target_index(settings, clean)
	if index >= 0:
		settings["targets"][index] = ""
		sanitize_targets(settings)
		return TOGGLE_REMOVED

	var count: = target_count(settings)
	if count >= TARGET_SLOTS:
		return TOGGLE_FULL
	settings["targets"][count] = clean
	return TOGGLE_ADDED


static func sanitize(settings: Dictionary) -> void :
	settings["switches"] = int(settings["switches"]) & SWITCH_ALL
	settings["others"] = int(settings["others"]) & OTHER_ALL
	settings["recover_percent"] = clampi(int(settings["recover_percent"]), 0, PERCENT_MAX)
	settings["hp_potion_percent"] = clampi(int(settings["hp_potion_percent"]), 0, PERCENT_MAX)
	settings["mp_potion_percent"] = clampi(int(settings["mp_potion_percent"]), 0, PERCENT_MAX)
	settings["attack_range"] = clampi(int(settings["attack_range"]), RANGE_MIN, RANGE_MAX)
	settings["activity_range"] = clampi(int(settings["activity_range"]), RANGE_MIN, RANGE_MAX)
	settings["hp_potion_min"] = clampi(int(settings["hp_potion_min"]), 0, POTION_MIN_MAX)
	settings["mp_potion_min"] = clampi(int(settings["mp_potion_min"]), 0, POTION_MIN_MAX)
	settings["support_party"] = int(settings["support_party"]) & SUPPORT_PARTY_MASK
	settings["movement"] = movement_of(int(settings["movement"]))
	sanitize_targets(settings)




static func encode(settings: Dictionary) -> PackedByteArray:
	var out: = PackedByteArray()
	out.resize(SETTINGS_BYTES)
	out[0] = SETTINGS_VERSION
	out[1] = int(settings["switches"]) & 255
	out[2] = int(settings["others"]) & 255
	out[3] = int(settings["recover_percent"]) & 255
	out[4] = int(settings["hp_potion_percent"]) & 255
	out[5] = int(settings["mp_potion_percent"]) & 255
	out[6] = int(settings["attack_range"]) & 255
	out[7] = int(settings["activity_range"]) & 255
	out[8] = int(settings["hp_potion_min"]) & 255
	out[9] = int(settings["mp_potion_min"]) & 255
	out.encode_u16(10, (int(settings["support_party"]) & SUPPORT_PARTY_MASK)
		| (int(settings["movement"]) << MOVEMENT_SHIFT))

	var at: = 12
	for group: String in ["attack", "recover", "support"]:
		for id: int in settings[group]:
			out.encode_u32(at, id)
			at += 4
	out.encode_u32(at, int(settings["hp_potion"]))
	out.encode_u32(at + 4, int(settings["mp_potion"]))
	at += 8

	for name: String in settings["targets"]:
		var letters: = clean_target_name(name).to_ascii_buffer()
		for index in range(letters.size()):
			out[at + index] = letters[index]
		at += TARGET_NAME_BYTES
	return out



static func decode(block: PackedByteArray) -> Array:
	var settings: = default_settings()
	if block.size() != SETTINGS_BYTES or block[0] != SETTINGS_VERSION:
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
	settings["support_party"] = word & SUPPORT_PARTY_MASK
	settings["movement"] = (word >> MOVEMENT_SHIFT) & MOVEMENT_MASK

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
	for slot in range(TARGET_SLOTS):
		var name: = ""
		for index in range(TARGET_NAME_BYTES):
			var code: = block[at + index]
			if code == 0:
				break
			name += char(code)
		targets[slot] = name
		at += TARGET_NAME_BYTES

	sanitize(settings)
	return [true, settings]


const SLOT_ATTACK: = 0
const SLOT_RECOVER: = 1
const SLOT_SUPPORT: = 2
const SLOT_HP_POTION: = 3
const SLOT_MP_POTION: = 4

const MORAL_SELF: = 1
const MORAL_FRIEND_ME: = 2
const MORAL_FRIEND_ONLY: = 3
const MORAL_PARTY: = 4
const MORAL_PARTY_ALL: = 6
const MORAL_ENEMY: = 7






const BUFF_MAX_HP: = 1
const BUFF_AC: = 2
const BUFF_ATTACK: = 4
const BUFF_SPEED: = 6
const BUFF_ABILITY: = 7
const BUFF_EXPERIENCE: = 11
const BUFF_WEAPON_DAMAGE: = 13
const BUFF_WEAPON_AC: = 14

static func is_support_scroll_buff(buff_type: int) -> bool:
	return buff_type == BUFF_MAX_HP or buff_type == BUFF_AC or buff_type == BUFF_ATTACK\
	or buff_type == BUFF_SPEED or buff_type == BUFF_ABILITY or buff_type == BUFF_EXPERIENCE\
	or buff_type == BUFF_WEAPON_DAMAGE or buff_type == BUFF_WEAPON_AC



static func party_tick_applies(moral: int) -> bool:
	return moral != MORAL_SELF and moral != MORAL_PARTY_ALL



static func support_effect_held(effect_on: bool, scroll_suspended: bool) -> bool:
	return effect_on or scroll_suspended




static func skill_gives_health(item_skill: bool, recovery_item: bool, direct_type: int, first_amount: int, 
		lasting_amount: int) -> bool:
	if direct_type != 1:
		return false
	return recovery_item if item_skill else (first_amount > 0 or lasting_amount > 0)



static func skill_costs_health(health_needed: int) -> bool:
	return health_needed > 0



static func recover_candidate(moral: int, is_self: bool) -> bool:
	return moral != MORAL_FRIEND_ONLY if is_self else moral != MORAL_SELF


static func percent_of(value: int, maximum: int) -> int:
	return PERCENT_MAX if maximum <= 0 else clampi(value * 100 / maximum, 0, PERCENT_MAX)




static func needs_filling(value: int, maximum: int, set_percent: int) -> bool:
	return value < maximum and percent_of(value, maximum) <= set_percent


static func needs_recovery(health: int, max_health: int, recover_percent: int) -> bool:
	return needs_filling(health, max_health, recover_percent)



static func is_group_recover(moral: int) -> bool:
	return moral == MORAL_PARTY_ALL








static func slot_accepts(kind: int, item_skill: bool, type1: int, type2: int, moral: int, 
		heals_health: bool, restores_mana: bool, costs_health: bool, buff_type: int) -> bool:
	var friendly: = moral == MORAL_SELF or moral == MORAL_FRIEND_ME or moral == MORAL_FRIEND_ONLY\
	or moral == MORAL_PARTY
	match kind:
		SLOT_ATTACK:
			return not item_skill and moral == MORAL_ENEMY
		SLOT_RECOVER:
			return not item_skill and (friendly or is_group_recover(moral)) and type1 == 3 and heals_health\
			and not costs_health
		SLOT_SUPPORT:
			if item_skill:
				return moral == MORAL_SELF and (type1 == 4 or type2 == 4) and is_support_scroll_buff(buff_type)
			return (friendly or moral == MORAL_PARTY_ALL) and (type1 == 4 or type2 == 4)
		SLOT_HP_POTION:
			return item_skill and heals_health
		SLOT_MP_POTION:
			return item_skill and restores_mana
	return false












const SLOT_KEYS: = ["attack", "recover", "support", "hp_potion", "mp_potion"]




static func class_may_cast(need_skill: int, character_class: int) -> bool:
	return need_skill == 0 or KoSkillRules.class_owns_skill(need_skill, character_class)



static func fit_slots_to_class(settings: Dictionary, character_class: int, need_skill_of: Callable) -> bool:
	var changed: = false
	for key: String in SLOT_KEYS:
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


const BRAIN_SECONDS: = 0.25
const MANUAL_PAUSE_SECONDS: = 3.0

const STUCK_SECONDS: = 3.0
const BLACKLIST_SECONDS: = 30.0



const BLOCKED_SECONDS: = 1.0

const WALK_PROGRESS: = 0.5

const WALK_NONE: = -1
const WALK_TO_ANCHOR: = -2
const RETRY_SECONDS: = 1.0

const PENDING_SECONDS: = 1.5

const TARGET_LIST_SECONDS: = 1.0

const LOCK_MOMENT_SECONDS: = BRAIN_SECONDS
const ANCHOR_REACH: = 2.0
const MARK_TURN_SECONDS: = 2.0




const SKILL_NO: = 0
const SKILL_SOON: = 1
const SKILL_READY: = 2



static func skill_state_of(usable: bool, wait_seconds: float) -> int:
	if not usable:
		return SKILL_NO
	if wait_seconds <= 0.0:
		return SKILL_READY
	return SKILL_SOON if wait_seconds <= PENDING_SECONDS else SKILL_NO








static func recover_state_of(state: int, answer_awaited: bool) -> int:
	return SKILL_SOON if answer_awaited and state == SKILL_READY else state













const GROUP_RECOVER_MIN: = 2


const GROUP_RECOVER_EDGE: = 1.0



static func group_recover_reaches(distance: float, radius: int) -> bool:
	return radius <= 0 or distance <= float(radius) - GROUP_RECOVER_EDGE


static func group_recover_wanted(needy_in_radius: int) -> bool:
	return needy_in_radius >= GROUP_RECOVER_MIN


const RECOVER_SINGLE: = 0
const RECOVER_GROUP: = 1
const RECOVER_GROUP_FALLBACK: = 2

static func recover_use_of(group_skill: bool, needy_in_radius: int) -> int:
	if not group_skill:
		return RECOVER_SINGLE
	return RECOVER_GROUP if group_recover_wanted(needy_in_radius) else RECOVER_GROUP_FALLBACK








static func look_at_group_recover(bodies: Array, radius: int, recover_percent: int, caster_state: int, 
		caster_id: int) -> Array:
	var needy: = 0
	var awaited: = false
	for body: Array in bodies:
		if not bool(body[3]) or not group_recover_reaches(float(body[2]), radius)\
		or not needs_recovery(int(body[0]), int(body[1]), recover_percent):
			continue
		needy += 1
		awaited = awaited or bool(body[4])
	var use: = recover_use_of(true, needy)
	if needy == 0:
		return [-1, false, use, 0]
	var state: = recover_state_of(caster_state, awaited)
	if state == SKILL_READY:
		return [caster_id, false, use, needy]
	return [-1, state == SKILL_SOON, use, needy]













static func is_group_support(moral: int) -> bool:
	return moral == MORAL_PARTY_ALL




static func group_support_reaches(caught: bool, distance: float, radius: int) -> bool:
	return caught and group_recover_reaches(distance, radius)





static func support_cast_target(moral: int, target: int) -> int:
	return -1 if is_group_support(moral) else target















static func opens_transform_pick(skill_id: int, opener_item: int) -> bool:
	return KoTransformRules.is_opener(skill_id) and opener_item == KoTransformRules.ITEM_SCROLL




static func is_transform_slot(skill_id: int, listed_opener: int) -> bool:
	return KoTransformRules.is_disguise_family(skill_id) and not KoTransformRules.is_opener(skill_id)\
	and listed_opener == KoTransformRules.ITEM_SCROLL and not KoTransformRules.is_withdrawn_monster(skill_id)




static func transform_slot_unfit_text(level: int, need_level: int, class_allowed: bool) -> int:
	return KoTransformRules.TEXT_LEVEL if level < need_level else KoTransformRules.TEXT_CLASS if not class_allowed else 0

static func transform_slot_fits(level: int, need_level: int, class_allowed: bool) -> bool:
	return transform_slot_unfit_text(level, need_level, class_allowed) == 0




static func transform_slot_ready(transformed: bool, waiting: bool, scrolls: int, zone_allowed: bool, fits: bool) -> bool:
	return not transformed and not waiting and scrolls > 0 and zone_allowed and fits


const PLACE_FINE: = 0
const PLACE_OUT_OF_REACH: = 1
const PLACE_OUT_OF_SIGHT: = 2







static func place_of(at_target: int, without_target: int, in_reach: bool) -> int:
	if at_target != SKILL_NO or without_target == SKILL_NO:
		return PLACE_FINE
	return PLACE_OUT_OF_SIGHT if in_reach else PLACE_OUT_OF_REACH




static func plain_place_of(shot: bool, shot_place: int, attackable: bool) -> int:
	if shot:
		return shot_place
	return PLACE_FINE if attackable else PLACE_OUT_OF_REACH


const TOWN_NONE: = 0
const TOWN_HP_POTIONS: = 1
const TOWN_MP_POTIONS: = 2
const TOWN_ARROWS: = 3
const TOWN_PARTY_BROKEN: = 4
const TOWN_ONLY_SURVIVOR: = 5
const TOWN_WEAPON_BROKEN: = 6


const ACT_NOTHING: = 0
const ACT_WAIT: = 1
const ACT_TOWN: = 2

const ACT_HP_POTION: = 4
const ACT_MP_POTION: = 5
const ACT_RECOVER: = 6
const ACT_SUPPORT: = 7
const ACT_ATTACK_SKILL: = 8
const ACT_ATTACK: = 9
const ACT_GO_BACK: = 10


const ACT_AWAIT_SKILL: = 11

const ACT_APPROACH: = 12

const ACT_BLOCKED: = 13


const ACT_STAND: = 14













static func empty_snapshot() -> Dictionary:
	return {
		"settings": default_settings(), 
		"running": false, "dead": false, "held": false, "manual": false, "casting": false, 
		"health": 100, "max_health": 100, "mana": 100, "max_mana": 100, 
		"hp_potions": 0, "mp_potions": 0, 
		"out_of_arrows": false, "party_broken": false, "only_survivor": false, "weapon_broken": false, 
		"hp_potion_ready": false, "mp_potion_ready": false, 
		"recover_target": _filled(RECOVER_SLOTS, -1), "recover_pending": false, 
		"recover_use": _filled(RECOVER_SLOTS, RECOVER_SINGLE), 
		"support_target": _filled(SUPPORT_SLOTS, -1), "support_pending": false, 
		"attack_target": -1, "attack_state": _filled(ATTACK_SLOTS, SKILL_NO), 
		"plain_attack_in_the_way": false, 
		"attack_place": _filled(ATTACK_SLOTS, PLACE_FINE), "plain_place": PLACE_FINE, 
		"at_anchor": true, "can_go_home": true, 
		"since_attack_skill": -1.0, 
	}




static func health_lets_go_home(health: int, max_health: int) -> bool:
	return health > 0 and health * 2 >= max_health




static func target_wanted(filter_on: bool, listed: bool, attacks_us: bool) -> bool:
	return not filter_on or listed or attacks_us











const ATTACKER_SECONDS: = 5.0


const ANSWER_EXTRA: = 20.0



static func attacks_us(seconds_since_hit: float) -> bool:
	return seconds_since_hit >= 0.0 and seconds_since_hit <= ATTACKER_SECONDS




static func reaches_from_here(skills_only: bool, plain_reaches: bool, skill_reaches: bool) -> bool:
	return ( not skills_only and plain_reaches) or skill_reaches










static func is_quarry(monster_family: bool, boss: bool) -> bool:
	return monster_family and not boss







static func is_attack_candidate(monster: bool, alive: bool, hostile: bool, distance: float, 
		distance_from_anchor: float, attack_range: int, activity_range: int, reach: float, 
		given_up: bool, wanted: bool, attacks_us: bool, walks: bool, reaches_from_here: bool) -> bool:
	if not monster or not alive or not hostile:
		return false
	if not walks and not reaches_from_here:
		return false
	if attacks_us:
		return distance_from_anchor <= float(activity_range) + reach + ANSWER_EXTRA
	return wanted and not given_up\
	and distance <= float(attack_range) and distance_from_anchor <= float(activity_range) + reach






static func weapon_broken(hands: Array) -> bool:
	for hand: Array in hands:
		if GameData.is_weapon_class(int(hand[0])) and int(hand[1]) <= 0:
			return true
	return false


static func town_reason_of(now: Dictionary) -> int:
	var settings: Dictionary = now["settings"]
	var others: = int(settings["others"])
	if (others & OTHER_HP_POTIONS) != 0 and int(settings["hp_potion"]) != 0\
	and int(now["hp_potions"]) < int(settings["hp_potion_min"]):
		return TOWN_HP_POTIONS
	if (others & OTHER_MP_POTIONS) != 0 and int(settings["mp_potion"]) != 0\
	and int(now["mp_potions"]) < int(settings["mp_potion_min"]):
		return TOWN_MP_POTIONS
	if (others & OTHER_ARROWS) != 0 and now["out_of_arrows"]:
		return TOWN_ARROWS
	if (others & OTHER_PARTY_BROKEN) != 0 and now["party_broken"]:
		return TOWN_PARTY_BROKEN
	if (others & OTHER_ONLY_SURVIVOR) != 0 and now["only_survivor"]:
		return TOWN_ONLY_SURVIVOR
	if (others & OTHER_WEAPON_BROKEN) != 0 and now["weapon_broken"]:
		return TOWN_WEAPON_BROKEN
	return TOWN_NONE



static func recover_slot_of(now: Dictionary, use: int) -> int:
	var settings: Dictionary = now["settings"]
	for slot in range(RECOVER_SLOTS):
		if int(settings["recover"][slot]) != 0 and int(now["recover_use"][slot]) == use\
		and int(now["recover_target"][slot]) >= 0:
			return slot
	return -1















const ATTACK_SKILL_SECONDS: = 1.0



static func attack_skill_due(since_attack_skill: float) -> bool:
	return since_attack_skill < 0.0 or since_attack_skill >= ATTACK_SKILL_SECONDS




















static func plain_attack_in_the_way(shot: bool, attackable: bool, walking: bool, awaited_skill_reads: bool) -> bool:
	return shot or ( not attackable and (awaited_skill_reads or not walking))















static func decide(now: Dictionary) -> Array:
	if not now["running"] or now["dead"] or now["held"] or now["manual"]:
		return [ACT_WAIT, -1, -1]

	var settings: Dictionary = now["settings"]
	var switches: = int(settings["switches"])
	var others: = int(settings["others"])
	var walking: = walks(int(settings["movement"]))

	var reason: = town_reason_of(now)
	if reason != TOWN_NONE and now["can_go_home"]:
		return [ACT_TOWN, reason, -1]

	if (switches & SWITCH_HP_POTION) != 0 and now["hp_potion_ready"]\
	and needs_filling(int(now["health"]), int(now["max_health"]), int(settings["hp_potion_percent"])):
		return [ACT_HP_POTION, -1, -1]

	if (switches & SWITCH_MP_POTION) != 0 and now["mp_potion_ready"]\
	and needs_filling(int(now["mana"]), int(now["max_mana"]), int(settings["mp_potion_percent"])):
		return [ACT_MP_POTION, -1, -1]

	if now["casting"]:
		return [ACT_WAIT, -1, -1]




	if (switches & SWITCH_RECOVERY) != 0:
		var slot: = recover_slot_of(now, RECOVER_GROUP)
		if slot < 0:
			slot = recover_slot_of(now, RECOVER_SINGLE)
		if slot >= 0:
			return [ACT_RECOVER, slot, int(now["recover_target"][slot])]
		if now["recover_pending"]:
			return [ACT_AWAIT_SKILL, -1, -1]
		slot = recover_slot_of(now, RECOVER_GROUP_FALLBACK)
		if slot >= 0:
			return [ACT_RECOVER, slot, int(now["recover_target"][slot])]

	if (switches & SWITCH_SUPPORT) != 0:
		for slot in range(SUPPORT_SLOTS):
			if int(settings["support"][slot]) != 0 and int(now["support_target"][slot]) >= 0:
				return [ACT_SUPPORT, slot, int(now["support_target"][slot])]
		if now["support_pending"]:
			return [ACT_AWAIT_SKILL, -1, -1]

	if (switches & SWITCH_ATTACK) != 0:
		var target: = int(now["attack_target"])
		if target >= 0:

			var due: = attack_skill_due(float(now["since_attack_skill"]))
			var soon: = false
			for slot in range(ATTACK_SLOTS):
				if int(settings["attack"][slot]) == 0:
					continue
				if int(now["attack_state"][slot]) == SKILL_READY and due:
					return [ACT_ATTACK_SKILL, slot, target]
				soon = soon or int(now["attack_state"][slot]) != SKILL_NO
			var skills_only: = (switches & SWITCH_SKILLS_ONLY) != 0
			if soon and (now["plain_attack_in_the_way"] or skills_only):
				return [ACT_AWAIT_SKILL, -1, target]


			if not skills_only:
				var plain_place: = int(now["plain_place"])
				var blocked: = plain_place == PLACE_OUT_OF_SIGHT or ( not walking and plain_place == PLACE_OUT_OF_REACH)
				return [ACT_BLOCKED if blocked else ACT_ATTACK, -1, target]



			var out_of_reach: = false
			for slot in range(ATTACK_SLOTS):
				if int(settings["attack"][slot]) == 0:
					continue
				if int(now["attack_place"][slot]) == PLACE_OUT_OF_SIGHT:
					return [ACT_BLOCKED, -1, target]
				out_of_reach = out_of_reach or int(now["attack_place"][slot]) == PLACE_OUT_OF_REACH
			if out_of_reach:
				return [ACT_APPROACH if walking else ACT_BLOCKED, -1, target]
			return [ACT_AWAIT_SKILL, -1, target]



	if not walking:
		return [ACT_STAND, -1, -1]
	if not now["at_anchor"] and returns_to_place((switches & SWITCH_ATTACK) != 0, int(settings["movement"])):
		return [ACT_GO_BACK, -1, -1]

	return [ACT_NOTHING, -1, -1]



static func refusal_counts(failed_reading: bool, own_echo_awaited: bool) -> bool:
	return not (failed_reading and own_echo_awaited)




static func mana_refusal(failed_reading: bool, mana_left: int, mana_cost: int) -> bool:
	return failed_reading and mana_cost > 0 and mana_left < mana_cost



static func refused_skill_wait(refusals_in_a_row: int) -> float:
	var wait: = RETRY_SECONDS
	for _i in range(1, refusals_in_a_row):
		if wait >= BLACKLIST_SECONDS:
			break
		wait *= 2.0
	return minf(wait, BLACKLIST_SECONDS)




const SUPPORT_SENT: = 0
const SUPPORT_BROKEN: = 1
const SUPPORT_LANDED: = 2
const SUPPORT_ALREADY_HELD: = 3
const SUPPORT_HEAL_HELD: = 4


const SUPPORT_ANSWER_SECONDS: = 3.0









static func support_wait_after(answer: int, cast_seconds: float, effect_seconds: float) -> float:
	match answer:
		SUPPORT_SENT:
			return cast_seconds + SUPPORT_ANSWER_SECONDS
		SUPPORT_LANDED, SUPPORT_HEAL_HELD:
			return effect_seconds
		SUPPORT_ALREADY_HELD:

			return BLACKLIST_SECONDS
	return 0.0



const TRANSFORM_ANSWER_SECONDS: = SUPPORT_ANSWER_SECONDS

const TRANSFORM_REFUSED_SECONDS: = 60.0












static func no_walk() -> Dictionary:
	return {"what": WALK_NONE, "best": 0.0, "seconds": 0.0}


static func is_walk(act: int) -> bool:
	return act == ACT_ATTACK or act == ACT_APPROACH or act == ACT_GO_BACK


static func walk_after(walk: Dictionary, act: int) -> Dictionary:
	return walk if is_walk(act) else no_walk()




static func walk_stuck(walk: Dictionary, what: int, distance: float) -> bool:
	if int(walk["what"]) != what or distance < float(walk["best"]) - WALK_PROGRESS:
		walk["what"] = what
		walk["best"] = distance
		walk["seconds"] = 0.0
		return false
	walk["seconds"] = float(walk["seconds"]) + BRAIN_SECONDS
	return float(walk["seconds"]) > STUCK_SECONDS




static func walk_after_place_shift(walk: Dictionary, shift_metres: float) -> Dictionary:
	if int(walk["what"]) != WALK_TO_ANCHOR:
		return walk
	return {"what": WALK_TO_ANCHOR, "best": float(walk["best"]) + shift_metres, "seconds": float(walk["seconds"])}






static func walks_elsewhere(walking: bool, move_target_id: int, to_anchor_point: bool) -> bool:
	return walking and (move_target_id >= 0 or not to_anchor_point)



static func walk_before_go_back(walk: Dictionary, elsewhere: bool) -> Dictionary:
	return no_walk() if elsewhere else walk








static func stuck_walk_stops(movement: int) -> bool:
	return movement != MOVEMENT_FOLLOW


const PLACE_SHIFT_RANGES: = 2





static func place_shift_allowed(from_start: float, activity_range: int) -> bool:
	return from_start <= float(PLACE_SHIFT_RANGES * activity_range)








static func no_block() -> Dictionary:
	return {"what": WALK_NONE, "seconds": 0.0}



static func block_after(block: Dictionary, act: int) -> Dictionary:
	return block if act == ACT_BLOCKED else no_block()




static func block_lasts(block: Dictionary, what: int, attacks_us: bool) -> bool:
	if int(block["what"]) != what or attacks_us:
		block["what"] = what
		block["seconds"] = 0.0
		return false
	block["seconds"] = float(block["seconds"]) + BRAIN_SECONDS
	return float(block["seconds"]) > BLOCKED_SECONDS








const ANCHOR_KEPT: = 0
const ANCHOR_SELF: = 1
const ANCHOR_LEADER: = 2




static func anchor_source_of(movement: int, in_party: bool, is_leader: bool, leader_in_sight: bool) -> int:
	if movement == MOVEMENT_STAY:
		return ANCHOR_SELF
	if movement == MOVEMENT_FOLLOW and in_party and not is_leader and leader_in_sight:
		return ANCHOR_LEADER
	return ANCHOR_KEPT












const WARP_REANCHOR_METRES: = 10.0



static func reanchors_after_warp(jump_metres: float) -> bool:
	return jump_metres >= WARP_REANCHOR_METRES



static func mark_width_share(phase: float) -> float:
	var p: = phase - float(int(phase))
	return 1.0 - 4.0 * p if p < 0.5 else -3.0 + 4.0 * p









const WAIT_NONE: = 0
const WAIT_LOADING: = 1
const WAIT_STUNNED: = 2
const WAIT_TRADE: = 3
const WAIT_DIALOG: = 4
const WAIT_AIM: = 5
const WAIT_MANUAL: = 6
const WAIT_TOWN: = 7
const WAIT_GOING_BACK: = 8
const WAIT_OUT_OF_AREA: = 9
const WAIT_MP: = 10
const WAIT_SKILL: = 11
const WAIT_APPROACH: = 12
const WAIT_BLOCKED: = 13
const WAIT_OUT_OF_REACH: = 14
const WAIT_NO_TARGET: = 15


const WAIT_TEXTS: = {
	WAIT_LOADING: "Waiting: loading", 
	WAIT_STUNNED: "Waiting: stunned", 
	WAIT_TRADE: "Waiting: trade/stall", 
	WAIT_DIALOG: "Waiting: dialog", 
	WAIT_AIM: "Waiting: spell aim", 
	WAIT_MANUAL: "Paused: manual move", 
	WAIT_TOWN: "Going to town", 
	WAIT_GOING_BACK: "Returning to place", 
	WAIT_OUT_OF_AREA: "Too far from mob area", 
	WAIT_MP: "Waiting for MP", 
	WAIT_SKILL: "Waiting for skill", 
	WAIT_APPROACH: "Moving into range", 
	WAIT_BLOCKED: "Target blocked", 
	WAIT_OUT_OF_REACH: "Target out of reach", 
	WAIT_NO_TARGET: "No target nearby", 
}


const WAIT_SHOW_SECONDS: = 1.0


const OUT_OF_AREA_SECONDS: = 6.0



static func held_kind_of(loading: bool, stunned: bool, trading: bool, aiming: bool) -> int:
	if loading:
		return WAIT_LOADING
	if stunned:
		return WAIT_STUNNED
	if trading:
		return WAIT_TRADE
	if aiming:
		return WAIT_AIM
	return WAIT_DIALOG


static func out_of_area_recent(seconds_since_line: float) -> bool:
	return seconds_since_line >= 0.0 and seconds_since_line <= OUT_OF_AREA_SECONDS





static func wait_reason_of(action: Array, now: Dictionary, held_kind: int, out_of_area: bool, mana_short: bool) -> int:
	var act: = int(action[0])
	if not now["running"] or now["dead"]:
		return WAIT_NONE
	if act == ACT_WAIT:
		if now["held"]:
			return held_kind
		return WAIT_MANUAL if now["manual"] else WAIT_NONE
	if act == ACT_TOWN:
		return WAIT_TOWN
	if act == ACT_GO_BACK:
		return WAIT_GOING_BACK
	if out_of_area:
		return WAIT_OUT_OF_AREA
	var settings: Dictionary = now["settings"]
	match act:
		ACT_AWAIT_SKILL:
			return WAIT_MP if int(action[2]) >= 0 and mana_short and not _attack_skill_soon(now) else WAIT_SKILL
		ACT_APPROACH:
			return WAIT_APPROACH
		ACT_BLOCKED:
			return WAIT_BLOCKED if _target_out_of_sight(now) else WAIT_OUT_OF_REACH
		ACT_STAND, ACT_NOTHING:
			return WAIT_NO_TARGET if (int(settings["switches"]) & SWITCH_ATTACK) != 0 else WAIT_NONE
	return WAIT_NONE


static func _attack_skill_soon(now: Dictionary) -> bool:
	for slot in range(ATTACK_SLOTS):
		if int(now["settings"]["attack"][slot]) != 0 and int(now["attack_state"][slot]) != SKILL_NO:
			return true
	return false


static func _target_out_of_sight(now: Dictionary) -> bool:
	if (int(now["settings"]["switches"]) & SWITCH_SKILLS_ONLY) == 0:
		return int(now["plain_place"]) == PLACE_OUT_OF_SIGHT
	for slot in range(ATTACK_SLOTS):
		if int(now["settings"]["attack"][slot]) != 0 and int(now["attack_place"][slot]) == PLACE_OUT_OF_SIGHT:
			return true
	return false


static func wait_text(reason: int) -> String:
	return WAIT_TEXTS.get(reason, "")


static func no_wait() -> Dictionary:
	return {"shown": WAIT_NONE, "next": WAIT_NONE, "since": 0.0}



static func wait_shown_after(wait: Dictionary, reason: int, at: float) -> Dictionary:
	var after: = wait.duplicate()
	if reason != int(after["next"]):
		after["next"] = reason
		after["since"] = at
	if int(after["shown"]) != reason and at - float(after["since"]) >= WAIT_SHOW_SECONDS:
		after["shown"] = reason
	return after











const LOG_WAIT_SECONDS: = 30.0

const LOG_MIN_INTERVAL_SECONDS: = 60.0

const LOG_MAX_PER_SESSION: = 20

const LOG_MAX_SECONDS: = 86400

const LOG_PATH: = "diag/genie"
const LOG_WAIT: = "wait"
const LOG_STOP: = "stop"

const WAIT_KEYS: = {
	WAIT_NONE: "none", WAIT_LOADING: "loading", WAIT_STUNNED: "stunned", WAIT_TRADE: "trade", WAIT_DIALOG: "dialog", 
	WAIT_AIM: "aim", WAIT_MANUAL: "manual", WAIT_TOWN: "town", WAIT_GOING_BACK: "back", WAIT_OUT_OF_AREA: "area", 
	WAIT_MP: "mp", WAIT_SKILL: "skill", WAIT_APPROACH: "approach", WAIT_BLOCKED: "blocked", WAIT_OUT_OF_REACH: "reach", 
	WAIT_NO_TARGET: "notarget", 
}


static func no_wait_log() -> Dictionary:
	return {"reason": WAIT_NONE, "since": 0.0, "sent": 0, "last": -1.0}


static func log_allowed(record: Dictionary, at: float) -> bool:
	return int(record["sent"]) < LOG_MAX_PER_SESSION\
	and (float(record["last"]) < 0.0 or at - float(record["last"]) >= LOG_MIN_INTERVAL_SECONDS)


static func _log_sent(record: Dictionary, at: float) -> void :
	record["sent"] = int(record["sent"]) + 1
	record["last"] = at



static func wait_log_after(record: Dictionary, shown: int, at: float) -> Array:
	var after: = record.duplicate()
	if shown == int(after["reason"]):
		return [after, []]
	var ended: = int(after["reason"])
	var seconds: = at - float(after["since"])
	after["reason"] = shown
	after["since"] = at
	if ended == WAIT_NONE or seconds < LOG_WAIT_SECONDS or not log_allowed(after, at):
		return [after, []]
	_log_sent(after, at)
	return [after, [ended, seconds]]


static func stop_log(record: Dictionary, at: float) -> Array:
	var after: = record.duplicate()
	var reason: = int(after["reason"])
	var seconds: = at - float(after["since"]) if reason != WAIT_NONE else 0.0
	after["reason"] = WAIT_NONE
	after["since"] = at
	if not log_allowed(after, at):
		return [after, []]
	_log_sent(after, at)
	return [after, [reason, seconds]]


static func class_key_of(represent: int) -> String:
	if represent == GameData.REPRESENT_WARRIOR:
		return "warrior"
	if represent == GameData.REPRESENT_ROGUE:
		return "rogue"
	if represent == GameData.REPRESENT_WIZARD:
		return "mage"
	if represent == GameData.REPRESENT_PRIEST:
		return "priest"
	return "other"




static func wait_log_query(event: String, class_key: String, reason: int, seconds: float, stop_reason: int, zone: int, 
		version: String) -> String:
	var short: = version.left(8).to_lower()
	var hex: = short.length() == 8
	for ch in short:
		hex = hex and ((ch >= "0" and ch <= "9") or (ch >= "a" and ch <= "f"))
	return "e=%s&c=%s&w=%s&s=%d&t=%d&z=%d&v=%s" % [
		LOG_STOP if event == LOG_STOP else LOG_WAIT, 
		class_key if class_key in ["warrior", "rogue", "mage", "priest"] else "other", 
		WAIT_KEYS.get(reason, "none"), 
		clampi(roundi(seconds), 0, LOG_MAX_SECONDS), 
		clampi(stop_reason, 0, 255) if event == LOG_STOP else 0, 
		clampi(zone, 0, 9999), 
		short if hex else "-"]



static func wait_log_table() -> String:
	var text: = ""
	var record: = no_wait_log()
	var step: = wait_log_after(record, WAIT_MP, 10.0)
	record = step[0]
	text += str(step[1]) + ","
	step = wait_log_after(record, WAIT_NONE, 39.0)
	record = step[0]
	text += str(step[1]) + ","
	step = wait_log_after(record, WAIT_MP, 40.0)
	record = step[0]
	step = wait_log_after(record, WAIT_SKILL, 70.0)
	record = step[0]
	text += str(step[1]) + ","

	step = wait_log_after(record, WAIT_NONE, 100.0)
	record = step[0]
	text += str(step[1]) + ","
	step = wait_log_after(record, WAIT_AIM, 100.0)
	record = step[0]
	step = wait_log_after(record, WAIT_NONE, 130.0)
	record = step[0]
	text += str(step[1]) + ","
	text += "|"
	step = wait_log_after(record, WAIT_OUT_OF_AREA, 150.0)
	record = step[0]
	step = stop_log(record, 195.0)
	record = step[0]
	text += str(step[1]) + "," + str(int(record["reason"])) + ","
	step = stop_log(record, 300.0)
	text += str(step[1]) + ","
	text += "|"
	record = no_wait_log()
	var sent: = 0
	for index in range(LOG_MAX_PER_SESSION + 5):
		step = stop_log(record, 100.0 * index)
		record = step[0]
		sent += 0 if (step[1] as Array).is_empty() else 1
	text += str(sent)
	text += "|"
	text += wait_log_query(LOG_WAIT, class_key_of(GameData.REPRESENT_WIZARD), WAIT_MP, 45.4, STOP_DEAD, 21, "AB12cd34ef") + ";"
	text += wait_log_query(LOG_STOP, "Ali Veli", 99, -5.0, STOP_PLAYER, 72, "x")
	return text



static func wait_table() -> String:
	var text: = ""
	var now: = _base()
	now["running"] = false
	text += "%d," % wait_reason_of(decide(now), now, WAIT_NONE, true, true)
	now = _base()
	now["held"] = true
	text += "%d," % wait_reason_of(decide(now), now, WAIT_STUNNED, true, false)
	now = _base()
	now["manual"] = true
	text += "%d," % wait_reason_of(decide(now), now, WAIT_NONE, true, false)
	now = _base()
	now["casting"] = true
	text += "%d," % wait_reason_of(decide(now), now, WAIT_NONE, true, true)
	now = _base()
	now["dead"] = true
	text += "%d," % wait_reason_of(decide(now), now, WAIT_NONE, false, false)

	now = _base()
	now["hp_potions"] = 0
	text += "%d," % wait_reason_of(decide(now), now, WAIT_NONE, true, false)
	now = _base()
	now["at_anchor"] = false
	text += "%d," % wait_reason_of(decide(now), now, WAIT_NONE, true, false)

	now = _base()
	now["attack_target"] = 10042
	text += "%d," % wait_reason_of(decide(now), now, WAIT_NONE, true, false)
	text += "%d," % wait_reason_of(decide(now), now, WAIT_NONE, false, false)

	now = _base()
	now["settings"]["switches"] = SWITCH_ALL
	now["attack_target"] = 10042
	text += "%d," % wait_reason_of(decide(now), now, WAIT_NONE, false, true)
	text += "%d," % wait_reason_of(decide(now), now, WAIT_NONE, false, false)
	now["attack_state"][1] = SKILL_SOON
	text += "%d," % wait_reason_of(decide(now), now, WAIT_NONE, false, true)
	now["attack_state"][1] = SKILL_READY
	text += "%d," % wait_reason_of(decide(now), now, WAIT_NONE, false, true)

	now = _base()
	now["recover_pending"] = true
	text += "%d," % wait_reason_of(decide(now), now, WAIT_NONE, false, true)

	now = _base()
	now["settings"]["switches"] = SWITCH_ALL
	now["attack_target"] = 10042
	now["attack_place"][0] = PLACE_OUT_OF_REACH
	text += "%d," % wait_reason_of(decide(now), now, WAIT_NONE, false, false)
	now["settings"]["movement"] = MOVEMENT_STAY
	text += "%d," % wait_reason_of(decide(now), now, WAIT_NONE, false, false)
	now["attack_place"][5] = PLACE_OUT_OF_SIGHT
	text += "%d," % wait_reason_of(decide(now), now, WAIT_NONE, false, false)

	now = _base()
	now["attack_target"] = 10042
	now["plain_place"] = PLACE_OUT_OF_SIGHT
	text += "%d," % wait_reason_of(decide(now), now, WAIT_NONE, false, false)
	now["plain_place"] = PLACE_OUT_OF_REACH
	now["settings"]["movement"] = MOVEMENT_STAY
	text += "%d," % wait_reason_of(decide(now), now, WAIT_NONE, false, false)

	now = _base()
	now["settings"]["movement"] = MOVEMENT_STAY
	text += "%d," % wait_reason_of(decide(now), now, WAIT_NONE, false, false)
	now = _base()
	text += "%d," % wait_reason_of(decide(now), now, WAIT_NONE, false, false)
	now["settings"]["switches"] = SWITCH_ALL & ~ SWITCH_ATTACK & ~ SWITCH_SKILLS_ONLY
	text += "%d," % wait_reason_of(decide(now), now, WAIT_NONE, false, false)

	now = _base()
	now["attack_target"] = 10042
	now["attack_state"][0] = SKILL_READY
	text += "%d," % wait_reason_of(decide(now), now, WAIT_NONE, false, true)
	now = _base()
	now["health"] = 10
	now["hp_potion_ready"] = true
	text += "%d," % wait_reason_of(decide(now), now, WAIT_NONE, false, false)

	text += "|"
	for four: Array in [[true, true, true, true], [false, true, true, true], [false, false, true, true], 
			[false, false, false, true], [false, false, false, false]]:
		text += "%d," % held_kind_of(four[0], four[1], four[2], four[3])

	text += "|"
	for seconds: float in [-1.0, 0.0, 5.0, 6.0, 6.5]:
		text += _bit(out_of_area_recent(seconds))


	text += "|"
	var wait: = no_wait()
	var at: = 0.0
	for reason: int in [WAIT_MP, WAIT_MP, WAIT_MP, WAIT_MP, WAIT_MP, WAIT_NONE, WAIT_MP, WAIT_NONE, WAIT_NONE, WAIT_NONE, 
			WAIT_NONE, WAIT_NONE]:
		wait = wait_shown_after(wait, reason, at)
		text += "%d," % int(wait["shown"])
		at += BRAIN_SECONDS
	return text



static func _full_settings() -> Dictionary:
	var settings: = default_settings()
	settings["switches"] = SWITCH_ALL
	settings["others"] = OTHER_ALL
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

static func rules_table() -> String:
	var text: = ""
	text += str(start_refusal_of(false, 10, 105, false, false, 21))
	text += str(start_refusal_of(true, 10, 105, false, false, 21))
	text += str(start_refusal_of(false, 9, 105, false, false, 21))
	text += str(start_refusal_of(false, 60, 104, false, false, 21))
	text += str(start_refusal_of(false, 60, 212, true, false, 21))
	text += str(start_refusal_of(false, 60, 212, false, true, 21))
	text += str(start_refusal_of(false, 60, 212, false, false, 201))
	text += str(start_refusal_of(false, 9, 104, true, true, 201))
	text += str(start_refusal_of(false, 60, 104, true, true, 201))
	text += str(start_refusal_of(false, 60, 205, false, false, 1))

	text += "|"
	for zone: int in [1, 2, 11, 12, 21, 30, 31, 32, 33, 48, 55, 56, 57, 58, 100, 101, 111, 112, 201]:
		text += _bit(allowed_in_zone(zone))

	text += "|"
	for job: int in [101, 104, 105, 112, 204, 212]:
		text += _bit(is_entitled(10, job))
	text += _bit(is_entitled(9, 112))

	text += "|"
	for left: int in [-1, 0, 1, 60, 61, 7200]:
		text += "%d," % points_shown(left)

	text += "|"
	text += _bit(hammer_repairs(true, true, 1000, 5000, true))
	text += _bit(hammer_repairs(true, true, 1001, 5000, true))
	text += _bit(hammer_repairs(false, true, 1000, 5000, true))
	text += _bit(hammer_repairs(true, false, 1000, 5000, true))
	text += _bit(hammer_repairs(true, true, 1000, 5000, false))
	text += _bit(hammer_repairs(true, true, 80, 80, true))
	text += _bit(hammer_repairs(true, true, 0, 5000, true))
	text += _bit(hammer_repairs(true, true, 20, 100, true))
	text += _bit(hammer_repairs(true, true, 21, 100, true))
	text += _bit(hammer_repairs(true, true, 0, 0, true))
	return text


static func settings_table() -> String:
	var block: = encode(_full_settings())
	var names_at: = SETTINGS_BYTES - TARGET_SLOTS * TARGET_NAME_BYTES
	var text: = "%d:" % block.size() + block.slice(0, names_at).hex_encode()

	text += "|"
	var read: = decode(block)
	text += _bit(read[0])
	for name: String in read[1]["targets"]:
		text += name + ","
	text += _bit(encode(read[1]) == block)

	text += "|"
	block.fill(255)
	block[0] = SETTINGS_VERSION
	block[6] = 3
	read = decode(block)
	text += _bit(read[0])
	text += encode(read[1]).slice(0, 12).hex_encode()
	text += "%d,%d" % [int(read[1]["attack"][5]) & 255, target_count(read[1])]

	text += "|"
	block = encode(_full_settings())
	text += _bit(decode(block.slice(0, SETTINGS_BYTES - 1))[0])
	block[0] = SETTINGS_VERSION + 1
	read = decode(block)
	text += _bit(read[0])
	text += "%d,%d" % [int(read[1]["attack_range"]), int(read[1]["attack"][0])]
	return text


static func names_table() -> String:
	var text: = ""
	for name: String in ["  Worm  ", "Dire\tWolf", "ÇAĞ", "A123456789B123456789C123456789D123456789", 
			"", " a  b ", "A123456789B123456789C12345678 9", "   "]:
		text += "[%s]" % clean_target_name(name)

	text += "|"
	var settings: = _full_settings()
	for name: String in ["worm", " DIRE WOLF ", "Dire", "Dire Wolf2", "", "Wormç"]:
		text += "%d," % target_index(settings, name)

	text += "|"
	settings = default_settings()
	for name: String in ["Worm", "WORM", "", "Worm", "Bandicoot"]:
		text += str(toggle_target(settings, name))
	for index in range(TARGET_SLOTS - 2):
		text += str(toggle_target(settings, "Monster %d" % index))
	text += str(toggle_target(settings, "One too many"))
	text += str(toggle_target(settings, "monster 0"))
	text += str(toggle_target(settings, "One too many"))
	text += ":%d:%s:%s" % [target_count(settings), settings["targets"][0], settings["targets"][TARGET_SLOTS - 1]]

	text += "|"
	settings = default_settings()
	settings["targets"] = ["", " Worm ", "worm", "ç", "Kecoon", "", "", "KECOON ", "", "", "", "Bulture"]
	sanitize(settings)
	for name: String in settings["targets"]:
		text += name + ","
	return text

static func slot_table() -> String:

	var skills: = [
		[false, 1, 0, MORAL_ENEMY, false, false, false, 0], 
		[false, 3, 0, MORAL_ENEMY, false, false, false, 0], 
		[false, 3, 0, 10, true, false, false, 0], 
		[false, 3, 0, MORAL_FRIEND_ME, true, false, false, 0], 
		[false, 3, 0, MORAL_SELF, true, false, false, 0], 
		[false, 3, 0, MORAL_FRIEND_ME, false, false, false, 0], 
		[false, 3, 0, MORAL_PARTY, true, false, true, 0], 
		[false, 3, 0, MORAL_PARTY, true, false, false, 0], 
		[false, 3, 0, MORAL_PARTY_ALL, true, false, false, 0], 
		[false, 4, 0, MORAL_FRIEND_ME, false, false, false, BUFF_AC], 
		[false, 4, 0, MORAL_PARTY_ALL, false, false, false, 6], 
		[false, 3, 4, MORAL_ENEMY, false, false, false, 0], 
		[false, 1, 4, MORAL_SELF, false, false, false, 0], 
		[true, 3, 0, MORAL_SELF, true, false, false, 0], 
		[true, 3, 0, MORAL_SELF, false, true, false, 0], 
		[true, 4, 0, MORAL_SELF, false, false, false, 11], 
		[true, 4, 0, MORAL_SELF, false, false, false, BUFF_AC], 
		[true, 4, 0, MORAL_SELF, false, false, false, BUFF_ATTACK], 
		[true, 4, 0, MORAL_SELF, false, false, false, BUFF_ABILITY], 
		[true, 4, 0, MORAL_SELF, false, false, false, BUFF_WEAPON_DAMAGE], 
		[true, 4, 0, MORAL_SELF, false, false, false, BUFF_WEAPON_AC], 
		[true, 4, 0, MORAL_SELF, false, false, false, 6], 
		[true, 4, 0, 15, false, false, false, BUFF_AC], 
		[true, 4, 0, MORAL_FRIEND_ME, false, false, false, BUFF_ABILITY], 
	]
	var text: = ""
	for kind in range(5):
		for skill: Array in skills:
			text += _bit(slot_accepts(kind, skill[0], skill[1], skill[2], skill[3], skill[4], skill[5], skill[6], 
				skill[7]))
		text += "|"
	return text




static func class_table() -> String:
	var text: = ""
	for character_class: int in [0, 101, 105, 106, 107, 108, 109, 110, 111, 112, 201, 206, 212, 113, 301]:
		text += "%d," % KoSkillRules.class_family_of(character_class)
	text += "|"
	for need_skill: int in [0, 1010, 1040, 2040, 1116, 1126, 2116, 1056, 1115]:
		for character_class: int in [111, 112, 211, 104, 105]:
			text += _bit(class_may_cast(need_skill, character_class))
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
	var settings: = _class_table_settings([105555, 111777, 111999], [111545, 112545], [111654, 101001, 112570], 
		500031, 111654)
	text += _bit(fit_slots_to_class(settings, 112, need_skill_of)) + ":" + _slots_text(settings) + "|"
	text += _bit(fit_slots_to_class(settings, 112, need_skill_of)) + "|"
	settings = _class_table_settings([], [111545], [111654], 0, 0)
	text += _bit(fit_slots_to_class(settings, 212, need_skill_of)) + ":" + _slots_text(settings) + "|"
	settings = _class_table_settings([], [], [112570, 112654], 0, 0)
	text += _bit(fit_slots_to_class(settings, 111, need_skill_of)) + ":" + _slots_text(settings) + "|"
	settings = _class_table_settings([111002], [], [101001], 0, 0)
	text += _bit(fit_slots_to_class(settings, 112, need_skill_of)) + ":" + _slots_text(settings)
	return text

static func _class_table_settings(attack: Array, recover: Array, support: Array, hp_potion: int, 
		mp_potion: int) -> Dictionary:
	var settings: = default_settings()
	for pair: Array in [["attack", attack], ["recover", recover], ["support", support]]:
		var ids: Array = settings[pair[0]]
		for index in range((pair[1] as Array).size()):
			ids[index] = pair[1][index]
	settings["hp_potion"] = hp_potion
	settings["mp_potion"] = mp_potion
	return settings


static func _slots_text(settings: Dictionary) -> String:
	var groups: = PackedStringArray()
	for key: String in ["attack", "recover", "support"]:
		var ids: = PackedStringArray()
		for id: int in settings[key]:
			ids.append(str(id))
		groups.append(",".join(ids))
	groups.append(str(settings["hp_potion"]))
	groups.append(str(settings["mp_potion"]))
	return "/".join(groups)

static func support_table() -> String:
	var text: = ""
	for moral: int in [MORAL_SELF, MORAL_FRIEND_ME, MORAL_FRIEND_ONLY, MORAL_PARTY, MORAL_PARTY_ALL, MORAL_ENEMY, 15]:
		text += _bit(party_tick_applies(moral))
	text += "|"
	for effect_on: bool in [false, true]:
		for suspended: bool in [false, true]:
			text += _bit(support_effect_held(effect_on, suspended))
	text += "|"
	for buff_type in range(15):
		text += _bit(is_support_scroll_buff(buff_type))
	return text




static func support_answer_table() -> String:
	var text: = ""
	for answer: int in [SUPPORT_SENT, SUPPORT_BROKEN, SUPPORT_LANDED, SUPPORT_ALREADY_HELD, SUPPORT_HEAL_HELD]:
		text += str(answer)
	text += "|"
	for row: Array in [[SUPPORT_SENT, 0.0, 600.0], [SUPPORT_SENT, 1.5, 600.0], [SUPPORT_BROKEN, 1.5, 600.0], 
			[SUPPORT_LANDED, 1.5, 600.0], [SUPPORT_LANDED, 1.5, 120.0], [SUPPORT_ALREADY_HELD, 1.5, 600.0], 
			[SUPPORT_HEAL_HELD, 1.5, 30.0], [SUPPORT_HEAL_HELD, 1.5, 0.0]]:
		text += "%d," % roundi(support_wait_after(row[0], row[1], row[2]) * 10.0)
	return text



static func recover_state_table() -> String:
	var text: = ""
	for state: int in [SKILL_NO, SKILL_SOON, SKILL_READY]:
		for awaited: bool in [false, true]:
			text += str(recover_state_of(state, awaited))
	return text



static func turn_table() -> String:
	var text: = ""
	for moral: int in [MORAL_SELF, MORAL_FRIEND_ME, MORAL_FRIEND_ONLY, MORAL_PARTY]:
		text += _bit(recover_candidate(moral, true)) + _bit(recover_candidate(moral, false))

	text += "|"
	for trio: Array in [[600, 1000, 60], [610, 1000, 60], [0, 1000, 0], [10, 1000, 0], [1000, 1000, 100]]:
		text += _bit(needs_recovery(trio[0], trio[1], trio[2]))

	text += "|"
	for pair: Array in [[false, 0.0], [true, 0.0], [true, -1.0], [true, 0.25], [true, 1.5], [true, 1.75], [false, 1.0]]:
		text += str(skill_state_of(pair[0], pair[1]))

	text += "|"
	for filter_on: bool in [false, true]:
		for listed: bool in [false, true]:
			for attacks_us: bool in [false, true]:
				text += _bit(target_wanted(filter_on, listed, attacks_us))

	text += "|"
	for skill: Array in [[true, true, 1, 0, 0], [true, false, 1, 500, 0], [true, true, 2, 500, 0], 
			[false, false, 1, 60, 0], [false, false, 1, 0, 750], [false, false, 1, 0, 0], [false, false, 2, 200, 0], 
			[false, false, 1, -300, 0]]:
		text += _bit(skill_gives_health(skill[0], skill[1], skill[2], skill[3], skill[4]))

	text += "|"
	for health: int in [0, 100, 10001]:
		text += _bit(skill_costs_health(health))

	text += "|"
	for failed_reading: bool in [false, true]:
		for own_echo: bool in [false, true]:
			text += _bit(refusal_counts(failed_reading, own_echo))

	text += "|"
	for pair: Array in [[SKILL_NO, SKILL_NO], [SKILL_NO, SKILL_SOON], [SKILL_NO, SKILL_READY], [SKILL_SOON, SKILL_READY], 
			[SKILL_READY, SKILL_READY]]:
		text += str(place_of(pair[0], pair[1], false))
	return text



static func fill_table() -> String:
	var trios: Array = [[600, 1000, 60], [610, 1000, 60], [0, 1000, 0], [10, 1000, 0], [1000, 1000, 100], 
		[999, 1000, 100], [999, 1000, 99], [1000, 1000, 99], [0, 0, 100], [1200, 1000, 100]]
	var text: = ""
	for trio: Array in trios:
		text += _bit(needs_recovery(trio[0], trio[1], trio[2]))
	text += "|"
	for trio: Array in trios:
		text += _bit(needs_filling(trio[0], trio[1], trio[2]))

	text += "|"
	for percent: int in [0, 60, 99, 100]:
		text += _bit(needs_filling(1000, 1000, percent)) + _bit(needs_filling(999, 1000, percent))

	text += "|"
	for pair: Array in [[600, 1000], [999, 1000], [1000, 1000], [0, 0], [1200, 1000], [-5, 10]]:
		text += "%d," % percent_of(pair[0], pair[1])
	return text


static func potion_table() -> String:
	var now: = _base()
	now["settings"]["hp_potion_percent"] = PERCENT_MAX
	now["settings"]["mp_potion_percent"] = PERCENT_MAX
	now["hp_potion_ready"] = true
	now["mp_potion_ready"] = true
	now["health"] = 1000
	now["max_health"] = 1000
	now["mana"] = 1000
	now["max_mana"] = 1000
	var text: = _text(decide(now))
	now["health"] = 999
	text += _text(decide(now))
	now["health"] = 1000
	now["mana"] = 999
	text += _text(decide(now))
	return text



static func place_table() -> String:
	var text: = ""
	for trio: Array in [[SKILL_NO, SKILL_NO, true], [SKILL_NO, SKILL_NO, false], [SKILL_NO, SKILL_SOON, false], 
			[SKILL_NO, SKILL_READY, false], [SKILL_NO, SKILL_SOON, true], [SKILL_NO, SKILL_READY, true], 
			[SKILL_SOON, SKILL_READY, false], [SKILL_READY, SKILL_READY, true]]:
		text += str(place_of(trio[0], trio[1], trio[2]))

	text += "|"
	for trio: Array in [[true, PLACE_FINE, false], [true, PLACE_OUT_OF_REACH, true], [false, PLACE_OUT_OF_SIGHT, true], 
			[true, PLACE_OUT_OF_SIGHT, true], [false, PLACE_OUT_OF_SIGHT, false], [false, PLACE_FINE, true]]:
		text += str(plain_place_of(trio[0], trio[1], trio[2]))
	return text



static func blocked_table() -> String:
	var now: = _base()
	now["settings"]["switches"] = SWITCH_ALL
	now["attack_target"] = 10042
	now["attack_place"][1] = PLACE_OUT_OF_SIGHT
	var text: = _text(decide(now))
	now["attack_place"][1] = PLACE_OUT_OF_REACH
	text += _text(decide(now))
	now["attack_place"][5] = PLACE_OUT_OF_SIGHT
	text += _text(decide(now))
	now["attack_state"][0] = SKILL_SOON
	text += _text(decide(now))
	now["attack_state"][0] = SKILL_READY
	text += _text(decide(now))

	text += "|"
	now = _base()
	now["attack_target"] = 10042
	now["plain_place"] = PLACE_OUT_OF_SIGHT
	text += _text(decide(now))
	now["plain_place"] = PLACE_OUT_OF_REACH
	text += _text(decide(now))
	now["plain_place"] = PLACE_FINE
	text += _text(decide(now))
	return text




static func block_table() -> String:
	var text: = ""
	var block: = no_block()
	for _turn in range(6):
		text += _bit(block_lasts(block, 10042, false))

	text += "|"
	block = no_block()
	for _turn in range(5):
		block_lasts(block, 10042, false)
	text += _bit(block_lasts(block, 10043, false))
	text += ",%d:%d" % [int(block["what"]), roundi(float(block["seconds"]) * 100.0)]

	text += "|"
	block = no_block()
	for _turn in range(5):
		block_lasts(block, 10042, false)
	for _turn in range(10):
		text += _bit(block_lasts(block, 10042, true))
	text += ",%d" % roundi(float(block["seconds"]) * 100.0)

	text += "|"
	block = no_block()
	for _turn in range(3):
		block_lasts(block, 10042, false)
	block = block_after(block, ACT_BLOCKED)
	text += "%d," % roundi(float(block["seconds"]) * 100.0)
	block = block_after(block, ACT_ATTACK)
	text += "%d:%d" % [int(block["what"]), roundi(float(block["seconds"]) * 100.0)]

	text += "|" + _bit(is_walk(ACT_BLOCKED))
	return text

static func _base() -> Dictionary:
	var now: = empty_snapshot()
	now["settings"] = _full_settings()

	now["settings"]["switches"] = SWITCH_ALL & ~ SWITCH_SKILLS_ONLY
	now["running"] = true
	now["hp_potions"] = 50
	now["mp_potions"] = 50
	return now

static func _text(action: Array) -> String:
	return "%d:%d:%d," % [action[0], action[1], action[2]]





static func weapon_broken_table() -> String:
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
	for others: int in [OTHER_ALL, OTHER_ALL & ~ OTHER_WEAPON_BROKEN]:
		for hands: Array in pairs:
			var now: = _base()
			now["settings"]["others"] = others
			now["weapon_broken"] = weapon_broken(hands)
			text += "%d" % town_reason_of(now)
		text += "|"
	return text

static func decide_table() -> String:
	var text: = ""
	var now: = _base()
	text += _text(decide(now))

	for key: String in ["running", "dead", "held", "manual"]:
		now = _base()
		now[key] = key != "running"
		text += _text(decide(now))

	now = _base()
	now["hp_potions"] = 9
	text += _text(decide(now))
	now = _base()
	now["mp_potions"] = 9
	text += _text(decide(now))
	for key: String in ["out_of_arrows", "party_broken", "only_survivor", "weapon_broken"]:
		now = _base()
		now[key] = true
		text += _text(decide(now))
	now = _base()
	now["hp_potions"] = 9
	now["weapon_broken"] = true
	text += _text(decide(now))
	now = _base()
	now["hp_potions"] = 10
	text += _text(decide(now))
	now = _base()
	now["hp_potions"] = 0
	now["settings"]["others"] = OTHER_ALL & ~ OTHER_HP_POTIONS
	text += _text(decide(now))
	now = _base()
	now["hp_potions"] = 0
	now["settings"]["hp_potion"] = 0
	text += _text(decide(now))

	now = _base()
	now["health"] = 30
	now["hp_potion_ready"] = true
	text += _text(decide(now))
	now["health"] = 31
	text += _text(decide(now))
	now = _base()
	now["mana"] = 80
	now["mp_potion_ready"] = true
	text += _text(decide(now))
	now["health"] = 10
	now["hp_potion_ready"] = true
	text += _text(decide(now))
	now["settings"]["switches"] = SWITCH_ALL & ~ SWITCH_HP_POTION
	text += _text(decide(now))


	text += "|"
	now = _base()
	now["casting"] = true
	now["attack_target"] = 10042
	now["attack_state"][0] = SKILL_READY
	now["recover_target"][0] = 7
	now["support_target"][0] = 5
	text += _text(decide(now))
	now["health"] = 30
	now["hp_potion_ready"] = true
	text += _text(decide(now))
	now["hp_potions"] = 9
	text += _text(decide(now))
	now = _base()
	now["casting"] = true
	now["at_anchor"] = false
	text += _text(decide(now))


	text += "|"
	now = _base()
	now["recover_target"][0] = 7
	text += _text(decide(now))
	now["recover_target"][0] = -1
	now["settings"]["recover"][2] = 111554
	now["recover_target"][2] = 3
	text += _text(decide(now))
	now["recover_target"][0] = 7
	text += _text(decide(now))
	now["settings"]["recover"][0] = 0
	text += _text(decide(now))
	now = _base()
	now["recover_pending"] = true
	now["attack_target"] = 10042
	now["attack_state"][0] = SKILL_READY
	text += _text(decide(now))
	now["settings"]["switches"] = SWITCH_ALL & ~ SWITCH_RECOVERY
	text += _text(decide(now))

	text += "|"
	now = _base()
	now["support_target"][3] = 9
	text += _text(decide(now))
	now["support_target"][0] = 5
	text += _text(decide(now))
	now["settings"]["switches"] = SWITCH_ALL & ~ SWITCH_SUPPORT
	text += _text(decide(now))
	now = _base()
	now["support_pending"] = true
	now["attack_target"] = 10042
	now["attack_state"][0] = SKILL_READY
	text += _text(decide(now))
	now["recover_target"][0] = 7
	text += _text(decide(now))


	text += "|"
	now = _base()
	now["attack_target"] = 10042
	now["attack_state"][1] = SKILL_READY
	text += _text(decide(now))
	now["attack_state"][0] = SKILL_READY
	text += _text(decide(now))
	now["attack_state"][0] = SKILL_SOON
	text += _text(decide(now))
	now["attack_state"][1] = SKILL_NO
	text += _text(decide(now))
	now["plain_attack_in_the_way"] = true
	text += _text(decide(now))
	now["attack_state"][0] = SKILL_NO
	text += _text(decide(now))
	now["attack_state"][5] = SKILL_READY
	text += _text(decide(now))
	now["attack_state"][5] = SKILL_SOON
	text += _text(decide(now))
	now["settings"]["attack"][5] = 0
	text += _text(decide(now))
	now["recover_target"][0] = 7
	text += _text(decide(now))
	now = _base()
	now["at_anchor"] = false
	text += _text(decide(now))
	now["settings"]["switches"] = SWITCH_ALL & ~ SWITCH_ATTACK
	text += _text(decide(now))


	text += "|"
	now = _base()
	now["settings"]["switches"] = SWITCH_ALL
	now["attack_target"] = 10042
	text += _text(decide(now))
	now["attack_place"][0] = PLACE_OUT_OF_REACH
	text += _text(decide(now))
	now["attack_state"][1] = SKILL_SOON
	text += _text(decide(now))
	now["attack_state"][0] = SKILL_READY
	text += _text(decide(now))
	now = _base()
	now["settings"]["switches"] = SWITCH_ALL
	now["at_anchor"] = false
	text += _text(decide(now))




	text += "|"
	now = _base()
	now["attack_target"] = 10042
	now["attack_state"][0] = SKILL_READY
	now["since_attack_skill"] = 0.75
	text += _text(decide(now))
	now["plain_attack_in_the_way"] = true
	text += _text(decide(now))
	now["since_attack_skill"] = 1.0
	text += _text(decide(now))
	now["since_attack_skill"] = 0.0
	text += _text(decide(now))
	now["since_attack_skill"] = 0.99
	text += _text(decide(now))
	now["recover_target"][0] = 7
	text += _text(decide(now))
	now["recover_target"][0] = -1
	now["support_target"][0] = 5
	text += _text(decide(now))
	now["support_target"][0] = -1
	now["health"] = 30
	now["hp_potion_ready"] = true
	text += _text(decide(now))
	now = _base()
	now["settings"]["switches"] = SWITCH_ALL
	now["attack_target"] = 10042
	now["attack_state"][1] = SKILL_READY
	now["since_attack_skill"] = 0.5
	text += _text(decide(now))
	now["since_attack_skill"] = 1.25
	text += _text(decide(now))
	return text









static func group_recover_table() -> String:
	var text: = ""
	for moral: int in [MORAL_SELF, MORAL_FRIEND_ME, MORAL_FRIEND_ONLY, MORAL_PARTY, MORAL_PARTY_ALL, MORAL_ENEMY, 10]:
		text += _bit(is_group_recover(moral))
	text += "|"
	for row: Array in [[0.0, 30], [29.0, 30], [29.5, 30], [30.0, 30], [19.0, 20], [19.5, 20], [500.0, 0]]:
		text += _bit(group_recover_reaches(float(row[0]), int(row[1])))
	text += "|"
	for needy in range(4):
		text += _bit(group_recover_wanted(needy))
	text += "|"
	text += str(recover_use_of(false, 3))
	for needy: int in [0, 1, 2, 5]:
		text += str(recover_use_of(true, needy))
	text += "|"

	var looks: = [
		[[[1000, 1000, 0.0, true, false], [500, 1000, 10.0, true, false], [500, 1000, 20.0, true, false]], 30, SKILL_READY], 
		[[[1000, 1000, 0.0, true, false], [500, 1000, 10.0, true, false]], 30, SKILL_READY], 
		[[[500, 1000, 0.0, true, false]], 30, SKILL_READY], 
		[[[1000, 1000, 0.0, true, false], [610, 1000, 5.0, true, false]], 30, SKILL_READY], 
		[[[500, 1000, 0.0, true, false], [500, 1000, 29.5, true, false]], 30, SKILL_READY], 
		[[[500, 1000, 0.0, true, false], [500, 1000, 5.0, false, false]], 30, SKILL_READY], 
		[[[500, 1000, 0.0, true, false], [500, 1000, 5.0, true, false]], 30, SKILL_NO], 
		[[[500, 1000, 0.0, true, false], [500, 1000, 5.0, true, true]], 30, SKILL_READY], 
		[[[500, 1000, 0.0, true, false], [500, 1000, 5.0, true, false]], 30, SKILL_SOON], 
		[[[500, 1000, 0.0, true, false], [500, 1000, 19.0, true, false], [500, 1000, 19.5, true, false]], 20, SKILL_READY], 
		[[[500, 1000, 0.0, true, false], [1000, 1000, 5.0, true, true], [500, 1000, 8.0, true, false]], 30, SKILL_READY], 
	]
	for row: Array in looks:
		var found: = look_at_group_recover(row[0], int(row[1]), 60, int(row[2]), 1)
		text += "%d:%s:%d:%d," % [int(found[0]), _bit(bool(found[1])), int(found[2]), int(found[3])]


	text += "|"
	var now: = _base()
	now["settings"]["recover"][1] = 112560
	now["recover_target"][0] = 7
	now["recover_use"][1] = RECOVER_GROUP
	now["recover_target"][1] = 1
	text += _text(decide(now))
	now["recover_use"][1] = RECOVER_GROUP_FALLBACK
	text += _text(decide(now))
	now["recover_target"][0] = -1
	text += _text(decide(now))
	now["recover_pending"] = true
	text += _text(decide(now))
	now = _base()
	now["settings"]["recover"][1] = 112560
	now["recover_use"][1] = RECOVER_GROUP
	now["recover_pending"] = true
	now["recover_target"][0] = 7
	text += _text(decide(now))
	now = _base()
	now["settings"]["recover"][1] = 112560
	now["settings"]["recover"][2] = 112570
	now["recover_use"][1] = RECOVER_GROUP_FALLBACK
	now["recover_target"][1] = 1
	now["recover_use"][2] = RECOVER_GROUP
	now["recover_target"][2] = 1
	text += _text(decide(now))
	now["settings"]["recover"][2] = 0
	text += _text(decide(now))
	now = _base()
	now["settings"]["recover"][1] = 112560
	now["recover_use"][1] = RECOVER_GROUP_FALLBACK
	now["recover_target"][1] = 1
	now["attack_target"] = 10042
	now["attack_state"][0] = SKILL_READY
	text += _text(decide(now))
	now["settings"]["switches"] = int(now["settings"]["switches"]) & ~ SWITCH_RECOVERY
	text += _text(decide(now))
	return text





static func group_support_table() -> String:
	var text: = ""
	for moral: int in [MORAL_SELF, MORAL_FRIEND_ME, MORAL_FRIEND_ONLY, MORAL_PARTY, MORAL_PARTY_ALL, MORAL_ENEMY, 10]:
		text += _bit(is_group_support(moral))
	text += "|"
	for row: Array in [[true, 0.0, 30], [true, 29.0, 30], [true, 29.5, 30], [true, 500.0, 0], 
			[false, 0.0, 30], [false, 29.0, 30], [false, 500.0, 0], [true, 34.0, 35]]:
		text += _bit(group_support_reaches(bool(row[0]), float(row[1]), int(row[2])))
	text += "|"
	for moral: int in [MORAL_SELF, MORAL_FRIEND_ME, MORAL_FRIEND_ONLY, MORAL_PARTY, MORAL_PARTY_ALL, MORAL_ENEMY, 10]:
		text += "%d," % support_cast_target(moral, 7)
	return text








static func transform_table() -> String:
	var text: = ""
	for row: Array in [[472001, KoTransformRules.ITEM_SCROLL], [470001, 379090000], [471001, 379093000], [472001, 0], 
			[472020, KoTransformRules.ITEM_SCROLL], [101001, KoTransformRules.ITEM_SCROLL]]:
		text += _bit(opens_transform_pick(int(row[0]), int(row[1])))
	text += "|"
	for row: Array in [[472020, KoTransformRules.ITEM_SCROLL], [472130, KoTransformRules.ITEM_SCROLL], [470020, 379090000], 
			[472001, KoTransformRules.ITEM_SCROLL], [472010, 0], [472290, KoTransformRules.ITEM_SCROLL], 
			[473020, KoTransformRules.ITEM_SCROLL], [472020, 379090000]]:
		text += _bit(is_transform_slot(int(row[0]), int(row[1])))
	text += "|"
	var fits_rows: Array = [[59, 60, true], [60, 60, true], [60, 60, false], [1, 20, false], [80, 1, true]]
	for row: Array in fits_rows:
		text += "%d," % transform_slot_unfit_text(int(row[0]), int(row[1]), bool(row[2]))
	text += "|"
	for row: Array in fits_rows:
		text += _bit(transform_slot_fits(int(row[0]), int(row[1]), bool(row[2])))
	text += "|"
	for row: Array in [[false, false, 1, true, true], [true, false, 1, true, true], [false, true, 1, true, true], 
			[false, false, 0, true, true], [false, false, -1, true, true], [false, false, 5, false, true], 
			[false, false, 5, true, false], [false, false, 99, true, true]]:
		text += _bit(transform_slot_ready(bool(row[0]), bool(row[1]), int(row[2]), bool(row[3]), bool(row[4])))
	text += "|%d,%d" % [int(TRANSFORM_ANSWER_SECONDS * 1000.0), int(TRANSFORM_REFUSED_SECONDS * 1000.0)]
	return text

static func walk_table() -> String:
	var text: = ""
	for act in range(13):
		text += _bit(is_walk(act))

	text += "|"
	var walk: = no_walk()
	for _turn in range(15):
		text += _bit(walk_stuck(walk, 10042, 10.0))

	text += "|"
	walk = no_walk()
	for distance: float in [10.0, 10.0, 9.75, 9.25, 9.0, 8.75, 12.0]:
		walk_stuck(walk, 10042, distance)
		text += "%d," % roundi(float(walk["seconds"]) * 100.0)
	walk_stuck(walk, WALK_TO_ANCHOR, 12.0)
	text += "%d:%d" % [int(walk["what"]), roundi(float(walk["seconds"]) * 100.0)]

	text += "|"
	walk = no_walk()
	for _turn in range(12):
		walk_stuck(walk, WALK_TO_ANCHOR, 10.0)
	walk = walk_after(walk, ACT_GO_BACK)
	text += "%d," % roundi(float(walk["seconds"]) * 100.0)
	walk = walk_after(walk, ACT_HP_POTION)
	text += "%d:%d," % [int(walk["what"]), roundi(float(walk["seconds"]) * 100.0)]
	for _turn in range(15):
		text += _bit(walk_stuck(walk, WALK_TO_ANCHOR, 10.0))
	return text



static func go_back_table() -> String:
	var text: = ""
	for row: Array in [[false, -1, false], [true, -1, false], [true, 10042, false], [true, 10042, true], [true, -1, true], 
			[false, -1, true]]:
		text += _bit(walks_elsewhere(row[0], row[1], row[2]))

	text += "|"
	for elsewhere: bool in [true, false]:
		var walk: = walk_before_go_back({"what": WALK_TO_ANCHOR, "best": 5.0, "seconds": 2.0}, elsewhere)
		text += "%d:%d:%d," % [int(walk["what"]), roundi(float(walk["best"]) * 100.0), 
			roundi(float(walk["seconds"]) * 100.0)]


	text += "|" + _go_back_run(4.0, 20.0, -1, {"what": 10042, "best": 16.0, "seconds": 0.5}, true, 0.0, MOVEMENT_FREE)

	text += "|" + _go_back_run(4.0, 20.0, -1, {"what": WALK_TO_ANCHOR, "best": 4.0, "seconds": 3.0}, true, 0.0, 
		MOVEMENT_FREE)

	text += "|" + _go_back_run(4.0, 20.0, -1, {"what": 10042, "best": 16.0, "seconds": 0.5}, false, 0.0, MOVEMENT_FREE)

	text += "|" + _go_back_run(4.0, NAN, 10042, {"what": 10042, "best": 3.0, "seconds": 0.5}, true, 0.0, MOVEMENT_FREE)

	text += "|" + _go_back_run(4.0, NAN, -1, no_walk(), true, 0.0, MOVEMENT_FREE)

	text += "|" + _go_back_run(-3.0, 0.0, -1, no_walk(), true, 1.0, MOVEMENT_FOLLOW)
	return text







static func stuck_place_table() -> String:
	var text: = ""
	for movement: int in [MOVEMENT_FREE, MOVEMENT_STAY, MOVEMENT_FOLLOW]:
		text += _bit(stuck_walk_stops(movement))
	text += "|" + _go_back_run(6.0, NAN, -1, no_walk(), false, 0.0, MOVEMENT_FREE)
	text += "|" + _go_back_run(ANCHOR_REACH, NAN, -1, no_walk(), false, 0.0, MOVEMENT_FREE)
	text += "|" + _go_back_run(ANCHOR_REACH + 0.5, NAN, -1, no_walk(), false, 0.0, MOVEMENT_FREE)
	text += "|" + _go_back_run(6.0, NAN, -1, no_walk(), false, 0.0, MOVEMENT_FOLLOW)
	text += "|" + _go_back_run(6.0, NAN, -1, no_walk(), true, 0.0, MOVEMENT_FREE)
	text += "|"
	var walk: = no_walk()
	for turn in range(20):
		if walk_stuck(walk, 10042, 6.0):
			text += str(turn)
			break


	text += "|"
	for pair: Array in [[4.0, 2], [4.5, 2], [6.0, 3], [6.25, 3], [0.0, 1]]:
		text += _bit(place_shift_allowed(pair[0], pair[1]))
	text += "|" + _go_back_run(4.0, NAN, -1, no_walk(), false, 0.0, MOVEMENT_FREE, 0.0, 2)
	text += "|" + _go_back_run(4.5, NAN, -1, no_walk(), false, 0.0, MOVEMENT_FREE, 0.0, 2)
	text += "|" + _go_back_run(4.0, NAN, -1, no_walk(), false, 0.0, MOVEMENT_FREE, -3.0, 3)
	var landing: = 40.0
	var start: = landing if reanchors_after_warp(landing) else 0.0
	text += "|" + _go_back_run(4.0, NAN, -1, no_walk(), false, 0.0, MOVEMENT_FREE, start - landing, 2)
	return text








static func _go_back_run(pos: float, dest: float, dest_id: int, walk: Dictionary, open: bool, anchor_step: float, 
		movement: int, start: = 0.0, activity_range: = DEFAULT_ACTIVITY_RANGE) -> String:
	var anchor: = 0.0
	var text: = ""
	for _turn in range(20):
		if anchor_step != 0.0:
			if dest == anchor:
				dest = anchor + anchor_step
			walk = walk_after_place_shift(walk, anchor_step)
			anchor += anchor_step
		if absf(pos - anchor) <= ANCHOR_REACH:
			return text + "@"
		var walking: = dest_id >= 0 or not is_nan(dest)
		var elsewhere: = walks_elsewhere(walking, dest_id, dest == anchor)
		walk = walk_before_go_back(walk, elsewhere)
		if walk_stuck(walk, WALK_TO_ANCHOR, absf(pos - anchor)):
			dest = NAN
			dest_id = -1
			if not stuck_walk_stops(movement):
				text += "1"
				continue
			if not place_shift_allowed(absf(pos - start), activity_range):
				return text + "!"
			anchor = pos
			walk = no_walk()
			text += "^"
			continue
		text += "0"
		if not walking or elsewhere:
			dest = anchor
			dest_id = -1
		if open:
			pos = move_toward(pos, dest, 1.0)
	return text


static func home_table() -> String:
	var text: = ""
	for pair: Array in [[0, 1000], [1, 1], [499, 1000], [500, 1000], [50, 101], [51, 101], [-5, 10], [1000, 1000], 
			[0, 0]]:
		text += _bit(health_lets_go_home(pair[0], pair[1]))
	return text


static func warp_table() -> String:
	var text: = "%d|" % roundi(WARP_REANCHOR_METRES)
	for jump: float in [0.0, 2.5, 9.75, 10.0, 40.0, 1500.0]:
		text += _bit(reanchors_after_warp(jump))
	return text



static func town_table() -> String:
	var text: = ""
	var now: = _base()
	now["hp_potions"] = 9
	now["can_go_home"] = false
	text += _text(decide(now))
	now["health"] = 30
	now["hp_potion_ready"] = true
	text += _text(decide(now))
	now["hp_potion_ready"] = false
	now["recover_target"][0] = 7
	text += _text(decide(now))
	now["recover_target"][0] = -1
	now["attack_target"] = 10042
	now["attack_state"][0] = SKILL_READY
	text += _text(decide(now))

	text += "|"
	now["can_go_home"] = true
	text += _text(decide(now))

	text += "|"
	now = _base()
	now["can_go_home"] = false
	text += _text(decide(now))
	return text

static func target_table() -> String:
	var text: = ""
	text += _bit(is_attack_candidate(true, true, true, 50.0, 12.0, 50, 10, 2.0, false, true, false, true, false))
	text += _bit(is_attack_candidate(false, true, true, 5.0, 5.0, 50, 10, 2.0, false, true, false, true, false))
	text += _bit(is_attack_candidate(true, false, true, 5.0, 5.0, 50, 10, 2.0, false, true, false, true, false))
	text += _bit(is_attack_candidate(true, true, false, 5.0, 5.0, 50, 10, 2.0, false, true, false, true, false))
	text += _bit(is_attack_candidate(true, true, true, 50.5, 5.0, 50, 10, 2.0, false, true, false, true, false))
	text += _bit(is_attack_candidate(true, true, true, 5.0, 12.5, 50, 10, 2.0, false, true, false, true, false))
	text += _bit(is_attack_candidate(true, true, true, 5.0, 5.0, 50, 10, 2.0, true, true, false, true, false))
	text += _bit(is_attack_candidate(true, true, true, 30.0, 39.0, 50, 10, 30.0, false, true, false, true, false))
	text += _bit(is_attack_candidate(true, true, true, 0.0, 0.0, 10, 10, 0.0, false, true, false, true, false))
	text += _bit(is_attack_candidate(true, true, true, 5.0, 5.0, 50, 10, 2.0, false, false, false, true, false))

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
	now["weapon_broken"] = true
	for tick: int in [OTHER_HP_POTIONS, OTHER_MP_POTIONS, OTHER_ARROWS, OTHER_PARTY_BROKEN, 
			OTHER_ONLY_SURVIVOR, OTHER_WEAPON_BROKEN, OTHER_HAMMER]:
		text += str(town_reason_of(now))
		now["settings"]["others"] = int(now["settings"]["others"]) & ~ tick

	text += "|"
	for phase: float in [0.0, 0.125, 0.25, 0.375, 0.5, 0.625, 0.75, 0.875, 1.25]:
		text += "%d," % roundi(mark_width_share(phase) * 100.0)

	text += "|"
	for refusals: int in [0, 1, 2, 3, 4, 5, 6, 7, 40]:
		text += "%d," % roundi(refused_skill_wait(refusals))
	return text



static func boss_table() -> String:
	var text: = ""
	text += _bit(is_quarry(true, false))
	text += _bit(is_quarry(true, true))
	text += _bit(is_quarry(false, false))
	text += _bit(is_quarry(false, true))

	text += "|"
	for flags: int in [0, 1, 2, 3, 65535]:
		text += _bit(Op.is_boss_flagged(flags))

	text += "|"
	text += _bit(is_attack_candidate(is_quarry(true, true), true, true, 5.0, 5.0, 50, 10, 2.0, false, true, true, true, 
		false))
	return text





static func pace_table() -> String:
	var text: = ""
	for since: float in [-1.0, 0.0, 0.25, 0.75, 0.99, 1.0, 1.25, 5.0]:
		text += _bit(attack_skill_due(since))
	for read_seconds: float in [0.0, 1.5, 1.0]:
		text += "|" + _pace_run(read_seconds)
	return text



static func _pace_run(read_seconds: float) -> String:
	var text: = ""
	var now: = _base()
	now["attack_target"] = 10042
	now["attack_state"][0] = SKILL_READY
	var started_at: = -1.0
	for turn in range(41):
		var time: = turn * BRAIN_SECONDS
		var since: = -1.0 if started_at < 0.0 else time - started_at
		now["since_attack_skill"] = since
		now["casting"] = started_at >= 0.0 and since < read_seconds
		if int(decide(now)[0]) == ACT_ATTACK_SKILL:
			started_at = time
			text += "%d," % roundi(time * 1000.0)
	return text







static func in_the_way_table() -> String:
	var text: = ""
	for row in range(16):
		text += _bit(plain_attack_in_the_way((row & 8) != 0, (row & 4) != 0, (row & 2) != 0, (row & 1) != 0))

	text += "|"
	text += _text(decide(_in_the_way_now(SKILL_SOON, -1.0, false, false, true, false)))
	text += _text(decide(_in_the_way_now(SKILL_READY, 0.5, false, false, true, false)))
	text += _text(decide(_in_the_way_now(SKILL_SOON, -1.0, false, true, true, false)))
	var now: = _in_the_way_now(SKILL_NO, -1.0, false, false, true, false)
	for slot in range(ATTACK_SLOTS):
		now["settings"]["attack"][slot] = 0
	text += _text(decide(now))
	text += _text(decide(_in_the_way_now(SKILL_READY, -1.0, false, false, true, false)))
	text += _text(decide(_in_the_way_now(SKILL_SOON, -1.0, true, false, true, true)))
	text += _text(decide(_in_the_way_now(SKILL_SOON, -1.0, false, false, true, true)))
	text += _text(decide(_in_the_way_now(SKILL_SOON, -1.0, false, true, true, true)))
	text += _text(decide(_in_the_way_now(SKILL_SOON, -1.0, false, false, false, false)))

	text += "|" + _bit(is_quarry(true, true))
	text += "|" + _melee_walk_run(SKILL_READY) + "," + _melee_walk_run(SKILL_NO)
	return text



static func _in_the_way_now(state: int, since: float, shot: bool, attackable: bool, walking: bool, 
		reads: bool) -> Dictionary:
	var now: = _base()
	if not walking:
		now["settings"]["movement"] = MOVEMENT_STAY
	now["attack_target"] = 10042
	now["attack_state"][0] = state
	now["since_attack_skill"] = since
	now["plain_place"] = plain_place_of(shot, PLACE_FINE, attackable)
	now["plain_attack_in_the_way"] = plain_attack_in_the_way(shot, attackable, walking, reads)
	return now



static func _melee_walk_run(state: int) -> String:
	var now: = _in_the_way_now(state, -1.0, false, false, true, false)
	var walk: = no_walk()
	for turn in range(24):
		var act: = int(decide(now)[0])
		if act == ACT_ATTACK_SKILL:
			now["since_attack_skill"] = 0.0
		walk = walk_after(walk, act)
		if is_walk(act) and walk_stuck(walk, 10042, 6.0):
			return str(turn)
		if float(now["since_attack_skill"]) >= 0.0:
			now["since_attack_skill"] = float(now["since_attack_skill"]) + BRAIN_SECONDS
	return "-"




static func answer_table() -> String:
	var text: = ""
	for seconds: float in [-1.0, 0.0, 4.75, 5.0, 5.25]:
		text += _bit(attacks_us(seconds))

	text += "|"
	text += _bit(is_attack_candidate(true, true, true, 50.5, 12.5, 50, 10, 2.0, true, false, true, true, false))
	text += _bit(is_attack_candidate(true, true, true, 50.5, 32.5, 50, 10, 2.0, true, false, true, true, false))
	text += _bit(is_attack_candidate(false, true, true, 50.5, 12.5, 50, 10, 2.0, true, false, true, true, false))
	text += _bit(is_attack_candidate(true, false, true, 50.5, 12.5, 50, 10, 2.0, true, false, true, true, false))
	text += _bit(is_attack_candidate(true, true, false, 50.5, 12.5, 50, 10, 2.0, true, false, true, true, false))
	return text






static func movement_table() -> String:
	var text: = ""
	for value: int in [-1, 0, 1, 2, 3, 255]:
		text += str(movement_of(value))

	text += "|"
	for movement: int in [MOVEMENT_FREE, MOVEMENT_STAY, MOVEMENT_FOLLOW]:
		text += _bit(walks(movement)) + _bit(holds_place(false, movement)) + _bit(holds_place(true, movement))

	text += "|"
	for current: int in [MOVEMENT_FREE, MOVEMENT_STAY, MOVEMENT_FOLLOW]:
		for which: int in [MOVEMENT_STAY, MOVEMENT_FOLLOW]:
			for on: bool in [false, true]:
				text += str(movement_after(current, which, on))

	text += "|"

	for row: Array in [[MOVEMENT_FREE, true, false, true], [MOVEMENT_STAY, false, false, false], 
			[MOVEMENT_STAY, true, false, true], [MOVEMENT_FOLLOW, true, false, true], [MOVEMENT_FOLLOW, false, false, true], 
			[MOVEMENT_FOLLOW, true, true, true], [MOVEMENT_FOLLOW, true, false, false]]:
		text += str(anchor_source_of(row[0], row[1], row[2], row[3]))

	text += "|"
	for skills_only: bool in [false, true]:
		for plain: bool in [false, true]:
			for skill: bool in [false, true]:
				text += _bit(reaches_from_here(skills_only, plain, skill))


	text += "|"
	for movement: int in [MOVEMENT_FREE, MOVEMENT_STAY, MOVEMENT_FOLLOW]:
		text += _bit(stuck_walk_stops(movement))

	text += "|"
	for movement: int in [MOVEMENT_FREE, MOVEMENT_STAY, MOVEMENT_FOLLOW]:
		for attack_on: bool in [false, true]:
			text += _bit(returns_to_place(attack_on, movement))

	text += "|"
	for what: int in [WALK_TO_ANCHOR, 10042]:
		var shifted: = walk_after_place_shift({"what": what, "best": 10.0, "seconds": 1.0}, 1.5)
		text += "%d:%d:%d," % [int(shifted["what"]), roundi(float(shifted["best"]) * 100.0), 
			roundi(float(shifted["seconds"]) * 100.0)]

	text += "|"
	var walk: = no_walk()
	for turn in range(6):
		walk = walk_after_place_shift(walk, 1.0 if turn > 0 else 0.0)
		text += _bit(walk_stuck(walk, WALK_TO_ANCHOR, 10.0))

	text += "|"
	walk = no_walk()
	for turn in range(15):
		walk = walk_after_place_shift(walk, 1.0 if turn > 0 else 0.0)
		text += _bit(walk_stuck(walk, WALK_TO_ANCHOR, 10.0 + turn))

	text += "|"
	var settings: = default_settings()
	settings["support_party"] = 1 << 3
	for movement: int in [0, 1, 2, 3]:
		settings["movement"] = movement
		sanitize(settings)
		var block: = encode(settings)
		text += block.slice(10, 12).hex_encode() + ":" + str(decode(block)[1]["movement"]) + ","
	settings = default_settings()
	settings["support_party"] = SUPPORT_PARTY_MASK
	var full: = encode(settings)
	full[11] = 255
	var read: Dictionary = decode(full)[1]
	text += "%d:%d" % [int(read["support_party"]), int(read["movement"])]

	text += "|"
	for pair: Array in [[false, false], [false, true], [true, false]]:
		text += _bit(is_attack_candidate(true, true, true, 5.0, 5.0, 50, 10, 2.0, false, true, false, pair[0], pair[1]))
	for reaches: bool in [false, true]:
		text += _bit(is_attack_candidate(true, true, true, 5.0, 5.0, 50, 10, 2.0, false, true, true, false, reaches))

	text += "|"
	var now: = _base()
	now["settings"]["movement"] = MOVEMENT_STAY
	now["attack_target"] = 10042
	for place: int in [PLACE_OUT_OF_REACH, PLACE_OUT_OF_SIGHT, PLACE_FINE]:
		now["plain_place"] = place
		text += _text(decide(now))
	now["settings"]["switches"] = SWITCH_ALL
	now["attack_place"][0] = PLACE_OUT_OF_REACH
	text += _text(decide(now))
	now = _base()
	now["settings"]["movement"] = MOVEMENT_STAY
	now["at_anchor"] = false
	text += _text(decide(now))
	now["settings"]["switches"] = SWITCH_ALL & ~ SWITCH_ATTACK
	text += _text(decide(now))
	now = _base()
	now["settings"]["movement"] = MOVEMENT_FOLLOW
	now["attack_target"] = 10042
	now["plain_place"] = PLACE_OUT_OF_REACH
	text += _text(decide(now))
	now["settings"]["switches"] = SWITCH_ALL
	now["attack_place"][0] = PLACE_OUT_OF_REACH
	text += _text(decide(now))
	now = _base()
	now["settings"]["movement"] = MOVEMENT_FOLLOW
	now["at_anchor"] = false
	text += _text(decide(now))
	now["settings"]["switches"] = SWITCH_ALL & ~ SWITCH_ATTACK
	text += _text(decide(now))

	now = _base()
	now["at_anchor"] = false
	now["settings"]["switches"] = SWITCH_ALL & ~ SWITCH_ATTACK
	text += _text(decide(now))
	return text
