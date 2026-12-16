class_name KoSkillRules
extends RefCounted






const SKILL_TYPE_INTERVAL: = 0.7


const STEALTH_STATE_HIDE: = 1
const STEALTH_STATE_STEALTH: = 2
const STEALTH_STATE_CATS_EYES: = 3
const STEALTH_STATE_LUPINE_EYES: = 4


const STEALTH_ALPHA: = 0.4


static func is_stealth_state(state: int) -> bool:
	return state >= STEALTH_STATE_HIDE and state <= STEALTH_STATE_LUPINE_EYES


static func is_hiding_state(state: int) -> bool:
	return state == STEALTH_STATE_HIDE or state == STEALTH_STATE_STEALTH







static func can_see_stealth(is_self: bool, same_party: bool, same_nation: bool, 
		is_operator: bool, eyes_radius: float, distance: float) -> bool:
	return is_self or same_party or same_nation or is_operator\
	or (eyes_radius > 0.0 and distance <= eyes_radius)



const KEPT_ITEM_BUFF_TYPES: = 16






static func is_kept_item_buff(magic_id: int, buff_type: int) -> bool:
	return magic_id >= GameData.ITEM_MAGIC_ID_MIN and buff_type >= 1 and buff_type <= KEPT_ITEM_BUFF_TYPES









static func icon_kept_on_buff_reset(magic_id: int, buff_type: int, recorded_magic: int, transform_icon: bool, 
		disguised: bool) -> bool:
	if transform_icon:
		return disguised
	return is_kept_item_buff(magic_id, buff_type) and recorded_magic == magic_id


static func is_eyes_state(state: int) -> bool:
	return state == STEALTH_STATE_CATS_EYES or state == STEALTH_STATE_LUPINE_EYES




static func can_start_stealth(state: int, hidden_now: bool) -> bool:
	if is_eyes_state(state):
		return true
	return is_hiding_state(state) and not hidden_now



const ITEM_BUFF_SUSPENDED_ALPHA: = 0.4



static func buff_minutes_remaining(seconds_left: float) -> int:
	if seconds_left <= 0.0:
		return 0
	return (int(ceilf(seconds_left)) + 59) / 60









const WARP_MAGIC_TYPE: = 8

const SKILL_MORAL_PARTY_MEMBER: = 4

const SIGHT_MIN_DISTANCE: = 48


const WARP_NONE: = 0
const WARP_NO_PARTY: = 1
const WARP_NO_TARGET: = 2
const WARP_SELF: = 3
const WARP_NOT_MEMBER: = 4
const WARP_OTHER_ZONE: = 5
const WARP_TOO_FAR: = 6
const WARP_BUSY: = 7
const WARP_NO_LANDING: = 8


static func is_party_member_warp(type1: int, moral: int) -> bool:
	return type1 == WARP_MAGIC_TYPE and moral == SKILL_MORAL_PARTY_MEMBER


static func party_warp_target_refusal(in_party: bool, has_target: bool, is_self: bool, 
		same_party: bool) -> int:
	if not in_party:
		return WARP_NO_PARTY
	if not has_target:
		return WARP_NO_TARGET
	if is_self:
		return WARP_SELF
	if not same_party:
		return WARP_NOT_MEMBER
	return WARP_NONE



static func party_warp_candidate(world_target: int, world_is_other_member: bool, 
		selected_member: int) -> int:
	return world_target if world_is_other_member else selected_member



static func within_flat_range(dx: float, dz: float, skill_range: float) -> bool:
	return skill_range > 0.0 and dx * dx + dz * dz <= skill_range * skill_range



static func warp_to_target_refusal(target_there: bool, same_zone: bool, caster_busy: bool, 
		within_range: bool, landing_valid: bool) -> int:
	if not target_there:
		return WARP_NO_TARGET
	if caster_busy:
		return WARP_BUSY
	if not same_zone:
		return WARP_OTHER_ZONE
	if not within_range:
		return WARP_TOO_FAR
	if not landing_valid:
		return WARP_NO_LANDING
	return WARP_NONE



static func reaches_beyond_sight(skill_range: int) -> bool:
	return skill_range >= SIGHT_MIN_DISTANCE








const RESURRECTION_MAGIC_TYPE: = 5

const SKILL_MORAL_CORPSE: = 25



const REFUSAL_UNMET: = 0
const REFUSAL_RESTING: = 1
const REFUSAL_UNFAIR: = 2





static func refusal_leaves_skill_unused(why: int, effecting_stage: bool, has_projectile: bool) -> bool:
	return why == REFUSAL_UNMET and effecting_stage and not has_projectile


const TARGET_LOSS_HIDDEN: = 0
const TARGET_LOSS_DIED: = 1




static func reading_ends_with_target(loss: int, type1: int, moral: int) -> bool:
	if loss == TARGET_LOSS_HIDDEN:
		return true
	return type1 != RESURRECTION_MAGIC_TYPE and moral != SKILL_MORAL_CORPSE










static func caster_holds_skill_item(type1: int, moral: int, item_magic: bool) -> bool:
	return item_magic or type1 != RESURRECTION_MAGIC_TYPE or moral != SKILL_MORAL_CORPSE







static func revives_own_dead(magic_id: int, type1: int, moral: int, exhaust_item: int) -> bool:
	return magic_id >= GameData.ITEM_MAGIC_ID_MIN and type1 == RESURRECTION_MAGIC_TYPE\
	and moral == SKILL_MORAL_SELF and exhaust_item != 0



const RAISE_NONE: = 0
const RAISE_LOCKED: = 1
const RAISE_TOO_FEW_STONES: = 2
const RAISE_CASTER_FULL: = 3


static func raise_stones_refusal(either_locked: bool, held: int, needed: int, caster_room: int) -> int:
	if either_locked:
		return RAISE_LOCKED
	if held < needed:
		return RAISE_TOO_FEW_STONES
	if caster_room < needed:
		return RAISE_CASTER_FULL
	return RAISE_NONE



const FAIL_DETAIL_NONE: = 0
const FAIL_DETAIL_RAISE_NO_STONE: = 1
const FAIL_DETAIL_RAISE_BAG_FULL: = 2


const FAIL_DETAIL_SAME_EFFECT: = 3



const FAIL_DETAIL_HIT_BROKE_READ: = 4


const TEXT_RAISE_NO_STONE: = 13785
const TEXT_RAISE_BAG_FULL: = 13786
const TEXT_SAME_EFFECT: = 13600


static func raise_fail_detail(why: int) -> int:
	if why == RAISE_TOO_FEW_STONES:
		return FAIL_DETAIL_RAISE_NO_STONE
	if why == RAISE_CASTER_FULL:
		return FAIL_DETAIL_RAISE_BAG_FULL
	return FAIL_DETAIL_NONE


static func fail_detail_text(detail: int) -> int:
	if detail == FAIL_DETAIL_RAISE_NO_STONE:
		return TEXT_RAISE_NO_STONE
	if detail == FAIL_DETAIL_RAISE_BAG_FULL:
		return TEXT_RAISE_BAG_FULL
	return 0



static func fail_detail_named_text(detail: int) -> int:
	if detail == FAIL_DETAIL_SAME_EFFECT:
		return TEXT_SAME_EFFECT
	return 0



static func raise_table() -> String:
	var text: = ""
	for type1: int in [4, 5]:
		for moral: int in [2, 25]:
			for item_magic: bool in [false, true]:
				text += "1" if caster_holds_skill_item(type1, moral, item_magic) else "0"
	text += "|"
	for bits in range(8):
		text += str(raise_stones_refusal((bits & 4) != 0, 3 if (bits & 2) != 0 else 4, 4, 3 if (bits & 1) != 0 else 4))
	text += "|"
	for why: int in [RAISE_NONE, RAISE_LOCKED, RAISE_TOO_FEW_STONES, RAISE_CASTER_FULL]:
		text += "%d," % raise_fail_detail(why)
	text += "|"
	for detail in range(4):
		text += "%d," % fail_detail_text(detail)
	return text


static func reading_table() -> String:
	var text: = ""
	for loss: int in [TARGET_LOSS_HIDDEN, TARGET_LOSS_DIED]:
		for type1: int in [3, 4, 5]:
			for moral: int in [2, 7, 25]:
				text += "1" if reading_ends_with_target(loss, type1, moral) else "0"
	return text


static func warp_table() -> String:
	var text: = ""
	for type1: int in [1, 3, 4, 8]:
		for moral: int in [1, 3, 4, 6, 7]:
			text += "1" if is_party_member_warp(type1, moral) else "0"

	text += "|"
	for bits in range(16):
		text += str(party_warp_target_refusal((bits & 8) != 0, (bits & 4) != 0, (bits & 2) != 0, 
			(bits & 1) != 0))

	text += "|"
	for bits in range(32):
		text += str(warp_to_target_refusal((bits & 16) != 0, (bits & 8) != 0, (bits & 4) != 0, 
			(bits & 2) != 0, (bits & 1) != 0))

	text += "|"
	text += "1" if within_flat_range(40.0, 0.0, 40.0) else "0"
	text += "1" if within_flat_range(40.5, 0.0, 40.0) else "0"
	text += "1" if within_flat_range(24.0, 32.0, 40.0) else "0"
	text += "1" if within_flat_range(25.0, 32.0, 40.0) else "0"
	text += "1" if within_flat_range(0.0, 0.0, 0.0) else "0"

	text += "|"
	for skill_range: int in [0, 25, 40, 47, 48, 50, 10000]:
		text += "1" if reaches_beyond_sight(skill_range) else "0"

	text += "|"
	for why: int in [REFUSAL_UNMET, REFUSAL_RESTING, REFUSAL_UNFAIR]:
		for effecting_stage: bool in [false, true]:
			for has_projectile: bool in [false, true]:
				text += "1" if refusal_leaves_skill_unused(why, effecting_stage, has_projectile) else "0"

	text += "|%d,%d,%d,%d," % [party_warp_candidate(5, true, 9), party_warp_candidate(5, false, 9), 
		party_warp_candidate(-1, false, 9), party_warp_candidate(5, false, -1)]
	return text












static func object_blocks_skill(target_is_npc: bool) -> bool:
	return not target_is_npc


static func object_block_table() -> String:
	var text: = ""
	for target_is_npc: bool in [false, true]:
		if target_is_npc:
			text += "|"
		text += "1" if object_blocks_skill(target_is_npc) else "0"
	return text










static func is_warrior_class(class_id: int) -> bool:
	var job: = class_id % 100
	return job == 1 or job == 5 or job == 6


static func defense_tree_armor_percent(points: int) -> int:
	if points >= 70:
		return 30
	if points >= 55:
		return 25
	if points >= 35:
		return 20
	if points >= 15:
		return 15
	return 10 if points >= 5 else 0


static func defense_tree_resist(points: int) -> int:
	if points >= 40:
		return 90
	if points >= 20:
		return 60
	return 30 if points >= 10 else 0


static func defense_tree_armor_bonus(worn_armor: int, points: int, has_shield: bool) -> int:
	var bonus: = worn_armor * defense_tree_armor_percent(points) / 100 if worn_armor > 0 else 0
	return bonus if has_shield else bonus / 2


static func defense_tree_resist_bonus(points: int, has_shield: bool) -> int:
	var bonus: = defense_tree_resist(points)
	return bonus if has_shield else bonus / 2




static func is_passive_skill(magic_id: int, magic_type1: int, magic_type2: int) -> bool:
	return magic_id < GameData.ITEM_MAGIC_ID_MIN and magic_type1 == 0 and magic_type2 == 0



static func defense_tree_table() -> String:
	var text: = ""
	for points: int in [0, 4, 5, 14, 15, 34, 35, 54, 55, 69, 70, 83]:
		text += "%d," % defense_tree_armor_percent(points)
	text += "|"
	for points: int in [0, 9, 10, 19, 20, 39, 40, 83]:
		text += "%d," % defense_tree_resist(points)
	text += "|"
	for points: int in [0, 5, 15, 35, 55, 70]:
		text += "%d,%d," % [defense_tree_armor_bonus(1000, points, true), defense_tree_armor_bonus(1000, points, false)]
	text += "%d,%d," % [defense_tree_armor_bonus(333, 15, false), defense_tree_armor_bonus(-50, 70, true)]
	text += "|"
	for points: int in [10, 20, 40]:
		text += "%d,%d," % [defense_tree_resist_bonus(points, true), defense_tree_resist_bonus(points, false)]
	text += "|"
	for class_id: int in [101, 105, 106, 201, 205, 206, 102, 107, 109, 111, 212]:
		text += "1" if is_warrior_class(class_id) else "0"
	text += "|"
	for skill: Array in [[105605, 0, 0], [105630, 7, 0], [105007, 4, 0], [500090, 0, 0], [470001, 0, 1], [106800, 0, 0]]:
		text += "1" if is_passive_skill(skill[0], skill[1], skill[2]) else "0"
	return text








const MASTER_TREE_OPEN_LEVEL: = 60

const MASTER_SKILL_TREE: = 8


static func tree_point_cap(tree: int, level: int) -> int:
	if tree != MASTER_SKILL_TREE:
		return level
	return level - MASTER_TREE_OPEN_LEVEL if level > MASTER_TREE_OPEN_LEVEL else 0


static func can_add_tree_point(tree: int, points: int, level: int) -> bool:
	return points < tree_point_cap(tree, level)


static func tree_points_over_cap(tree: int, points: int, level: int) -> int:
	return maxi(points - tree_point_cap(tree, level), 0)



static func tree_point_table() -> String:
	var text: = ""
	for level: int in [1, 10, 59, 60, 61, 65, 70, 80, 83]:
		text += "%d/%d," % [tree_point_cap(MASTER_SKILL_TREE, level), tree_point_cap(5, level)]
	text += "|"
	for row: Array in [[8, 0, 60], [8, 0, 61], [8, 1, 61], [8, 4, 65], [8, 5, 65], [8, 9, 70], [8, 10, 70], 
			[8, 19, 80], [8, 20, 80], [5, 59, 60], [5, 60, 60], [7, 0, 1]]:
		text += "1" if can_add_tree_point(row[0], row[1], row[2]) else "0"
	text += "|"
	for row: Array in [[8, 0, 60], [8, 1, 60], [8, 20, 79], [8, 20, 80], [8, 23, 70], [5, 61, 60]]:
		text += "%d," % tree_points_over_cap(row[0], row[1], row[2])
	return text
















const CLASS_FAMILY_BY_TAIL: = {1: 0, 5: 0, 6: 0, 2: 1, 7: 1, 8: 1, 3: 2, 9: 2, 10: 2, 4: 3, 11: 3, 12: 3}




static func class_family_of(character_class: int) -> int:
	if character_class <= 0:
		return -1
	return int(CLASS_FAMILY_BY_TAIL.get(character_class % 100, -1))



static func class_owns_skill(need_skill: int, character_class: int) -> bool:
	return need_skill > 0 and need_skill / 10 == character_class





static func class_skill_usable(need_skill: int, need_level: int, character_class: int, level: int, 
		tree_points: int) -> bool:
	if not class_owns_skill(need_skill, character_class):
		return false
	return need_level <= (level if need_skill % 10 == 0 else tree_points)






static func class_counterpart(skill_id: int, need_skill: int, character_class: int) -> int:
	if skill_id <= 0 or need_skill <= 0:
		return skill_id
	var owner: = need_skill / 10
	if owner == character_class or class_family_of(owner) < 0\
	or class_family_of(owner) != class_family_of(character_class):
		return skill_id
	if skill_id / 1000 != owner:
		return 0
	return character_class * 1000 + skill_id % 1000




static func fitted_skill(skill_id: int, character_class: int, need_skill_of: Callable) -> int:
	if skill_id <= 0:
		return skill_id
	var need_skill: = int(need_skill_of.call(skill_id))
	var counterpart: = class_counterpart(skill_id, need_skill, character_class)
	if counterpart == skill_id:
		return skill_id
	if counterpart > 0 and int(need_skill_of.call(counterpart)) == character_class * 10 + need_skill % 10:
		return counterpart
	return 0


const ARROW_MAGIC_TYPE: = 2







static func is_basic_bow_shot(type1: int, need_skill: int) -> bool:
	return type1 == ARROW_MAGIC_TYPE and need_skill > 0 and need_skill % 10 == 0




static func class_skill_table() -> String:
	var text: = ""
	for character_class: int in [0, 101, 105, 106, 102, 107, 108, 103, 109, 110, 104, 111, 112, 201, 207, 210, 212, 113, 
			301]:
		text += "%d," % class_family_of(character_class)
	text += "|"
	for need_skill: int in [0, 1020, 1070, 1080, 2070, 1030, 1090, 1100, 2090, 1075, 1098]:
		for character_class: int in [102, 107, 108, 207, 103, 109, 110, 209]:
			text += "1" if class_owns_skill(need_skill, character_class) else "0"
		text += ","
	text += "|"
	for row: Array in [[1070, 10, 107, 10, 0], [1070, 10, 107, 9, 99], [1070, 10, 102, 80, 80], [1075, 30, 107, 1, 30], 
			[1075, 30, 107, 80, 29], [1075, 30, 108, 80, 80], [1090, 35, 109, 35, 0], [1090, 35, 103, 80, 80], 
			[2090, 35, 109, 80, 80], [0, 1, 107, 80, 80], [1100, 1, 109, 80, 80]]:
		text += "1" if class_skill_usable(row[0], row[1], row[2], row[3], row[4]) else "0"
	text += "|"
	for row: Array in [[103001, 1030, 109], [103001, 1030, 110], [109015, 1090, 110], [103001, 1030, 209], 
			[109001, 1090, 103], [102003, 1020, 107], [102003, 1020, 208], [102003, 1020, 105], [102003, 1020, 0], 
			[109001, 1090, 109], [500031, 0, 109], [0, 0, 109], [123456, 1090, 110], [111654, 1116, 112]]:
		text += "%d," % class_counterpart(row[0], row[1], row[2])
	text += "|"
	var table: = {103001: 1030, 109001: 1090, 110001: 1100, 103777: 1030, 102003: 1020, 107003: 1070, 109777: 1095}
	var need_skill_of: = func(skill_id: int) -> int:
		return int(table.get(skill_id, -1))
	for row: Array in [[103001, 109], [103001, 110], [109001, 103], [103777, 109], [102003, 107], [102003, 108], 
			[102003, 105], [500031, 107], [0, 107]]:
		text += "%d," % fitted_skill(row[0], row[1], need_skill_of)
	return text



static func has_type_interval(magic_id: int, magic_type: int) -> bool:
	return magic_id < GameData.ITEM_MAGIC_ID_MIN and magic_type >= 1 and magic_type <= 7



static func is_type_gate_open(remaining: float, cast_seconds: float) -> bool:
	return remaining <= cast_seconds






const HELD_EARLY_USE_SKILLS: Array[int] = [112802, 212802]

static func holds_early_use(magic_id: int) -> bool:
	return HELD_EARLY_USE_SKILLS.has(magic_id)



static func timer_tick(frame: float, since_set: float) -> float:
	return clampf(since_set, 0.0, maxf(frame, 0.0))





const POTION_GROUP_COOLDOWN: = 2.0










const HP_SCROLL_1000_MAGIC: = 500032
const HP_SCROLL_1500_MAGIC: = 500033
const HP_SCROLL_1000_SMALL_MAGIC: = 500048


const HP_SCROLL_1000_GIFT_MAGIC: = KoGiftItemRules.MAGIC_HP_1000

const HP_SCROLL_SHARED_WAIT: = 180.0


static func shares_hp_scroll_wait(magic_id: int) -> bool:
	return magic_id == HP_SCROLL_1000_MAGIC or magic_id == HP_SCROLL_1500_MAGIC\
	or magic_id == HP_SCROLL_1000_SMALL_MAGIC or magic_id == HP_SCROLL_1000_GIFT_MAGIC







static func is_positive_max_pool_buff(max_hp: int, max_hp_pct: int, max_mp: int, max_mp_pct: int) -> bool:
	if max_hp > 0 or max_mp > 0:
		return true
	var hp_pct: = max_hp_pct if max_hp_pct > 0 else 100
	var mp_pct: = max_mp_pct if max_mp_pct > 0 else 100
	return hp_pct >= 100 and mp_pct >= 100 and (hp_pct > 100 or mp_pct > 100)








static func is_positive_hit_rate_buff(moral: int) -> bool:
	return not is_attack_moral(moral)


const ICON_LOCK_NONE: = 0

const ICON_LOCK_SWEEP: = 1

const ICON_LOCK_DIM: = 2





static func icon_lock_display(started_lock: bool, own_left: float, lock_left: float) -> int:
	if lock_left <= 0.0 or lock_left <= own_left:
		return ICON_LOCK_NONE
	if started_lock:
		return ICON_LOCK_SWEEP
	return ICON_LOCK_NONE if own_left > 0.0 else ICON_LOCK_DIM


const SKILL_MORAL_ENEMY: = 7
const SKILL_MORAL_AREA_ENEMY: = 10


const SKILL_MORAL_SELF_AREA: = 13
const SKILL_MORAL_NPC: = 5
const SKILL_MORAL_ALL: = 8




static func is_attack_moral(moral: int) -> bool:
	return moral == SKILL_MORAL_ENEMY or moral == SKILL_MORAL_AREA_ENEMY\
	or moral == SKILL_MORAL_SELF_AREA or moral == SKILL_MORAL_NPC or moral == SKILL_MORAL_ALL


const DIRECT_TYPE_HP: = 1
const DIRECT_TYPE_MP: = 2
const DIRECT_TYPE_HP_PERCENT: = 5

const DIRECT_TYPE_HP_DRAIN: = 9





static func is_recovery_item(magic_id: int, magic_type: int, moral: int, direct_type: int, 
		first_amount: int, time_amount: int) -> bool:
	return magic_id >= GameData.ITEM_MAGIC_ID_MIN and magic_type == 3\
	and moral != SKILL_MORAL_ENEMY and moral != SKILL_MORAL_AREA_ENEMY\
	and (direct_type == DIRECT_TYPE_HP or direct_type == DIRECT_TYPE_MP
		or direct_type == DIRECT_TYPE_HP_PERCENT)\
		and (first_amount > 0 or time_amount > 0)



const SKILL_TYPE_INTERVAL_INSTANT_HEAL: = 0.1



const INSTANT_HEAL_GAP_SLOT: = 0


const NO_GAP_SLOT: = -1





static func is_instant_heal(magic_id: int, magic_type: int, moral: int, cast_time: int, 
		recast_time: int, direct_type: int, first_amount: int) -> bool:
	return magic_id < GameData.ITEM_MAGIC_ID_MIN and magic_type == 3\
	and moral != SKILL_MORAL_ENEMY and moral != SKILL_MORAL_AREA_ENEMY\
	and cast_time == 0 and recast_time == 0\
	and direct_type == DIRECT_TYPE_HP and first_amount > 0










static func type_gap_slot(magic_id: int, magic_type: int, instant_heal: bool) -> int:
	if not has_type_interval(magic_id, magic_type):
		return NO_GAP_SLOT
	return INSTANT_HEAL_GAP_SLOT if instant_heal else magic_type



static func type_gap_slots(magic_id: int, type1: int, type2: int, instant_heal: bool) -> Array[int]:
	var first: = type_gap_slot(magic_id, type1, instant_heal)
	var second: = type_gap_slot(magic_id, type2, instant_heal)
	var slots: Array[int] = [first, second if second != first else NO_GAP_SLOT]
	return slots


static func type_interval(instant_heal: bool) -> float:
	return SKILL_TYPE_INTERVAL_INSTANT_HEAL if instant_heal else SKILL_TYPE_INTERVAL




static func is_rapid_spell(magic_id: int, magic_type: int, moral: int, cast_time: int, 
		recast_time: int) -> bool:
	return magic_id < GameData.ITEM_MAGIC_ID_MIN and magic_type == 3\
	and (moral == SKILL_MORAL_ENEMY or moral == SKILL_MORAL_AREA_ENEMY) and cast_time > 0\
	and recast_time == 0






static func is_read_heal(magic_id: int, magic_type: int, moral: int, cast_time: int, 
		direct_type: int, first_amount: int, time_amount: int) -> bool:
	return magic_id < GameData.ITEM_MAGIC_ID_MIN and magic_type == 3\
	and moral != SKILL_MORAL_ENEMY and moral != SKILL_MORAL_AREA_ENEMY and cast_time > 0\
	and direct_type == DIRECT_TYPE_HP and (first_amount > 0 or time_amount > 0)






static func is_drain_spell(magic_id: int, magic_type: int, moral: int, cast_time: int, 
		direct_type: int) -> bool:
	return magic_id < GameData.ITEM_MAGIC_ID_MIN and magic_type == 3\
	and (moral == SKILL_MORAL_ENEMY or moral == SKILL_MORAL_AREA_ENEMY) and cast_time > 0\
	and direct_type == DIRECT_TYPE_HP_DRAIN










static func is_mage_attack_spell(magic_id: int, magic_type: int, moral: int, cast_time: int) -> bool:
	var skill_class: = magic_id / 1000
	return (skill_class == 103 or skill_class == 109 or skill_class == 110 or skill_class == 203
		or skill_class == 209 or skill_class == 210)\
		and magic_type == 3 and (moral == SKILL_MORAL_ENEMY or moral == SKILL_MORAL_AREA_ENEMY)\
		and cast_time > 0



static func cast_leaves_no_gap(rapid_spell: bool, read_heal: bool, drain_spell: bool) -> bool:
	return rapid_spell or read_heal or drain_spell


const MAGIC_TYPE_STEALTH: = 9








static func is_stealth_skill(magic_id: int, magic_type: int) -> bool:
	return magic_id < GameData.ITEM_MAGIC_ID_MIN and magic_type == MAGIC_TYPE_STEALTH











static func is_priest_read_skill(magic_id: int, cast_time: int) -> bool:
	return is_priest_skill(magic_id) and cast_time > 0












static func is_warp_skill(magic_id: int, magic_type: int) -> bool:
	return magic_id < GameData.ITEM_MAGIC_ID_MIN and magic_type == WARP_MAGIC_TYPE





static func cast_leaves_no_lock(no_gap: bool, mage_attack_spell: bool, stealth_skill: bool, 
		priest_read_skill: bool, warp_skill: bool) -> bool:
	return no_gap or mage_attack_spell or stealth_skill or priest_read_skill or warp_skill



static func cast_tail_holds_attack(drain_spell: bool) -> bool:
	return not drain_spell








static func can_retarget_while_reading(read_heal: bool) -> bool:
	return read_heal




static func own_fail_is_of_sent_cast(sent_casts_of_skill: int) -> bool:
	return sent_casts_of_skill > 0


const SKILL_MORAL_SELF: = 1
const SKILL_MORAL_FRIEND_OR_SELF: = 2


const SKILL_MORAL_ONE_FRIEND_LAST: = 4
const SKILL_MORAL_PARTY_ALL: = 6





static func lands_on_caster(moral: int, target_is_caster: bool, target_found: bool, target_chosen: bool, 
		party_member_selected: bool) -> bool:
	if moral == SKILL_MORAL_SELF or moral == SKILL_MORAL_PARTY_ALL:
		return true
	if moral == SKILL_MORAL_FRIEND_OR_SELF:
		return target_is_caster or not target_found
	if moral == SKILL_MORAL_PARTY_MEMBER:
		return target_is_caster or ( not target_chosen and not party_member_selected)
	return false







static func repeats_running_heal_over_time(magic_type: int, moral: int, time_amount: int, 
		holder_has_heal_over_time: bool) -> bool:
	return magic_type == 3 and time_amount > 0 and holder_has_heal_over_time and moral <= SKILL_MORAL_ONE_FRIEND_LAST










static func is_party_heal_over_time(magic_type: int, moral: int, time_amount: int) -> bool:
	return magic_type == 3 and moral == SKILL_MORAL_PARTY_ALL and time_amount > 0



static func own_cooldown_seconds(recast_time: int, magic_type: int, moral: int, time_amount: int, 
		duration: int) -> float:
	var recast: = recast_time / 10.0
	if not is_party_heal_over_time(magic_type, moral, time_amount):
		return recast
	return maxf(recast, float(duration))







const SKILL_GAP: = 0.3
const SKILL_GAP_ARCHERY: = 0.1
const SKILL_GAP_RAPID: = 0.0



static func gap_after_cast(rapid: bool, archery: bool) -> float:
	if rapid:
		return SKILL_GAP_RAPID
	return SKILL_GAP_ARCHERY if archery else SKILL_GAP







static func auto_shot_far_notice_due(now: float, said_at: float, interval: float) -> bool:
	return said_at < 0.0 or now >= said_at + interval














const SKILL_QUEUE_SECONDS: = 2.0


static func is_queued_skill_fresh(age: float) -> bool:
	return age <= SKILL_QUEUE_SECONDS





static func queued_skill_age_after(age: float, delta: float, unlocked: bool) -> float:
	return age + maxf(delta, 0.0) if unlocked else age




























const ARROW_PRESS_WINDOW: = 0.3







static func queues_when_locked(has_cast_animation: bool, stunned: bool, archery: bool, lock_left: float) -> bool:
	return has_cast_animation and not stunned and ( not archery or lock_left <= ARROW_PRESS_WINDOW)









static func press_takes_over_auto_shot(auto_shot_read: bool, archery: bool, same_skill: bool, cooldown_left: float) -> bool:
	return auto_shot_read and archery and not same_skill and cooldown_left <= 0.0


















const OWN_PRESS_QUEUE_WINDOW: = 0.5






static func own_recast_lock_left(read_left: float, gap: float, interval: float, cast_seconds: float) -> float:
	return maxf(read_left, 0.0) + maxf(gap, maxf(interval - cast_seconds, 0.0))





static func own_press_takes_queue(reading_itself: bool, lock_left: float) -> bool:
	return not reading_itself or lock_left <= OWN_PRESS_QUEUE_WINDOW








static func queued_skill_drops_on_move(cast_time: int) -> bool:
	return cast_time > 0


































const MOVE_TAP_SECONDS: = 0.25



















static func move_tap_free_class(represent: int) -> bool:
	return represent == GameData.REPRESENT_WIZARD or represent == GameData.REPRESENT_PRIEST









const WARP_SKILL_TABLE: = 8



const MOVE_TAP_WINDOW: = ARROW_STEP_WINDOW






static func move_tap_window_after(leaves_no_lock: bool) -> float:
	return MOVE_TAP_WINDOW if leaves_no_lock else 0.0








static func casting_holds_move_tap(tap_window: float, reading: bool, arrow_read: bool, warp_read: bool, 
		free_class: bool, genie: bool) -> bool:
	return not genie and not free_class and not arrow_read and not warp_read and (tap_window > 0.0 or reading)


static func move_tap_held_back(held_seconds: float) -> bool:
	return held_seconds < MOVE_TAP_SECONDS















static func held_walk_waits_for_read(reading: bool, genie: bool) -> bool:
	return reading and not genie





















































const ARROW_STEP_WINDOW: = 0.5






















static func move_in_arrow_chain(window_left: float, chain_read: bool) -> bool:
	return window_left > 0.0 or chain_read



static func read_joins_arrow_chain(archery: bool, window_left: float) -> bool:
	return archery and window_left > 0.0


























static func move_takes_back_read(auto_shot: bool, path_move: bool, again: bool) -> bool:
	return auto_shot and not path_move and not again



static func read_taken_back_before(taken_back: int, reading: int) -> bool:
	return reading > 0 and taken_back == reading





static func step_comes_after_release(casting_time: float, needed: float, frame: float) -> bool:
	var step: = maxf(frame, 0.0)
	return read_done(casting_time + step, needed, step, true)







static func resting_press_takes_queue(cooldown_left: float, lock_left_min: float, queued_ready: bool) -> bool:
	return not queued_ready or cooldown_left <= lock_left_min







const READ_EARLY_MAX: = 0.05

static func read_done(casting_time: float, needed: float, frame: float, archery: bool) -> bool:
	if archery:
		return casting_time + minf(maxf(frame, 0.0) * 0.5, READ_EARLY_MAX) >= needed
	return casting_time >= needed








static func arrow_read_tick(frame: float, since_start: float) -> float:
	return clampf(since_start, 0.0, maxf(frame, 0.0))





static func release_offset(read_start: float, read_end: float, read_fps: float, 
		release_start: float) -> float:
	if read_fps <= 0.0 or release_start <= read_start or release_start > read_end:
		return 0.0
	return (release_start - read_start) / read_fps






static func draw_clip_speed(blend: float, release_at: float, read_seconds: float) -> float:
	if release_at <= 0.0 or read_seconds <= 0.0:
		return 1.0
	return (maxf(blend, 0.0) + release_at) / read_seconds















const ARROW_DRAWN_PERCENT_BOW: = 53
const ARROW_DRAWN_PERCENT_CROSSBOW: = 74


static func shoots_quarrel(right_class: int, left_class: int) -> bool:
	return right_class == GameData.ITEM_CLASS_BOW_CROSS or left_class == GameData.ITEM_CLASS_BOW_CROSS


static func arrow_drawn_seconds(read_seconds: float, crossbow: bool) -> float:
	return read_seconds * (ARROW_DRAWN_PERCENT_CROSSBOW if crossbow else ARROW_DRAWN_PERCENT_BOW) / 100.0



static func arrow_release_table() -> String:
	var text: = "%d,%d|" % [ARROW_DRAWN_PERCENT_BOW, ARROW_DRAWN_PERCENT_CROSSBOW]
	var hands: Array[int] = [GameData.ITEM_CLASS_BOW, GameData.ITEM_CLASS_BOW_CROSS, 0]
	for right in hands:
		for left in hands:
			text += "1" if shoots_quarrel(right, left) else "0"
	text += "|"
	for read: float in [1.1, 0.7, 2.2]:
		for crossbow: bool in [false, true]:
			text += "%d," % roundi(arrow_drawn_seconds(read, crossbow) * 1000.0)
	return text




















const SKILL_CLIP_NONE: = 0
const SKILL_CLIP_READING: = 1
const SKILL_CLIP_REST: = 2



const CAST_END_STANDING: = 0






static func cast_clip_plays_out(read_heal: bool, spell_fit: bool, clip: int, end_animation: int, 
		rest_seconds: float, end_animation_seconds: float) -> bool:
	return (read_heal or spell_fit) and clip == SKILL_CLIP_READING and end_animation == CAST_END_STANDING\
	and rest_seconds > 0.0 and rest_seconds <= end_animation_seconds




static func end_animation_start(rest_seconds: float, end_animation_seconds: float) -> float:
	if rest_seconds <= 0.0:
		return 0.0
	return rest_seconds if rest_seconds < end_animation_seconds else end_animation_seconds






static func strike_frame_counts(clip: int, spell_fit: bool) -> bool:
	return clip != SKILL_CLIP_REST and not (spell_fit and clip == SKILL_CLIP_READING)





static func cast_clip_table() -> String:
	var clips: Array[int] = [SKILL_CLIP_NONE, SKILL_CLIP_READING, SKILL_CLIP_REST]
	var text: = ""
	for kind: Array in [[false, false], [true, false], [false, true]]:
		for clip: int in clips:
			for end_animation: int in [0, 27, 3]:
				for rest: float in [0.0, 0.3, 1.667, 1.7]:
					text += "1" if cast_clip_plays_out(kind[0], kind[1], clip, end_animation, rest, 1.667) else "0"
		text += "/"

	text += "|"
	for pair: Array in [[0.0, 1.667], [0.3, 1.667], [1.667, 1.667], [2.0, 1.667], [0.5, 0.103], [-1.0, 1.667]]:
		text += "%.3f," % end_animation_start(pair[0], pair[1])

	text += "|"
	for spell_fit: bool in [false, true]:
		for clip: int in clips:
			text += "1" if strike_frame_counts(clip, spell_fit) else "0"
	return text



















const SKILL_CLIP_STRIKE: = 3




static func strike_outlasts(magic_type: int, moral: int, cast_time: int, clip: int, rest_seconds: float) -> bool:
	return clip == SKILL_CLIP_STRIKE and rest_seconds > 0.0 and magic_type == 3 and cast_time == 0\
	and not is_attack_moral(moral)



static func strike_outlasts_table() -> String:
	var text: = ""
	for magic_type: int in [3, 1, 4]:
		for moral: int in [SKILL_MORAL_SELF, SKILL_MORAL_FRIEND_OR_SELF, SKILL_MORAL_ENEMY, SKILL_MORAL_AREA_ENEMY]:
			for cast_time: int in [0, 15]:
				for clip: int in [SKILL_CLIP_NONE, SKILL_CLIP_READING, SKILL_CLIP_REST, SKILL_CLIP_STRIKE]:
					for rest: float in [0.0, 0.3]:
						text += "1" if strike_outlasts(magic_type, moral, cast_time, clip, rest) else "0"
		text += "/"
	return text
















const SPELL_FIT_CLIP: = 16




static func spell_clip_fits_read(magic_id: int, magic_type: int, moral: int, cast_time: int, 
		animation_id: int) -> bool:
	return magic_id < GameData.ITEM_MAGIC_ID_MIN and magic_type == 3\
	and (moral == SKILL_MORAL_ENEMY or moral == SKILL_MORAL_AREA_ENEMY) and cast_time > 0\
	and animation_id == SPELL_FIT_CLIP



static func total_attack_speed(speed_buff: int, berserker: int) -> int:
	return 100 + (speed_buff - 100 if speed_buff > 0 else 0) + (berserker - 100 if berserker > 0 else 0)




static func effective_speed(speed: int, speed2: int) -> int:
	var a: = speed if speed > 0 else 100
	var b: = speed2 if speed2 > 0 else 100
	var low: = mini(a, b)
	return low if low < 100 else maxi(a, b)










































const TYPE4_DATA_RESULT: = 1
const TYPE4_DATA_DURATION: = 3
const TYPE4_DATA_SPEED: = 5

const BUFF_TYPE_SPEED: = 6
const BUFF_TYPE_SPEED2: = 40


static func is_speed_buff_type(buff_type: int) -> bool:
	return buff_type == BUFF_TYPE_SPEED or buff_type == BUFF_TYPE_SPEED2




static func type4_landed(result: int, duration: int) -> bool:
	return result == 1 and duration > 0










static func slow_mark_until(current_until: float, now: float, buff_type: int, result: int, duration: int, 
		speed: int) -> float:
	if not is_speed_buff_type(buff_type) or not type4_landed(result, duration) or speed <= 0 or speed >= 100:
		return current_until
	return now + float(duration)


static func slow_mark_holds(until: float, now: float) -> bool:
	return now < until






static func type4_applied_speed(buff_type: int, packet_speed: int, table_speed: int) -> int:
	var speed: = packet_speed if packet_speed > 0 else table_speed
	return 100 if buff_type == BUFF_TYPE_SPEED2 and speed > 100 else speed



static func type1_runs_second_type(target_alive_after_swing: bool) -> bool:
	return target_alive_after_swing


static func type1_sends_own_packet(type2: int, runs_second_type: bool) -> bool:
	return type2 == 0 or type2 == 1 or not runs_second_type




static func speed_debuff_table() -> String:
	var text: = ""
	for pair: Array in [[1, 10], [0, 0], [0, -104], [1, 0], [1, -104], [5, 10]]:
		text += "1" if type4_landed(pair[0], pair[1]) else "0"

	text += "|"
	for row: Array in [[6, 150, 0], [6, 0, 150], [40, 50, 0], [40, 150, 50], [40, 0, 50], [40, 100, 50]]:
		text += "%d," % type4_applied_speed(row[0], row[1], row[2])

	text += "|"
	for type2: int in [0, 1, 3, 4]:
		for runs: bool in [false, true]:
			text += "1" if type1_sends_own_packet(type2, runs) else "0"

	text += "|"
	text += "1" if type1_runs_second_type(false) else "0"
	text += "1" if type1_runs_second_type(true) else "0"

	text += "|%d,%d,%d" % [TYPE4_DATA_RESULT, TYPE4_DATA_DURATION, TYPE4_DATA_SPEED]
	return text

























const LIGHTNING_ATTRIBUTE: = 3

const TYPE3_DATA_STUN: = 1


const STUN_SECONDS: = 3.0

static func type3_stuns(attribute: int, told_stun: int) -> bool:
	return attribute == LIGHTNING_ATTRIBUTE and told_stun == 1



static func lightning_stun_table() -> String:
	var text: = ""
	for attribute: int in [3, 1]:
		for told: int in [0, 1, 2]:
			text += "1" if type3_stuns(attribute, told) else "0"

	text += "|%d,%d|%d" % [TYPE3_DATA_STUN, LIGHTNING_ATTRIBUTE, int(STUN_SECONDS)]
	return text














static func is_priest_skill(magic_id: int) -> bool:
	var skill_class: = magic_id / 1000
	return skill_class == 104 or skill_class == 111 or skill_class == 112 or skill_class == 204\
	or skill_class == 211 or skill_class == 212


const HIT_BROKE_NOTHING: = 0
const HIT_BROKE_ENDS_READ: = 1
const HIT_BROKE_IS_ECHO: = 2








static func hit_broke_read_action(own_echo: bool, sent_uses: int, reading_it: bool) -> int:
	if own_echo:
		return HIT_BROKE_IS_ECHO
	if sent_uses > 0:
		return HIT_BROKE_NOTHING
	return HIT_BROKE_ENDS_READ if reading_it else HIT_BROKE_NOTHING



static func hit_broke_read_contract() -> String:
	return "%d|%d|%d" % [FAIL_DETAIL_HIT_BROKE_READ, Op.SKILLMAGIC_FAIL_CASTING, Op.SKILLMAGIC_FAIL_UNUSED]


const FLYING_LIFETIME: = 8.0


const SIDE_ARROW_ANGLE: = PI / 12.0






static func side_arrow_angle(step: int, side: int) -> float:
	return float(side * step) * SIDE_ARROW_ANGLE



const OWN_FAIL_ECHO_SECONDS: = 3.0


const SENT_CAST_ANSWER_SECONDS: = OWN_FAIL_ECHO_SECONDS











static func own_fail_echo_at(echoes: Array, skill_id: int, to_me: bool) -> int:
	if not to_me:
		return -1
	for index in echoes.size():
		if int((echoes[index] as Array)[0]) == skill_id:
			return index
	return -1



static func own_fail_echoes_alive(echoes: Array, now: float) -> Array:
	return echoes.filter( func(echo: Array) -> bool: return now - float(echo[2]) <= OWN_FAIL_ECHO_SECONDS)



static func shows_item_count(countable: int, item_class: int) -> bool:
	return countable != 0 or item_class == GameData.ITEM_CLASS_CONSUMABLE






static func is_repairable_item(item_class: int, table_durability: int) -> bool:
	return table_durability > 1 and item_class != GameData.ITEM_CLASS_CONSUMABLE


static func is_melee_weapon_group(group: int) -> bool:
	return group >= 2 and group <= 5


const WEAPON_GROUP_SHIELD: = 6









const WEAPON_DEFENSE_DIVISOR: = 200


const WEAPON_DEFENSE_MAX: = 200

enum WeaponDefenseKind{NONE, DAGGER, SWORD, AXE, MACE, SPEAR, BOW}



static func weapon_defense_kind_of_group(group: int) -> int:
	match group:
		1:
			return WeaponDefenseKind.DAGGER
		2:
			return WeaponDefenseKind.SWORD
		3:
			return WeaponDefenseKind.AXE
		4:
			return WeaponDefenseKind.MACE
		5:
			return WeaponDefenseKind.SPEAR
		7:
			return WeaponDefenseKind.BOW
	return WeaponDefenseKind.NONE



static func after_weapon_defense(damage: int, defense: int) -> int:
	if damage <= 0:
		return damage
	var counted: = clampi(defense, 0, WEAPON_DEFENSE_MAX)
	@warning_ignore("integer_division")
	return damage - damage * counted / WEAPON_DEFENSE_DIVISOR


static func health_taken(damage: int) -> int:
	return damage if damage > 0 else 0





static func after_hand_weapon_defenses(damage: int, right: int, left: int) -> int:
	return after_weapon_defense(after_weapon_defense(damage, right), left)



static func weapon_defense_table() -> String:
	var text: = ""
	for group: int in range(14):
		text += "%d" % weapon_defense_kind_of_group(group)
	text += "|"
	for damage: int in [-1, 0, 1, 1000]:
		for defense: int in [-5, 0, 8, 72, 200, 272, 332]:
			text += "%d," % after_weapon_defense(damage, defense)
	text += "|"
	for damage: int in [-1, 0, 1, 250]:
		text += "%d," % health_taken(damage)
	text += "|"
	for damage: int in [-1, 1000]:
		for hands: Array in [[0, 0], [72, 0], [0, 72], [72, 72], [22, 22], [200, 0], [0, 332], [-5, 8]]:
			text += "%d," % after_hand_weapon_defenses(damage, hands[0], hands[1])
	return text






static func melee_skill_weapons_fit(skill_tree: int, right_group: int, left_group: int) -> bool:
	if skill_tree == 1055 or skill_tree == 2055:
		return (right_group == 0 or is_melee_weapon_group(right_group))\
		and (left_group == 0 or is_melee_weapon_group(left_group)
			or left_group == WEAPON_GROUP_SHIELD)
	if skill_tree == 1056 or skill_tree == 2056:
		return left_group == 0 and (right_group == 0 or is_melee_weapon_group(right_group))
	return true
