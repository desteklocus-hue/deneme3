extends Node3D










const WALK_SPEED: = 1.5
const RUN_MULTIPLIER: = 3.0

const LOOT_PICKUP_RANGE: = 20.0
const LOOT_APPROACH_STOP_RANGE: = 17.0


const ROTATE_PACKET_INTERVAL: = 4.0


const ROTATE_KEY_SPEED: = PI / 3.0

const ATTACK_INTERVAL_NAKED: = 1.0

const TARGET_HP_INTERVAL: = 2.0

const QUEST_LIST_INTERVAL: = 3.0


const NPC_EVENT_RANGE_FACTOR: = 3.0





const CAMERA_DISTANCE: = 7.0
const CAMERA_DISTANCE_MIN: = 2.0






const CAMERA_ZOOM_OUT_SCALE: = 1.25
const CAMERA_DISTANCE_MAX: = 10.0 * CAMERA_ZOOM_OUT_SCALE



const CAMERA_DISTANCE_MOBILE: = 18.0
const CAMERA_DISTANCE_MAX_MOBILE: = 20.0
const CAMERA_PITCH: = PI / 180.0 * 25.0
const CAMERA_PITCH_MIN: = PI / 180.0 * 10.0



const CAMERA_PITCH_HIGH: = PI / 180.0 * 70.0
const CAMERA_PITCH_LOW: = - PI / 180.0 * 50.0


const CAMERA_ZOOM_MIN: = 0.4
const CAMERA_ZOOM_MAX: = 1.6 * CAMERA_ZOOM_OUT_SCALE

const CAMERA_FOV: = PI / 180.0 * 70.0

const CAMERA_NEAR: = 0.5
const CAMERA_TARGET_HEIGHT: = 1.2


const NOTICE_COLOR: = Color(1.0, 1.0, 0.0)


const HELP_PM_LINE: = "Oyunla ilgili her sorunuz icin \"yardim\" adli oyuncuya PM atabilirsiniz."

const ERROR_COLOR: = Color8(255, 59, 59)

const LOOT_COLOR: = Color8(155, 155, 255)

const LOYALTY_COLOR: = Color8(162, 160, 200)

const HP_LOST_COLOR: = Color8(255, 59, 59)
const HP_RECOVER_COLOR: = Color8(101, 101, 255)

const EXP_COLOR: = Color8(255, 255, 0)


const INFO_RECRUIT_COLOR: = Color8(0, 255, 0)
const INFO_MERCHANT_COLOR: = Color8(255, 255, 0)
const INFO_GM_NPC_COLOR: = Color8(0, 255, 0)

const TARGET_COLOR_ENEMY_USER: = Color8(255, 64, 64)
const TARGET_COLOR_ALLY_USER: = Color8(107, 159, 255)
const TARGET_COLOR_ENEMY_NPC: = Color8(255, 96, 96)
const TARGET_COLOR_ALLY_NPC: = Color8(16, 100, 255)

const MINIMAP_ENEMY_NPC_COLOR: = Color8(128, 0, 0)
const MINIMAP_ALLY_NPC_COLOR: = Color8(0, 160, 255)
const MINIMAP_ENEMY_USER_COLOR: = Color8(255, 64, 64)
const MINIMAP_PARTY_COLOR: = Color8(255, 255, 0)
const MINIMAP_ALLY_USER_COLOR: = Color8(0, 64, 255)



const IDS_ERR_GOTO_TOWN_OUT_OF_HP: = 1903
const IDS_REGENERATION: = 3701

const IDS_CONFIRM_EXECUTE_OPTION: = 6524
const IDS_CMD_WHISPER: = 8000
const IDS_CMD_TOWN: = 8001
const IDS_CMD_TRADE: = 8200
const IDS_CMD_PARTY: = 8400
const IDS_CMD_LEAVEPARTY: = 8401
const IDS_CMD_FORBIDPARTY: = 8403
const IDS_CMD_PERMITPARTY: = 8404
const IDS_CMD_PARTYLEADER: = 8405
const IDS_CMD_FORBIDTRADE: = 8201
const IDS_CMD_PERMITTRADE: = 8202
const IDS_PARTY_PROMOTE_CONFIRM: = 13721
const IDS_PARTY_PROMOTED: = 13722
const IDS_PARTY_PROMOTE_NO_TARGET: = 13723

const IDS_SKILL_FAIL_NO_PARTY: = 13726
const IDS_CMD_RECRUITPARTY: = 8402
const IDS_CMD_EXIT: = 8002

const IDS_CMD_GREETING: = 8003
const IDS_CMD_PROVOKE: = 8006
const IDS_CMD_GAME_SAVE: = 8009
const IDS_CMD_JOINCLAN: = 8600
const IDS_CMD_WITHDRAWCLAN: = 8601
const IDS_CMD_FIRECLAN: = 8602
const IDS_CMD_COMMAND: = KoCommandChatRules.TEXT_COMMAND
const IDS_CMD_MOUNT: = KoCommanderMountRules.TEXT_COMMAND
const IDS_CMD_APPOINTVICECHIEF: = 8606
const IDS_CMD_ADDFRIEND: = 13007
const IDS_REQUEST_GAME_SAVE: = 6525

const IDS_CONNECTION_CLOSED: = 1601

const IDS_MSG_FMT_EXP_GET: = 3007
const IDS_MSG_FMT_EXP_LOST: = 3008
const IDS_MSG_FMT_HP_LOST: = 3009
const IDS_MSG_FMT_HP_RECOVER: = 3010
const IDS_MSG_FMT_MP_RECOVER: = 3011
const IDS_MSG_FMT_MP_USE: = 3012
const IDS_MSG_FMT_SP_RECOVER: = 3013
const IDS_MSG_FMT_SP_USE: = 3014
const IDS_MSG_FMT_TARGET_HP_LOST: = 3016
const IDS_MSG_FMT_TARGET_HP_RECOVER: = 3017

const IDS_WANT_PARTY_MEMBER: = 6123

const IDS_PARTY_BBS_REGISTER: = 6300
const IDS_PARTY_BBS_REGISTER_CANCEL: = 6301

const IDS_HELP_TIP1: = 5001
const IDS_HELP_TIP_ALL: = 5034

const IDS_CONNECTING_PLEASE_WAIT: = 6609

const IDS_EXITING_GAME_IN_X_SECONDS: = 7632
const IDS_EXITING_GAME_CANCELED: = 7633
const IDS_CANNOT_EXIT_DURING_A_BATTLE: = 7634
const IDS_DELAY_GAME_SAVE: = 6526
const IDS_PERSONAL_TRADE_REQUEST: = 3503
const IDS_PERSONAL_TRADE_FMT_WAIT: = 3501
const IDS_PERSONAL_TRADE_PERMIT: = 3502
const IDS_OTHER_PER_TRADE_ID_NO: = 6311


const IDS_PER_TRADE_DECIDE_CONFIRM: = 7655
const IDS_PARTY_DESTROY: = 3404
const IDS_PARTY_INSERT: = 3405
const IDS_PARTY_CONFIRM_DISCHARGE: = 3402
const IDS_PARTY_CONFIRM_LEAVE: = 3403
const IDS_PARTY_INVITE: = 3411
const IDS_PARTY_INVITE_FAILED: = 3412
const IDS_PARTY_LEAVE: = 3414
const IDS_PARTY_PERMIT: = 3415

const PARTY_INVITE_BOX: = "party"
const IDS_ERR_REQUEST_NPC_EVENT_SO_FAR: = 6116
const IDS_TRANSACTION_OK_CANCEL_MESSAGE: = 11500

const IDS_TRANSACTION_BUY_CONFIRM: = 13300
const IDS_TRANSACTION_BUY_COUNT_CONFIRM: = 13301

const IDS_MANY_COUNTABLE_ITEM_BUY_FAIL: = 1701
const IDS_MANY_COUNTABLE_ITEM_GET_MANY: = 1703
const IDS_SMALL_COUNTABLE_ITEM_BUY_FAIL: = 1705
const IDS_SMALL_COUNTABLE_ITEM_GET_MANY: = 1706
const IDS_CLAN_MAKE_SUCCESS: = 6505
const IDS_CLAN_WITHDRAW_SUCCESS: = 6509
const IDS_CLAN_WITHDRAW_FAIL: = 6510
const IDS_CLAN_JOIN_SUCCESS: = 6511
const IDS_CLAN_JOIN_REQ: = 6521
const IDS_CMD_MERCHANT: = 8203
const IDS_SKILL_FAIL_CASTING: = 4002
const IDS_SKILL_FAIL_DIFFURENTCLASS: = 4003
const IDS_SKILL_FAIL_EFFECTING: = 4004

const IDS_SKILL_FAIL_SAME_EFFECT: = 13600

const IDS_SIZE_ITEM_WHILE_DISGUISED: = 13757
const IDS_SKILL_FAIL_IMPROPER_ITEM: = 4005
const IDS_SKILL_FAIL_LACK_HP: = 4006
const IDS_SKILL_FAIL_LACK_ITEM: = 4007
const IDS_SKILL_FAIL_LACK_SP: = 4008
const IDS_SKILL_FAIL_BLOCKED: = 4010
const IDS_SKILL_FAIL_LACK_MP: = 3004
const IDS_EQUIP_YOUR_WEAPON: = 7658
const IDS_SKILL_USE: = 4402
const IDS_SKILL_POINT_BEFORE_CLASS_CHANGE: = 4101
const IDS_SKILL_POINT_EXTRA_NOT_EXIST: = 4102
const IDS_SKILL_POINT_NOT_YET: = 4103
const IDS_SKILL_UP_INVALID: = 4401
const IDS_ITEM_RECEIVED: = 7613
const IDS_DROPPED_NOAH_GET: = 6067
const IDS_DURABILITY_EXOAST: = 6068
const IDS_NOAH_CHANGE_GET: = 6088
const IDS_NOAH_CHANGE_LOST: = 6089
const IDS_NOAH_CHANGE_SPEND: = 6099
const IDS_ERR_REQUEST_OBJECT_EVENT_SO_FAR: = 1914
const IDS_WARP_ARRIVED_AT: = 6606
const IDS_WARP_MIN_LEVEL: = 6610
const IDS_WARP_NOT_DURING_WAR: = 6611
const IDS_WARP_NOT_DURING_CSW: = 6612
const IDS_WARP_NEED_LOYALTY: = 6613
const IDS_WARP_LEVEL_30_TO_50: = 7657
const IDS_WARP_DO_NOT_QUALIFY: = 7659
const IDS_TELEPORT_TO_X_NEED_Y_COINS: = 7612
const IDS_ITEM_GET_BY_RULE: = 6069
const IDS_PARTY_ITEM_GET: = 3413


const IDS_PARTY_LOOT_TURN: = 13759
const IDS_INV_ITEM_FULL: = 2301
const IDS_ITEM_TOOMANY_OR_HEAVY: = 1708
const IDS_FRIEND_ADDED: = 13000
const IDS_FRIEND_ADD_FAILED: = 13001
const IDS_FRIEND_LIST_FULL: = 13002
const IDS_FRIEND_NOT_FOUND: = 13003
const IDS_FRIEND_REMOVED: = 13004
const IDS_FRIEND_REMOVE_FAILED: = 13005
const IDS_FRIEND_ADD_NO_TARGET: = 13006
const IDS_CLAN_DENY_LOWLEVEL: = 6500
const IDS_CLAN_DENY_LOWGOLD: = 6501
const IDS_CLAN_DENY_INVALIDDAY: = 6502
const IDS_CLAN_DENY_ALREADYJOINED: = 6503
const IDS_CLAN_DENY_UNKNOWN: = 6504
const IDS_CLAN_WARNING_COST: = 6506
const IDS_CLAN_INPUT_NAME: = 6507
const IDS_CLAN_REINPUT_NAME: = 6508
const IDS_CLAN_DENY_INVALID_SERVER: = 6527
const IDS_REPAIR_LACK_GOLD: = 3801
const IDS_FMT_CONCURRENT_USER_COUNT: = 2101
const IDS_POINTINIT_NOT_ENOUGH_NOAH: = 6086
const IDS_POINTINIT_ALREADY: = 6087
const IDS_MSG_HASITEMINSLOT: = 6112
const IDS_TRADE_BBS_FAIL1: = 6305
const IDS_TRADE_BBS_FAIL2: = 6306
const IDS_TRADE_BBS_FAIL3: = 6307
const IDS_TRADE_BBS_FAIL4: = 6308
const IDS_TRADE_BBS_FAIL5: = 6309
const IDS_TRADE_BBS_FAIL6: = 6310
const IDS_TRADE_BBS_SELL_REGISTER: = 6302
const IDS_TRADE_BBS_PER_TRADE: = 6303
const IDS_TRADE_BBS_BUY_REGISTER: = 6304


const MAX_BBS_TITLE: = 20
const MAX_BBS_MESSAGE: = 40


const MARKET_BBS_REGISTER_FAILS: = {
	1: IDS_TRADE_BBS_FAIL1, 2: IDS_TRADE_BBS_FAIL2, 3: IDS_TRADE_BBS_FAIL4, 
}
const MARKET_BBS_TRADE_FAILS: = {
	1: IDS_TRADE_BBS_FAIL5, 2: IDS_TRADE_BBS_FAIL2, 3: IDS_TRADE_BBS_FAIL4, 
}

const IDS_LOYALTY_CHANGE_GET: = 6100
const IDS_LOYALTY_CHANGE_LOST: = 6104
const IDS_UPGRADE_SUCCEEDED: = 6700
const IDS_UPGRADE_FAILED: = 6701
const IDS_UPGRADE_CANNOT_PERFORM: = 6702
const IDS_UPGRADE_NEED_COINS: = 6703
const IDS_UPGRADE_NO_MATCH: = 6704

const IDS_UPGRADE_SCROLL_CLASS: = 13601

const IDS_PER_TRADE_ALREADY: = 13701


const UPGRADE_RESULT_TEXTS: = {
	Op.ITEM_UPGRADE_RESULT_SUCCEEDED: IDS_UPGRADE_SUCCEEDED, 
	Op.ITEM_UPGRADE_RESULT_FAILED: IDS_UPGRADE_FAILED, 
	Op.ITEM_UPGRADE_RESULT_TRADING: IDS_UPGRADE_CANNOT_PERFORM, 
	Op.ITEM_UPGRADE_RESULT_NEED_COINS: IDS_UPGRADE_NEED_COINS, 
	Op.ITEM_UPGRADE_RESULT_NO_MATCH: IDS_UPGRADE_NO_MATCH, 
	Op.ITEM_UPGRADE_RESULT_SCROLL_CLASS: IDS_UPGRADE_SCROLL_CLASS, 
}


const CLAN_COST: = 500000
const CLAN_LEVEL_LIMIT: = 20



const CLAN_CREATE_FAIL_TEXTS: = {
	Op.N3_SP_KNIGHTS_CREATE_FAIL_LOWLEVEL: IDS_CLAN_DENY_LOWLEVEL, 
	Op.N3_SP_KNIGHTS_CREATE_FAIL_LOWMONEY: IDS_CLAN_DENY_LOWGOLD, 
	Op.N3_SP_KNIGHTS_CREATE_FAIL_ALREADYJOINED: IDS_CLAN_DENY_ALREADYJOINED, 
	Op.N3_SP_KNIGHTS_CREATE_FAIL_INVALIDDAY: IDS_CLAN_DENY_INVALIDDAY, 
	Op.N3_SP_KNIGHTS_CREATE_FAIL_DBFAIL: IDS_CLAN_DENY_UNKNOWN, 
	Op.N3_SP_KNIGHTS_CREATE_FAIL_UNKNOWN: IDS_CLAN_DENY_UNKNOWN, 
	Op.N3_SP_KNIGHTS_CREATE_FAIL_INVALIDSERVER: IDS_CLAN_DENY_INVALID_SERVER, 
}


const FRIEND_REQUEST_INTERVAL: = 3000

const MAX_NAME_LENGTH: = 20


const ITEM_COUNT_CHANGE_NEW: = 100




const BASE_CLASSES: = [101, 102, 103, 104, 201, 202, 203, 204]



const FIRST_JOB_CLASSES: = [105, 107, 109, 111, 205, 207, 209, 211]
const IDS_COUNTABLE_ITEM_BUY_NOT_ENOUGH_MONEY: = 1702
const IDS_MERCHANT_OPEN_FAILED: = 13100
const IDS_MERCHANT_HIDDEN: = 13753
const IDS_MERCHANT_NO_ITEMS: = 13101
const IDS_MERCHANT_INVALID_PRICE: = 13102
const IDS_MERCHANT_STALL_OPENED: = 13103
const IDS_MERCHANT_STALL_CLOSED: = 13104
const IDS_MERCHANT_ITEM_SOLD: = 13105
const IDS_MERCHANT_BOUGHT: = 13107
const IDS_MERCHANT_INVENTORY_FULL: = 13108
const IDS_MERCHANT_ITEM_UNAVAILABLE: = 13109
const IDS_MERCHANT_STALL_GONE: = 13110
const IDS_MERCHANT_TOO_FAR: = 13112
const IDS_MERCHANT_GOLD_OVERFLOW: = 13114
const IDS_MERCHANT_ITEM_NOT_TRADABLE: = 13115

const IDS_MERCHANT_TOO_CLOSE: = 13116
const IDS_MERCHANT_NEAR_ANVIL: = 13117
const IDS_MERCHANT_NOT_MERCHANT: = 13111
const IDS_MERCHANT_CLOSE_CONFIRM: = 13113

const IDS_PER_TRADEING_OTHER: = 3504
const PER_TRADEING_OTHER_COLOR: = Color8(155, 155, 255)




const CHARSELECT_SCENE: = "res://scenes/charselect/charselect.tscn"




const MERCHANT_STALL_SHAPE: = "obj_counter"



const MERCHANT_BUY_STALL_SHAPE: = "obj_counter_buy"


const ITEM_BOX_SHAPE: = "itembox"

const ITEM_BOX_MARGIN: = 0.5
const MERCHANT_STALL_DISTANCE: = 0.9



const SOUND_RANGE_TO_SET: = 10.0
const SOUND_RANGE_TO_RELEASE: = 20.0

const OWN_NAME_COLOR: = Color8(100, 210, 255)





const PARTY_NAME_COLOR: = KoNameplate.PARTY_COLOR

const BALLOON_RANGE: = 4.0



const MERCHANT_RESULT_TEXTS: = {
	Op.MERCHANT_RESULT_NOT_ENOUGH_GOLD: IDS_COUNTABLE_ITEM_BUY_NOT_ENOUGH_MONEY, 
	Op.MERCHANT_RESULT_NO_SPACE: IDS_MERCHANT_INVENTORY_FULL, 
	Op.MERCHANT_RESULT_GOLD_OVERFLOW: IDS_MERCHANT_GOLD_OVERFLOW, 
	Op.MERCHANT_RESULT_SOLD_OUT: IDS_MERCHANT_ITEM_UNAVAILABLE, 
	Op.MERCHANT_RESULT_TOO_FAR: IDS_MERCHANT_TOO_FAR, 
	Op.MERCHANT_RESULT_INVALID_ITEM: IDS_MERCHANT_ITEM_NOT_TRADABLE, 
	Op.MERCHANT_RESULT_INVALID_PRICE: IDS_MERCHANT_INVALID_PRICE, 
	Op.MERCHANT_RESULT_TOO_CLOSE: IDS_MERCHANT_TOO_CLOSE, 
	Op.MERCHANT_RESULT_NEAR_NPC: IDS_MERCHANT_NEAR_ANVIL, 
	Op.MERCHANT_RESULT_TOTAL_OVER_CAP: KoStallValueRules.TEXT_TOTAL_OVER_CAP, 
}
const IDS_PER_TRADE_FAIL: = 6071

const IDS_WHISPER_HOW_TO: = 3031


const IDS_HELP_TRADE: = 8300

const IDS_HELP_PARTY: = 8500

const IDS_OTHER_NATION_USER: = 6516

const IDS_PARTY_OTHER_NATION: = 3407

const TRADE_TOO_FAR_TEXT: = "You are too far away to trade with this player."
const IDS_OTHER_PER_TRADE_CANCEL: = 6072


const EQUIP_SLOT_COUNT: = 14
const INVENTORY_SLOT_COUNT: = 28
const ITEM_SLOT_HAND_RIGHT: = 6
const ITEM_SLOT_HAND_LEFT: = 8


const STAT_ORDER: = ["str", "sta", "dex", "intel", "cha"]
const RESIST_ORDER: = ["fire", "cold", "lightning", "magic", "disease", "poison"]

var my_id: int = -1
var my_name: String = ""
var my_level: int = 0

var my_race: int = 0


var my_face: int = 0
var my_hair: int = 0


var knights_rank: int = 0

var my_class: int = 0


var my_rank: int = 0
var my_title: int = 0



var my_np_total_rank: int = KoNpRankRules.NOT_RANKED
var my_np_monthly_rank: int = KoNpRankRules.NOT_RANKED

var my_authority: int = Op.AUTHORITY_USER
var in_world: = false

var hp: int = 0
var max_hp: int = 0
var mp: int = 0
var max_mp: int = 0
var exp: int = 0
var max_exp: int = 0
var gold: int = 0


var bonus_points: int = 0
var loyalty: int = 0
var loyalty_monthly: int = 0


var can_trade_other_nation: = false


var zone_tariff: = 0


var premium_type: = 0

var premium_end_msec: = 0
var can_talk_other_nation: = false



var zone_ability_type: = Op.ZONE_ABILITY_PVP



var zone_invaded: = false
var attack: int = 0
var defense: int = 0

var stats: Dictionary = {}
var stat_bonuses: Dictionary = {}
var resists: Dictionary = {}



var equipped: Array = []
var inventory: Array = []




var knights_id: int = 0:
	set(value):
		knights_id = value
		_refresh_chief_mark(my_id)
var knights_name: String = ""
var knights_duty: int = 0:
	set(value):
		knights_duty = value
		_refresh_chief_mark(my_id)

		if _command_list != null:
			_command_list.set_commander(KoCommanderMountRules.shows_mount(value))
var knights_grade: int = 0


var alliance_id: int = 0

var my_cape: int = 0

var _knights_invite_from: = 0
var _knights_invite_clan: = 0



var party_members: Array = []
var _party_invite_pending: = false


var _party_invites_out: = 0




var _my_party_leader: = false



var warehouse_gold: = 0

var friends: Array = []
var _friend_request_time: = - FRIEND_REQUEST_INTERVAL

var _friend_teleport_time: = - KoFriendsPage.TELEPORT_INTERVAL_MS


var _ware_gold_sent: = false


enum PerTradeState{
	NONE, 
	WAIT_FOR_REQ, 
	WAIT_FOR_MY_DECISION_AGREE_OR_DISAGREE, 
	NORMAL, 
	EDITTING, 
	MY_TRADE_DECISION_DONE, 
}
var _per_trade_state: = PerTradeState.NONE


var _per_trade_other_id: = -1

var _per_trade_other_name: = ""

var _per_trade_gold_backup: = 0

const PER_TRADE_BOXES: = ["trade_permit", "trade_wait", "trade_decide"]




var users: Dictionary = {}
var npcs: Dictionary = {}

var _terrain: KoTerrain
var _objects: KoStaticObjects
var _sky: KoSky

var _birds: KoBirds
var _water: KoWater




var _my_sound_plug: = -1
var _fx: KoFx
var _weather: KoWeather
var _player: Node3D
var _camera: Camera3D


var _camera_yaw: = 0.0
var _camera_pitch: = CAMERA_PITCH
var _camera_distance: = CAMERA_DISTANCE



var _viewpoint: = ViewPoint.THIRD_PERSON
var _pitch_backward: = 0.0
var _pitch_first_person: = 0.0
var _pitch_forward: = 0.0
var _camera_zoom: = 1.0



var _ui: KoUiManager
var _messages: KoMessageBoxManager



const ALWAYSTOP: = KoWindow.UISTYLE_ALWAYSTOP
const FOCUS_UNABLE: = KoWindow.UISTYLE_FOCUS_UNABLE
const SHOW_ME_ALONE: = KoWindow.UISTYLE_SHOW_ME_ALONE
const HIDE_UNABLE: = KoWindow.UISTYLE_HIDE_UNABLE
const USER_MOVE_HIDE: = KoWindow.UISTYLE_USER_MOVE_HIDE
const POS_LEFT: = KoWindow.UISTYLE_POS_LEFT
const POS_RIGHT: = KoWindow.UISTYLE_POS_RIGHT

var _state_bar: KoStateBar
var _target_bar: KoTargetBar
var _chat_window: KoChatWindow
var _inventory_window: KoInventory
var _party_window: KoPartyWindow
var _trade_window: KoTradeWindow
var _warehouse_window: KoWarehouseWindow
var _npc_event_window: KoNpcEventWindow
var _shop_window: KoShopWindow
var _dropped_item_window: KoDroppedItemWindow
var _class_reset_window: KoClassResetWindow
var _class_change_window: KoClassChangeWindow

var _previous_class: = CLASS_UNKNOWN

const CLASS_UNKNOWN: = 255
var _notice_window: KoNoticeWindow
var _point_reset_dialog: KoPointResetDialog

var _reset_all_points: = true
var _market_bbs_window: KoMarketBbsWindow
var _bbs_edit_window: KoBbsEditWindow

var _market_bbs_kind: = Op.MARKET_BBS_SELL
var _market_bbs_partner: Dictionary = {}

var _market_bbs_processing: = false

var _market_bbs_refresh_time: = - MARKET_BBS_REFRESH_INTERVAL
const MARKET_BBS_REFRESH_INTERVAL: = 3000

const MARKET_BBS_BUY_FEE: = 500
const MARKET_BBS_SELL_FEE: = 1000
const MARKET_BBS_TRADE_FEE: = 5000
var _party_bbs_window: KoPartyBbsWindow

var _party_bbs_time: = - KoPartyBbsWindow.REQUEST_INTERVAL

var _party_bbs_processing: = false


var _indicate_enemy_player: = true


const USER_STATUS_STANDING: = 1
const USER_STATUS_SITDOWN: = 2
const USER_STATUS_DEAD: = 3


var need_party: = false

const MAX_LEVEL: = 80




static func recruit_party_text() -> String:
	return GameData.text(IDS_WANT_PARTY_MEMBER) % [1, MAX_LEVEL]

const RECRUIT_PARTY_OFF: = 1
const RECRUIT_PARTY_SEEKING: = 2
var _upgrade_select_window: KoUpgradeSelectWindow
var _item_upgrade_window: KoItemUpgradeWindow
var _ring_upgrade_window: KoRingUpgradeWindow
var _exit_menu: KoExitMenu

var _player_menu: KoPlayerMenu
var _player_inspect: KoPlayerInspect


var _rb_press_player: = KoPlayerMenuRules.NOBODY
var _rb_second_press: = false
var _rb_ctrl: = false
var _rb_turned: = false

var _war_message: KoWarMessage

var _shadows: KoCharacterShadow
var _chat_folded: KoWindow
var _message_folded: KoWindow

var _gm_pm_window: KoGmPmWatchWindow
var _gm_pm_folded: KoWindow
var _option_window: KoOptionWindow
var _command_list: KoCommandList

var _cmd_edit_window: KoCmdEditWindow
var _cape_shop: KoCapeShop


var _clan_symbol_register: KoClanSymbolRegister
var _clan_symbol_preview: KoClanSymbolPreview
var _clan_symbols: KoClanSymbolCache
var _pending_clan_symbol: = PackedByteArray()

var _inventory_model: KoInventoryModel




var _whisper_windows: Dictionary = {}

var _whisper_order: Array[String] = []


var _whisper_server_target: = ""


var _whisper_open_on_confirm: = ""

const WHISPER_WINDOW_MAX: = 30

var _whisper_box_position: = Vector2.INF

const WHISPER_BAR_GAP: = 2.0
const WHISPER_BAR_TOP: = 0.25

var _pending_cape_id: = -1

var _pending_cape_buy: = -1


var _pending_siege_entries: Array[int] = []

var _pending_whisper: = ""



var _pending_clan_symbol_file: = ""


var _pending_mall_buys: Array[int] = []

var _pending_open: PackedStringArray = []
var _inn_window: KoInnWindow
var _clan_name_window: KoClanNameWindow

var _name_change: KoNameChangeFlow

var _gender_change_window: KoGenderChangeWindow
var _gender_change_leaving: = false
var _warp_window: KoWarpWindow
var _disguise_window: KoDisguiseWindow

var _clan_handover_window: KoClanHandoverWindow

var _warp_destination: = ""

var _item_boxes: Dictionary = {}

var _nameplates: Dictionary = {}

var _open_bundle_id: = 0
var _merchant_window: KoMerchantWindow
var _merchant_buy_window: KoMerchantBuyWindow

var _merchant_kind_window: KoMerchantKindWindow


var _sign_tooltip: KoItemTooltip

var _trade_edit_dialog: KoTradeEditDialog

var _countable_edit: KoCountableItemEdit
var _hotkey_bar: KoHotkeyBar
var _buff_bar: KoBuffBar

var _fullscreen_button: KoFullscreenButton


var _mobile_hud: KoMobileHud
var _view_switch_rect: = Rect2()

var _skill_fan_obstacles: Array[Rect2] = []
var _skill_tree_window: KoSkillTreeWindow
var _quest_menu_window: KoQuestMenuWindow
var _quest_talk_window: KoQuestTalkWindow
var _quest_content_window: KoQuestContentWindow
var _various_frame: KoVariousFrame

var _face_target: = Vector3.ZERO

var _test_cam_distance: = 0.0
var _test_cam_pitch: = 0.0

var _pending_durability: Array = []


var _stand_still: = false

var _pending_set_skills: Array = []

var _pending_buy: Array = []

var _plug_dump: = false

var _perf_dump: = false


var _cull_sweep: Array[float] = []
var _cull_sweep_index: = 0
var _perf_timer: = 0.0

const PERF_DUMP_INTERVAL: = 3.0
var _repair_tooltip: KoRepairTooltip
var _command_bar: KoCommandBar
var _message_window: KoMessageWindow
var _user_avatars: Dictionary = {}
var _npc_avatars: Dictionary = {}


var _tracker_auto_enabled: = false
var _tracker_stay_in_place: = false
var _tracker_auto_mode: String = "pve"
var _tracker_auto_target_id: = -1
var _tracker_r_attack: bool = false
var _tracker_follow_leader_enabled: bool = false
var _tracker_skill_approaching: bool = false
var _tracker_attack_distance: int = 50
var _tracker_target_names: Array[String] = []
var _tracker_attack_skill_interval: float = 0.8
var _tracker_next_attack_skill_at: float = 0.0
var _tracker_area_enabled: bool = false
var _tracker_area_anchor: Vector3 = Vector3.ZERO

var target_id: = -1
var target_name: = ""
var target_hp: = 0
var target_max_hp: = 0


var attacking: = false:
	set(value):
		attacking = value
		Cursor.attack_continuous = value



var _target_symbol: KoTargetSymbol






var _attack_time_recent: = 0.0
var _target_hp_timer: = 0.0


var _target_hp_told: = -1


var _level_prev: = 0
var _quest_list_timer: = 0.0


var dead: = false
var _regene_sent: = false



var _own_revival_skill: = 0
var _own_revival_read_left: = 0.0
var _own_revival_answer_left: = 0.0

var running: = true
var sitting: = false

var _position: = Vector3.ZERO


var _self_motion: = {}
var _yaw: = 0.0



var _yaw_target: = 0.0
var _moving: = false

var _backing: = false
var _move_timer: = 0.0
var _rotate_timer: = 0.0
var _yaw_sent: = 0.0



















var _screenshot_path: = ""
var _screenshot_delay: = 0.0

var _shot_wait: = -1.0
var _walk_remaining: = 0.0
var _walk_start: = Vector3.ZERO


var _walk_pending: = 0.0
var _walk_file: = ""
var _walk_file_seen: = ""
var _walk_file_poll: = 0.0
var _walk_file_primed: = false

var _walk_direction: = 1.0
var _auto_attack_test: = false

var _loot_test: = false


var _pending_warp: = -1
var _warp_test: = false

var _pending_ware_gold: = 0

var _pending_friend: = ""

var _pending_clan_name: = ""

var _pending_clan_create: = ""

var _pending_stat: = 0

var _pending_bag_move: Array[int] = []

var _pending_repair_slot: = -1

var _pending_repair_in_bag: = false

var _pending_anvil: Array[int] = []

var _pending_ring: Array[int] = []

var _pending_inn_action: = ""

var _pending_bbs_post: = ""

var _pending_weather: Array[int] = []

var _pending_game_time: Array = []
var _warp_gate_id: = 0
var _pending_chat: = ""
var _goto_target: = Vector3.ZERO

var _pending_party_invites: = PackedStringArray()
var _pending_trade_request: = -1

var _pending_trade_name: = ""


var _pending_target_name: = ""
var _trade_name_try_time: = -1.0

var _trade_auto_offer: = false
var _pending_npc_type: = -1
var _pending_menu_choices: Array[int] = []

var _pending_stall: Array[int] = []

var _merchant_auto: = false
var _merchant_requested: = false
var _pending_merchant_buy: = -1
var _auto_confirm: = false

var _auto_equip: = false

var _perf: KoPerfMonitor


var _perf_keys: = false


var _debug_skill: = false


var _pending_skills: Array = []
var _skill_test_base: = -1

var _pending_learn: = -1


var _pending_drag: Array[int] = []

var _pending_wear: Array[int] = []
var _wear_listed: = false

func _ready() -> void :

	KoUiManager.wait_from_server = false

	Platform.set_leave_guard(true)

	_clan_symbols = KoClanSymbolCache.new(_send_knights_mark_req)
	_clan_symbols.changed.connect(_on_clan_symbol_changed)
	Platform.clan_symbol_file_picked.connect(_on_clan_symbol_file_picked)



	var early: = OS.get_cmdline_user_args()
	if early.has("--low"):
		Settings.view_distance = 256
		Settings.use_shadow = false
		_chr_lod_cull = 64.0
		_minimap_mark_interval = maxf(_minimap_mark_interval, 1.0)
	var scale_index: = early.find("--uiscale")
	if scale_index >= 0 and scale_index + 1 < early.size():
		Settings.ui_scale = float(early[scale_index + 1])
	var distance_index: = early.find("--viewdist")
	if distance_index >= 0 and distance_index + 1 < early.size():
		Settings.view_distance = clampi(int(early[distance_index + 1]), 256, 512)

	var cull_index: = early.find("--chr-cull")
	if cull_index >= 0 and cull_index + 1 < early.size():
		_chr_lod_cull = float(early[cull_index + 1])
	var sweep_index: = early.find("--chr-cull-sweep")
	if sweep_index >= 0 and sweep_index + 1 < early.size():
		for value in early[sweep_index + 1].split(",", false):
			_cull_sweep.append(float(value))
		_chr_lod_cull = _cull_sweep[0]


	_perf_keys = Platform.debug_overlay_requested()
	if _perf_keys or early.has("--perf"):
		KoPerfMonitor.on = true
	_build_hud()
	_perf_set(KoPerfMonitor.on)
	_build_state_bar()
	_build_dialogs()



	Net.packet.connect(_on_packet)
	Net.disconnected.connect(_on_disconnected)
	Net.game_connected.connect(_on_game_connected)
	Net.connection_failed.connect(_on_connection_failed)
	Packs.progress.connect(_on_pack_progress)



	if not await _build_world():
		return

	var args: = OS.get_cmdline_user_args()
	for index in args.size():
		if args[index] == "--screenshot" and index + 1 < args.size():
			_screenshot_path = args[index + 1]
		elif args[index] == "--shot-delay" and index + 1 < args.size():
			_shot_wait = float(args[index + 1])
		elif args[index] == "--walk" and index + 1 < args.size():
			_walk_remaining = float(args[index + 1])
			_walk_pending = _walk_remaining
		elif args[index] == "--walk-file" and index + 1 < args.size():
			_walk_file = args[index + 1]
		elif args[index] == "--attack":
			_auto_attack_test = Platform.allows_automation_flags()
		elif args[index] == "--watchmove":
			_watch_move = true
		elif args[index] == "--oldmove":
			_move_send_interval = 1.5
		elif args[index] == "--netlag" and index + 1 < args.size():
			var lag: = args[index + 1].split(",")
			Net.lag_base_ms = int(lag[0])
			Net.lag_jitter_ms = int(lag[1]) if lag.size() > 1 else 0
			Net.lag_stall_period_ms = int(lag[2]) if lag.size() > 3 else 0
			Net.lag_stall_ms = int(lag[3]) if lag.size() > 3 else 0
		elif args[index] == "--loot":
			_loot_test = Platform.allows_automation_flags()
		elif args[index] == "--friend" and index + 1 < args.size():
			_pending_friend = args[index + 1]
		elif args[index] == "--weather" and index + 2 < args.size():
			_pending_weather = [int(args[index + 1]), int(args[index + 2])]
		elif args[index] == "--gametime" and index + 2 < args.size():
			_pending_game_time = [int(args[index + 1]), int(args[index + 2])]
		elif args[index] == "--post" and index + 1 < args.size():
			_pending_bbs_post = args[index + 1]
		elif args[index] == "--inn" and index + 1 < args.size():
			_pending_inn_action = args[index + 1]
		elif args[index] == "--anvil" and index + 1 < args.size():
			for bag_slot in args[index + 1].split(",", false):
				_pending_anvil.append(int(bag_slot))
		elif args[index] == "--ring" and index + 1 < args.size():
			for bag_slot in args[index + 1].split(",", false):
				_pending_ring.append(int(bag_slot))
		elif args[index] == "--repair" and index + 1 < args.size():

			_pending_repair_in_bag = args[index + 1].begins_with("b")
			_pending_repair_slot = int(args[index + 1].trim_prefix("b"))
		elif args[index] == "--move" and index + 2 < args.size():
			_pending_bag_move = [int(args[index + 1]), int(args[index + 2])]
		elif args[index] == "--stat" and index + 1 < args.size():
			_pending_stat = int(args[index + 1])
		elif args[index] == "--clan" and index + 1 < args.size():
			_pending_clan_create = args[index + 1]
		elif args[index] == "--waregold" and index + 1 < args.size():
			_pending_ware_gold = int(args[index + 1])
		elif args[index] == "--warp" and index + 1 < args.size():
			_pending_warp = int(args[index + 1])
			_warp_test = true
		elif args[index] == "--say" and index + 1 < args.size():
			_pending_chat = args[index + 1]
		elif args[index] == "--goto" and index + 2 < args.size():
			_goto_target = Vector3(float(args[index + 1]), 0.0, float(args[index + 2]))
		elif args[index] in ACT_FLAGS and index + 1 < args.size():
			_pending_acts.append({"kind": args[index].substr(2), "arg": args[index + 1]})
		elif args[index] == "--act-delay" and index + 1 < args.size():
			_act_delay = float(args[index + 1])
		elif args[index] == "--stand":
			_stand_still = true
		elif args[index] == "--debugskill":
			_debug_skill = true
			SoundMgr.debug_log = true
			Cursor.debug = true
		elif args[index] == "--perf":
			_perf_dump = true
		elif args[index] == "--plugdump":
			_plug_dump = true
		elif args[index] == "--setskill" and index + 1 < args.size():


			for spec in args[index + 1].split(",", false):
				var pieces: = spec.split(":")
				if pieces.size() == 2:
					_pending_set_skills.append(
						[int(pieces[0]), int(pieces[1])])
		elif args[index] == "--durability" and index + 1 < args.size():


			for spec in args[index + 1].split(",", false):
				var pieces: = spec.split(":")
				if pieces.size() == 2:
					_pending_durability.append([int(pieces[0]), int(pieces[1])])
		elif args[index] == "--cam" and index + 2 < args.size():
			_test_cam_distance = float(args[index + 1])
			_test_cam_pitch = deg_to_rad(float(args[index + 2]))
		elif args[index] == "--face" and index + 2 < args.size():

			_face_target = Vector3(float(args[index + 1]), 0.0, 
				float(args[index + 2]))
		elif args[index] == "--open" and index + 1 < args.size():


			_pending_open = args[index + 1].split(",", false)
		elif args[index] == "--party" and index + 1 < args.size():
			_pending_party_invites = args[index + 1].split(",", false)
		elif args[index] == "--target" and index + 1 < args.size():
			_pending_target_name = args[index + 1]
		elif args[index] == "--trade" and index + 1 < args.size():
			if args[index + 1].is_valid_int():
				_pending_trade_request = int(args[index + 1])
			else:
				_pending_trade_name = args[index + 1]
		elif args[index] == "--trade-offer":
			_trade_auto_offer = true
		elif args[index] == "--npc" and index + 1 < args.size():
			_pending_npc_type = int(args[index + 1])
		elif args[index] == "--merchant" and index + 1 < args.size():
			_pending_merchant_buy = int(args[index + 1])
			_merchant_auto = true
		elif args[index] == "--stall" and index + 2 < args.size():
			_pending_stall = [int(args[index + 1]), int(args[index + 2])]
		elif args[index] == "--menu" and index + 1 < args.size():
			for choice in args[index + 1].split(",", false):
				_pending_menu_choices.append(int(choice))
		elif args[index] == "--clan-symbol" and index + 1 < args.size():
			_pending_clan_symbol_file = args[index + 1]
		elif args[index] == "--mallbuy" and index + 1 < args.size():
			for spec in args[index + 1].split(",", false):
				_pending_mall_buys.append(int(spec))
		elif args[index] == "--whisper" and index + 1 < args.size():


			_pending_whisper = args[index + 1]
		elif args[index] == "--cape" and index + 1 < args.size():

			_pending_cape_buy = int(args[index + 1])
		elif args[index] == "--siege" and index + 1 < args.size():



			for choice in args[index + 1].split(",", false):
				_pending_siege_entries.append(int(choice))
		elif args[index] == "--buy" and index + 1 < args.size():


			for spec in args[index + 1].split(",", false):
				_pending_buy.append(int(spec))
		elif args[index] == "--equip":
			_auto_equip = true
		elif args[index] == "--skill" and index + 1 < args.size():




			for spec in args[index + 1].split(",", false):
				var pieces: = spec.split(":")
				_pending_skills.append({
					"slot": int(pieces[0].trim_prefix("f")), 
					"key": pieces[0].begins_with("f"), 
					"delay": float(pieces[1]) if pieces.size() > 1 else 0.0, 
				})
		elif args[index] == "--learn" and index + 1 < args.size():
			_pending_learn = int(args[index + 1])
		elif args[index] == "--drag" and index + 2 < args.size():
			_pending_drag = [int(args[index + 1]), int(args[index + 2])]
		elif args[index] == "--wear" and index + 1 < args.size():
			for wear_slot in args[index + 1].split(",", false):
				_pending_wear.append(int(wear_slot))
		elif args[index] == "--confirm":
			_auto_confirm = true
		elif args[index] == "--genie" and index + 1 < args.size():




			for piece in args[index + 1].split(";", false):
				var pair: = piece.split("=")
				if pair.size() == 2:
					_pending_genie[pair[0]] = pair[1]
		elif args[index] == "--exit" and index + 1 < args.size():

			var exit_spec: = args[index + 1].split(",", false)
			_pending_exit = exit_spec[0]
			_exit_test_delay = float(exit_spec[1]) if exit_spec.size() > 1\
			else _act_delay

	_place_player(Session.spawn_position)

	_write("Bolgeye giriliyor (%d)..." % Session.zone_id)
	var writer: = PacketWriter.new(Op.WIZ_GAMESTART)
	writer.u8(Op.GAMESTART_LOADING)
	Net.send(writer)


func _build_world() -> bool:


	_event_modules.on_zone_changed(Session.zone_id)


	SoundMgr.init_main_music(Session.nation)



	_shadows = KoCharacterShadow.create(self)

	_fx = KoFx.new()
	_fx.character_of = _fx_character
	_fx.hidden_of = _unseen
	_fx.kept_of = _fx_kept_ids
	_fx.character_radius = _avatar_radius
	_fx.character_height = _avatar_height
	_fx.shape_bounds_of = func(shape_id: int) -> AABB:
		return _objects.shape_bounds(shape_id) if _objects != null else AABB()
	_fx.flying_collision = _fx_flying_collision
	_fx.flying_hit.connect(_on_flying_hit)
	_fx.flying_missed.connect(_on_flying_missed)
	add_child(_fx)

	_weather = KoWeather.new()
	add_child(_weather)





	_camera = Camera3D.new()



	_camera.fov = rad_to_deg(CAMERA_FOV)
	_camera.keep_aspect = Camera3D.KEEP_HEIGHT


	_camera.near = CAMERA_NEAR



	_camera.far = KoSky.view_distance()
	_camera.current = true
	add_child(_camera)






	_player = _make_player_from_selection()
	add_child(_player)






	_send_speed_check(true)
	return await _load_zone()





func _make_player_from_selection() -> Node3D:
	var record: = Session.character_by_name(Session.selected_character)
	var race: = int(record.get("race", 0))
	var character: = KoCharacter.new()
	if race <= 0 or not character.load_model(race, true):
		character.queue_free()
		return Node3D.new()

	character.strike_frame.connect(_on_player_strike_frame)
	character.attack_continue = _attack_target_valid
	character.wear_character_record(record, true)
	character.play_animation(KoCharacter.ANI_BREATH)
	return character


func _build_state_bar() -> void :
	if _ui == null or Session.nation == Op.NATION_NONE:
		return

	_state_bar = KoStateBar.create(Session.nation)
	if _state_bar == null:
		return

	_state_bar.level_guide_requested.connect(_toggle_level_guide)
	_state_bar.power_up_store_requested.connect(_command_toggle_shopping_mall)
	_state_bar.auto_loot_requested.connect(_command_toggle_auto_loot)
	_state_bar.genie_requested.connect(_command_toggle_genie)
	_state_bar.guide_requested.connect(_command_toggle_guide)
	_state_bar.drop_search_requested.connect(_command_toggle_drop_search)
	_state_bar.event_schedule_requested.connect(_command_toggle_event_schedule)

	_add_hud_window(_state_bar, FOCUS_UNABLE | HIDE_UNABLE, Vector2.ZERO)
	_state_bar.set_ui_visible(true)

	_build_fullscreen_button()
	_reserve_view_switch()

	premium_box_height()













const TARGET_BAR_FULLSCREEN_TOP: = 64.0





func _hud_rect() -> Rect2:
	return _ui.safe_rect()


func _add_hud_window(window: KoWindow, style: int, at: Vector2, key: String = "") -> void :
	_ui.add_window(window, style, at + _hud_rect().position, key)



func _target_bar_position() -> Vector2:
	var hud: = _hud_rect()
	return Vector2(hud.position.x + floorf((hud.size.x - _target_bar.size.x) * 0.5), 
		maxf(hud.position.y, TARGET_BAR_FULLSCREEN_TOP if Platform.browser_fullscreen() else 0.0))

func _place_target_bar() -> void :
	if _target_bar != null and _ui != null:
		_target_bar.position = _target_bar_position()






func _build_fullscreen_button() -> void :
	var kind: = Platform.fullscreen_button_kind()
	if _state_bar == null or kind == Platform.FULLSCREEN_BUTTON_NONE:
		return
	var row: = _state_bar.top_buttons_rect()
	if row.size == Vector2.ZERO:
		return
	_fullscreen_button = KoFullscreenButton.new()
	var rect: = KoFullscreenButton.place(row, _hud_rect())
	_fullscreen_button.position = rect.position
	_fullscreen_button.size = rect.size
	_fullscreen_button.guide = kind == Platform.FULLSCREEN_BUTTON_GUIDE
	_fullscreen_button.switch_requested.connect(Settings.switch_fullscreen)
	_fullscreen_button.guide_requested.connect(_show_fullscreen_guide)
	_ui.window_layer.add_child(_fullscreen_button)
	_refresh_fullscreen_button()
	if not Platform.fullscreen_changed.is_connected(_refresh_fullscreen_button):
		Platform.fullscreen_changed.connect(_refresh_fullscreen_button)
	_write("TAM EKRAN dugmesi: %s%s" % [str(rect), " (rehber)" if _fullscreen_button.guide else ""])





func _show_fullscreen_guide() -> void :
	if _quest_talk_window != null:
		_quest_talk_window.open_text(KoFullscreenButton.guide_text())

func _refresh_fullscreen_button() -> void :
	if _fullscreen_button != null:
		_fullscreen_button.fullscreen = Platform.page_fullscreen()




func _reserve_view_switch() -> void :
	if _state_bar == null or not Platform.uses_view_switch():
		return
	_view_switch_rect = KoMobileHud.pc_switch_rect(_state_bar.top_buttons_rect(), _hud_rect(), 
		Rect2() if _fullscreen_button == null else _fullscreen_button.get_rect())





func _build_mobile_hud() -> void :
	if _view_switch_rect.size == Vector2.ZERO:
		return
	_mobile_hud = KoMobileHud.create(_ui.window_layer, _ui)
	_mobile_hud.attach({"state": _state_bar, "target": _target_bar, "chat": _chat_window, "message": _message_window, 
		"command": _command_bar, "party": _party_window, "hotkey": _hotkey_bar, "genie": _genie_bar, 
		"fullscreen": _fullscreen_button, "buff": _buff_bar}, 
		{"pm": _mobile_pm, "town": send_home, "cancel_target": _target_select.bind(-1), 
		"select_target": _target_nearest.bind(_is_hostile_id, INF), "clan": _toggle_clan_page, 
		"select_monster": _target_nearest.bind(_is_hostile_npc, INF), 
		"zoom_in": _camera_zoom_by.bind(MOBILE_CAMERA_ZOOM, 1.0), "zoom_out": _camera_zoom_by.bind( - MOBILE_CAMERA_ZOOM, 1.0), 
		"relayout": _relayout_pc_hud}, 
		_mobile_hud_data, _view_switch_rect)
	_mobile_hud.switch_requested.connect(_on_view_switch)

	_mobile_hud.set_custom_layout(Settings.hud_layout)
	_mobile_hud.layout_saved.connect(Settings.set_hud_layout)
	if not get_window().size_changed.is_connected(_on_mobile_hud_resized):
		get_window().size_changed.connect(_on_mobile_hud_resized)
	if Settings.uses_mobile_hud():
		_mobile_hud.enter(_ui.design_size(), _hud_rect())
		_apply_view_camera()
	_write("GORUNUM: %s" % ("mobil" if _mobile_hud.active else "PC"))


func _on_view_switch() -> void :
	if _mobile_hud == null:
		return
	if _mobile_hud.active:
		Settings.set_hud_view(Settings.HUD_VIEW_PC)
		_mobile_hud.leave()
	else:
		Settings.set_hud_view(Settings.HUD_VIEW_MOBILE)
		_mobile_hud.enter(_ui.design_size(), _hud_rect())
	_apply_view_camera()
	_write("GORUNUM: %s" % ("mobil" if _mobile_hud.active else "PC"))



func _apply_view_camera() -> void :
	_camera_distance = CAMERA_DISTANCE_MOBILE if _mobile_view() else CAMERA_DISTANCE
	if _mobile_view():
		_view_point_change(_opening_viewpoint())



func _opening_viewpoint() -> int:
	return ViewPoint.THIRD_PERSON if _mobile_view() else Settings.camera_mode


func _mobile_view() -> bool:
	return _mobile_hud != null and _mobile_hud.active


func _camera_distance_max() -> float:
	return CAMERA_DISTANCE_MAX_MOBILE if _mobile_view() else CAMERA_DISTANCE_MAX



func _on_mobile_hud_resized() -> void :
	if _mobile_hud != null and _mobile_hud.active:
		_relayout_mobile_hud.call_deferred()

func _relayout_mobile_hud() -> void :
	if _mobile_hud != null:
		_mobile_hud.relayout(_ui.design_size(), _hud_rect())


func _relayout_pc_hud() -> void :
	_place_skill_fan()
	_place_target_bar()


func _mobile_pm() -> void :
	if _chat_window != null:
		_chat_window.set_channel(Op.CHAT_PRIVATE)
	_on_private_pressed()


func _mobile_hud_data() -> Dictionary:
	return {"name": my_name, "level": my_level, "premium": premium_type, "server": Session.server_name, 
		"commander": KoCommanderMountRules.shows_mount(knights_duty), 
		"premium_text": KoPremiumRules.mobile_text(premium_type, premium_remaining_seconds())}



const MOBILE_CAMERA_ZOOM: = 0.25



func _toggle_clan_page() -> void :
	if _various_frame == null:
		return
	if _various_frame.visible and _various_frame.current_page == "btn_clan":
		_toggle_various()
		return
	if not _various_frame.visible:
		_toggle_various()
	_various_frame.show_page("btn_clan")



func _hud_right_reserve() -> float:
	if _fullscreen_button == null:

		return KoFullscreenButton.right_reserve(_view_switch_rect, _hud_rect())
	return KoFullscreenButton.right_reserve(_fullscreen_button.get_rect(), _hud_rect())

func _build_dialogs() -> void :
	if _ui == null or Session.nation == Op.NATION_NONE:
		return


	var screen: = _hud_rect().size

	_target_bar = KoTargetBar.create(Session.nation)
	if _target_bar != null:

		_ui.add_window(_target_bar, FOCUS_UNABLE | HIDE_UNABLE, _target_bar_position())

		if not get_window().size_changed.is_connected(_place_target_bar):
			get_window().size_changed.connect(_place_target_bar)

	_chat_window = KoChatWindow.create(Session.nation)
	if _chat_window != null:
		_chat_window.chat_requested.connect(_on_chat_requested)
		_chat_window.whisper_target_requested.connect(send_chat_target)
		_chat_window.private_pressed.connect(_on_private_pressed)
		_chat_window.private_block_requested.connect(send_private_chat_block)
		_chat_window.command_entered.connect(_on_command_entered)
		_chat_window.fold_requested.connect(_toggle_chat_fold)

		_chat_window.set_help_line(HELP_PM_LINE, NOTICE_COLOR)



		_add_hud_window(_chat_window, FOCUS_UNABLE | HIDE_UNABLE, Vector2.ZERO)

	_chat_folded = _make_folded("chat2", "ChatFolded", _toggle_chat_fold)

	_inventory_window = KoInventory.create(Session.nation)
	if _inventory_window != null:


		_inventory_window.close_requested.connect(_inventory_window.close)
		_inventory_window.view_only = _merchant_locked
		_inventory_window.slot_hovered.connect(_on_slot_hovered.bind(_inventory_window.item_tooltip))
		_inventory_window.slot_exited.connect(_on_slot_exited.bind(_inventory_window.item_tooltip))
		_inventory_window.item_drop = _inv_ops_something
		_inventory_window.slot_right_clicked.connect(_on_inventory_right_clicked)
		_inventory_window.destroy_confirmed.connect(send_item_remove)
		_inventory_window.system_message.connect(_system_message)
		_inventory_window.repair_requested.connect(_on_repair_requested)


		_inventory_window.slide_side = KoWindow.SLIDE_RIGHT
		_add_hud_window(_inventory_window, POS_RIGHT, Vector2(465, 10))
		_update_inventory()

		_inventory_window.set_magic_bag_time(magic_bag_until, _magic_bag_now())
		_update_magic_bag_window()



	_various_frame = KoVariousFrame.create(Session.nation)
	if _various_frame != null:

		_various_frame.close_requested.connect(_various_frame.close)
		_various_frame.slide_side = KoWindow.SLIDE_LEFT
		_add_hud_window(_various_frame, POS_LEFT, Vector2(0, 80))
		_update_state_page()

		if _various_frame.state_page != null:
			_various_frame.state_page.bind_points(send_point_change, _point_hold_allowed)

		if _various_frame.quest_page != null:
			var quest_page: = _various_frame.quest_page
			quest_page.quest_opened.connect(_on_quest_opened)

			quest_page.visibility_changed.connect(
				func(): _on_quest_page_shown(quest_page))

		if _various_frame.knights_page != null:
			var knights_page: = _various_frame.knights_page
			knights_page.member_action.connect(_on_knights_action)


			knights_page.refresh_requested.connect( func() -> void :
				_update_knights_info()
				send_knights_member_info())

		if _various_frame.friends_page != null:
			var friends_page: = _various_frame.friends_page
			friends_page.friend_action.connect(_on_friend_action)
			friends_page.add_requested.connect(_on_friend_add_requested)
			friends_page.refresh_requested.connect(send_friend_list)

			friends_page.visibility_changed.connect(
				func(): _on_friends_page_shown(friends_page))




	_message_window = KoMessageWindow.create(Session.nation)
	if _message_window != null:
		_message_window.fold_requested.connect(_toggle_message_fold)
		_add_hud_window(_message_window, FOCUS_UNABLE | HIDE_UNABLE, 
			Vector2.ZERO, Settings.WND_INFO)
		_message_window.set_ui_visible(true)

	_message_folded = _make_folded("msg_output2", "MessageFolded", 
		_toggle_message_fold)


	_trade_window = KoTradeWindow.create(Session.nation)
	if _trade_window != null:
		_trade_window.add_requested.connect(send_trade_add)
		_trade_window.system_message.connect(_system_message)
		_trade_window.count_edit_requested.connect(_on_trade_count_edit_requested)
		_trade_window.slot_hovered.connect(_on_slot_hovered.bind(_trade_window.item_tooltip))
		_trade_window.slot_exited.connect(_on_slot_exited.bind(_trade_window.item_tooltip))
		_trade_window.decide_pressed.connect(_on_trade_decide_pressed)
		_trade_window.close_pressed.connect(_on_trade_close_pressed)
		_trade_window.gold_pressed.connect(_per_trade_request_item_count_edit)
		_add_hud_window(_trade_window, 0, 
			Vector2(screen.x - _trade_window.size.x, 10))

	_warehouse_window = KoWarehouseWindow.create(Session.nation)
	if _warehouse_window != null:
		_warehouse_window.slot_hovered.connect(_on_slot_hovered.bind(_warehouse_window.item_tooltip))
		_warehouse_window.slot_exited.connect(_on_slot_exited.bind(_warehouse_window.item_tooltip))
		_warehouse_window.to_ware_requested.connect(
			func(item_id: int, page: int, start_pos: int, pos: int, count: int) -> void :
				_send_warehouse_move(Op.SP_WARE_GET_IN, item_id, page, start_pos, pos, count))
		_warehouse_window.from_ware_requested.connect(
			func(item_id: int, page: int, start_pos: int, pos: int, count: int) -> void :
				_send_warehouse_move(Op.SP_WARE_GET_OUT, item_id, page, start_pos, pos, count))
		_warehouse_window.ware_move_requested.connect(
			_send_warehouse_shift.bind(Op.SP_WARE_WARE_MOVE))
		_warehouse_window.inv_move_requested.connect(
			_send_warehouse_shift.bind(Op.SP_WARE_INV_MOVE))
		_warehouse_window.count_edit_requested.connect(_open_ware_count_edit)
		_warehouse_window.gold_deposit_requested.connect(
			_open_ware_gold_edit.bind("TRADE_MY"))
		_warehouse_window.gold_withdraw_requested.connect(
			_open_ware_gold_edit.bind("TRADE_NPC"))
		_warehouse_window.message_requested.connect( func(text_id: int) -> void :
			if _debug_skill:
				_write("DEPO ileti %d" % text_id)
			_system_message(GameData.text(text_id), ERROR_COLOR))
		_warehouse_window.left.connect(_on_warehouse_left)

		_add_hud_window(_warehouse_window, USER_MOVE_HIDE | POS_RIGHT, 
			Vector2(screen.x - _warehouse_window.size.x, 10))

	_npc_event_window = KoNpcEventWindow.create(Session.nation)
	if _npc_event_window != null:
		_npc_event_window.sale_requested.connect(_on_shop_open)
		_npc_event_window.repair_requested.connect(_on_repair_open)
		_npc_event_window.close_requested.connect(_npc_event_window.close)
		_add_hud_window(_npc_event_window, SHOW_ME_ALONE | USER_MOVE_HIDE, 
			_centered(screen, _npc_event_window))


	_shop_window = KoShopWindow.create(Session.nation)
	if _shop_window != null:
		_shop_window.buy_dropped.connect(_on_shop_buy_dropped)
		_shop_window.sell_dropped.connect(_on_shop_sell_dropped)
		_shop_window.sell_all_requested.connect(_on_shop_sell_all)
		_shop_window.move_dropped.connect(_on_shop_move_dropped)
		_shop_window.confirm_answered.connect(_on_shop_confirm_answered)
		_shop_window.slot_hovered.connect(_on_slot_hovered.bind(_shop_window.item_tooltip))
		_shop_window.slot_exited.connect(_on_slot_exited.bind(_shop_window.item_tooltip))
		_shop_window.close_requested.connect(_shop_window.close)


		_shop_window.visibility_changed.connect( func() -> void :
			if not _shop_window.visible:
				_shop_cancel_pending())
		_add_hud_window(_shop_window, POS_RIGHT | USER_MOVE_HIDE, 
			Vector2(screen.x - _shop_window.size.x, 10))

	_upgrade_select_window = KoUpgradeSelectWindow.create(Session.nation)
	if _upgrade_select_window != null:
		_upgrade_select_window.item_upgrade_requested.connect(
			_on_item_upgrade_open)
		_upgrade_select_window.ring_upgrade_requested.connect(
			_on_ring_upgrade_open)
		_add_hud_window(_upgrade_select_window, USER_MOVE_HIDE | SHOW_ME_ALONE, 
			_centered(screen, _upgrade_select_window))


	_item_upgrade_window = KoItemUpgradeWindow.create(Session.nation)
	if _item_upgrade_window != null:
		_item_upgrade_window.upgrade_requested.connect(
			_send_item_upgrade.bind(Op.ITEM_UPGRADE_PROCESS))
		_item_upgrade_window.slot_hovered.connect(_on_slot_hovered.bind(_item_upgrade_window.item_tooltip))
		_item_upgrade_window.slot_exited.connect(_on_slot_exited.bind(_item_upgrade_window.item_tooltip))
		_add_hud_window(_item_upgrade_window, USER_MOVE_HIDE | SHOW_ME_ALONE, 
			Vector2(screen.x - _item_upgrade_window.size.x, 10))


	_ring_upgrade_window = KoRingUpgradeWindow.create(Session.nation)
	if _ring_upgrade_window != null:
		_ring_upgrade_window.upgrade_requested.connect(
			_send_item_upgrade.bind(Op.ITEM_UPGRADE_ACCESSORIES))
		_ring_upgrade_window.slot_hovered.connect(_on_slot_hovered.bind(_ring_upgrade_window.item_tooltip))
		_ring_upgrade_window.slot_exited.connect(_on_slot_exited.bind(_ring_upgrade_window.item_tooltip))
		_add_hud_window(_ring_upgrade_window, USER_MOVE_HIDE | SHOW_ME_ALONE, 
			Vector2(screen.x - _ring_upgrade_window.size.x, 10))



	_help_window = KoHelpWindow.create(Session.nation)
	if _help_window != null:
		_add_hud_window(_help_window, 0, 
			_centered(screen, _help_window), Settings.WND_HELP)


		_help_window.position = _centered(screen, _help_window) + _hud_rect().position


	_notice_window = KoNoticeWindow.create(Session.nation)
	if _notice_window != null:
		_add_hud_window(_notice_window, 0, Vector2.ZERO)


	_class_change_window = KoClassChangeWindow.create(Session.nation)
	if _class_change_window != null:
		_class_change_window.promotion_accepted.connect(send_class_change)
		_add_hud_window(_class_change_window, USER_MOVE_HIDE, 
			_centered(screen, _class_change_window))

	_class_reset_window = KoClassResetWindow.create(Session.nation)
	if _class_reset_window != null:
		_class_reset_window.reset_requested.connect(_on_class_reset_requested)
		_add_hud_window(_class_reset_window, SHOW_ME_ALONE | USER_MOVE_HIDE, 
			_centered(screen, _class_reset_window))



	_point_reset_dialog = KoPointResetDialog.create(Session.nation)
	if _point_reset_dialog != null:
		_point_reset_dialog.confirmed.connect(send_point_reset)
		if _class_reset_window != null:
			_class_reset_window.add_child(_point_reset_dialog)

	_market_bbs_window = KoMarketBbsWindow.create(Session.nation)
	if _market_bbs_window != null:
		_market_bbs_window.page_requested.connect(send_market_bbs_page)
		_market_bbs_window.refresh_requested.connect(_on_market_bbs_refresh)
		_market_bbs_window.close_requested.connect( func() -> void :
			_market_bbs_refresh_time = - MARKET_BBS_REFRESH_INTERVAL)
		_market_bbs_window.register_requested.connect(_on_market_bbs_register)
		_market_bbs_window.unregister_requested.connect(
			_on_market_bbs_unregister)
		_market_bbs_window.entry_action.connect(_on_market_bbs_action)
		_add_hud_window(_market_bbs_window, USER_MOVE_HIDE, 
			_centered(screen, _market_bbs_window))




	_bbs_edit_window = KoBbsEditWindow.create(Session.nation)
	if _bbs_edit_window != null:
		_bbs_edit_window.post_entered.connect(send_market_bbs_register)
		if _market_bbs_window != null:
			_market_bbs_window.add_child(_bbs_edit_window)

	_party_bbs_window = KoPartyBbsWindow.create(Session.nation)
	if _party_bbs_window != null:
		_party_bbs_window.page_requested.connect(send_party_bbs_page)


		_party_bbs_window.register_requested.connect( func():
			_ask("party_bbs_register", GameData.text(IDS_PARTY_BBS_REGISTER), 
				KoMessageBox.MB_YESNO))
		_party_bbs_window.unregister_requested.connect( func():
			_ask("party_bbs_delete", 
				GameData.text(IDS_PARTY_BBS_REGISTER_CANCEL), 
				KoMessageBox.MB_YESNO))
		_party_bbs_window.member_action.connect(_on_party_bbs_action)

		_party_bbs_window.close_requested.connect( func() -> void :
			_party_bbs_time = - KoPartyBbsWindow.REQUEST_INTERVAL)
		_add_hud_window(_party_bbs_window, 0, 
			_centered(screen, _party_bbs_window))




	_shopping_mall_window = KoShoppingMallWindow.create(Session.nation)
	if _shopping_mall_window != null:
		_shopping_mall_window.buy_requested.connect(send_shopping_mall_buy)
		_shopping_mall_window.deliver_requested.connect(
			_send_shopping_mall.bind(Op.SHOPPING_MALL_DELIVER))
		_add_hud_window(_shopping_mall_window, SHOW_ME_ALONE, 
			_centered(screen, _shopping_mall_window).max(Vector2.ZERO))


	_guide_window = KoGuideWindow.create(Session.nation)
	if _guide_window != null:
		_add_hud_window(_guide_window, SHOW_ME_ALONE, 
			_centered(screen, _guide_window).max(Vector2.ZERO))



	_drop_search_window = KoDropSearchWindow.create(Session.nation)
	if _drop_search_window != null:
		_drop_search_window.monsters_in_sight = _monster_ids_in_sight
		_drop_search_window.sender = Net.send
		_drop_search_window.slot_hovered.connect(_on_slot_hovered.bind(_drop_search_window.item_tooltip))
		_drop_search_window.slot_exited.connect(_on_slot_exited.bind(_drop_search_window.item_tooltip))
		_add_hud_window(_drop_search_window, 0, _centered(screen, _drop_search_window).max(Vector2.ZERO))



	_event_schedule_window = KoEventScheduleWindow.create(Session.nation)
	if _event_schedule_window != null:
		_event_schedule_window.sender = Net.send
		_add_hud_window(_event_schedule_window, 0, _centered(screen, _event_schedule_window).max(Vector2.ZERO))




	_event_countdown_list = KoEventCountdownList.create(Settings.event_list_collapsed)
	_event_countdown_list.sender = Net.send
	_event_countdown_list.can_ask = func() -> bool: return in_world
	_event_countdown_list.placement = _event_list_position
	_event_countdown_list.font_px_of = _event_list_font_px
	_event_countdown_list.collapse_changed.connect(Settings.set_event_list_collapsed)
	_ui.window_layer.add_child(_event_countdown_list)
	_ui.window_layer.move_child(_event_countdown_list, 0 if _ui.touch == null else 1)





	_war_message = KoWarMessage.create()
	_ui.top_layer.add_child(_war_message)

	_event_modules.attach(_ui.top_layer)
	_event_modules.set_locate(_event_position)
	_event_modules.set_inform(_system_message)
	_event_modules.set_send(Net.send)
	_event_modules.set_self(_event_self)
	_event_modules.set_wallet( func() -> int: return gold)
	_event_modules.set_item_viewer(_tooltip_player)
	_event_modules.set_record(_event_record)
	_event_modules.set_act_on_target(_event_act_on_target)
	_event_modules.set_touch_controls(_event_touch_controls)
	_event_modules.set_whisper_echo(_event_whisper_echo)
	if _state_bar != null: _event_modules.set_minimap_caption(_state_bar.set_minimap_caption)

	_channel_bar = KoChannelBar.create()
	_ui.top_layer.add_child(_channel_bar)
	_channel_bar.cancel_requested.connect(_on_channel_cancel)

	_exit_menu = KoExitMenu.create(Session.nation)
	if _exit_menu != null:
		_exit_menu.character_select_requested.connect(_on_character_select_requested)
		_exit_menu.quit_requested.connect(_on_quit_requested)
		_exit_menu.option_requested.connect(_open_options)
		_add_hud_window(_exit_menu, SHOW_ME_ALONE, _centered(screen, _exit_menu))


	_player_menu = KoPlayerMenu.create(Session.nation)
	if _player_menu != null:
		_player_menu.chosen.connect(_on_player_menu_chosen)
		_add_hud_window(_player_menu, KoWindow.UISTYLE_POPUP, Vector2.ZERO)
	_player_inspect = KoPlayerInspect.create(Session.nation)
	if _player_inspect != null:
		_player_inspect.slot_hovered.connect(_on_slot_hovered.bind(_player_inspect.item_tooltip))
		_player_inspect.slot_exited.connect(_on_slot_exited.bind(_player_inspect.item_tooltip))
		_add_hud_window(_player_inspect, 0, _centered(screen, _player_inspect))

	get_tree().auto_accept_quit = false


	_cape_shop = KoCapeShop.create(Session.nation)
	if _cape_shop != null:
		_cape_shop.purchase_requested.connect(_on_cape_purchase)
		_cape_shop.preview_changed.connect(_on_cape_preview)


		_cape_shop.visibility_changed.connect( func() -> void :
			if not _cape_shop.visible:
				_on_cape_preview(my_cape))
		_add_hud_window(_cape_shop, SHOW_ME_ALONE | USER_MOVE_HIDE, 
			_centered(screen, _cape_shop))



	_clan_symbol_register = KoClanSymbolRegister.create(Session.nation)
	if _clan_symbol_register != null:
		_clan_symbol_register.preview_requested.connect(_on_clan_symbol_preview_requested)
		_add_hud_window(_clan_symbol_register, SHOW_ME_ALONE | USER_MOVE_HIDE, 
			_centered(screen, _clan_symbol_register))
	_clan_symbol_preview = KoClanSymbolPreview.create(Session.nation)
	if _clan_symbol_preview != null:
		_clan_symbol_preview.apply_requested.connect(_on_clan_symbol_apply)


		_clan_symbol_preview.symbol_previewed.connect( func(texture: Texture2D) -> void :
			if _inventory_model != null:
				_inventory_model.set_cape_symbol(texture))
		_clan_symbol_preview.visibility_changed.connect( func() -> void :
			if not _clan_symbol_preview.visible:
				_apply_own_clan_symbol())
		_add_hud_window(_clan_symbol_preview, SHOW_ME_ALONE | USER_MOVE_HIDE, 
			_centered(screen, _clan_symbol_preview))



	_inventory_model = KoInventoryModel.new()
	add_child(_inventory_model)
	if _inventory_window != null:
		_inventory_window.attach_model(_inventory_model)
	if _cape_shop != null:
		_cape_shop.attach_model(_inventory_model)
	if _clan_symbol_preview != null:
		_clan_symbol_preview.attach_model(_inventory_model)



	_whisper_windows.clear()
	_whisper_order.clear()
	_whisper_server_target = ""
	_whisper_open_on_confirm = ""
	_whisper_box_position = Vector2.INF


	_build_siege_windows(screen)




	_command_list = KoCommandList.create(Session.nation)
	if _command_list != null:
		_command_list.command_selected.connect(_on_command_entered)
		_command_list.command_edit_requested.connect(_open_cmd_edit)
		_command_list.slide_side = KoWindow.SLIDE_RIGHT
		_add_hud_window(_command_list, POS_RIGHT, 
			Vector2(screen.x - _command_list.size.x, 10.0))

	_inn_window = KoInnWindow.create(Session.nation)
	if _inn_window != null:
		_inn_window.warehouse_requested.connect(send_warehouse_open)
		_inn_window.clan_requested.connect(_on_clan_requested)
		_inn_window.market_requested.connect(
			send_market_bbs_open.bind(Op.MARKET_BBS_SELL))
		_add_hud_window(_inn_window, SHOW_ME_ALONE | USER_MOVE_HIDE, 
			_centered(screen, _inn_window))


	_cmd_edit_window = KoCmdEditWindow.create(Session.nation)
	if _cmd_edit_window != null:
		_cmd_edit_window.command_entered.connect(_on_command_entered)
		_add_hud_window(_cmd_edit_window, USER_MOVE_HIDE, 
			_centered(screen, _cmd_edit_window))

	_clan_name_window = KoClanNameWindow.create(Session.nation)
	if _clan_name_window != null:
		_clan_name_window.name_entered.connect(_on_clan_name_entered)
		_add_hud_window(_clan_name_window, USER_MOVE_HIDE, 
			_centered(screen, _clan_name_window))


	_name_change = KoNameChangeFlow.new()
	_name_change.setup(Session.nation, 
		func(window: KoWindow) -> void :
			_add_hud_window(window, USER_MOVE_HIDE, _centered(screen, window)), 
		func(text: String) -> void :
			_ask("", text, KoMessageBox.MB_OK), 
		_return_to_character_select)



	_gender_change_window = KoGenderChangeWindow.create(Session.nation)
	if _gender_change_window != null:
		_gender_change_window.dresser = _dress_copy
		_gender_change_window.confirm_requested.connect(send_gender_change_confirm)
		_add_hud_window(_gender_change_window, USER_MOVE_HIDE | SHOW_ME_ALONE, 
			_centered(screen, _gender_change_window))


	_disguise_window = KoDisguiseWindow.create(Session.nation)
	if _disguise_window != null:
		_disguise_window.monster_chosen.connect(_on_disguise_chosen)

		_disguise_window.genie_monster_chosen.connect(_on_genie_disguise_chosen)
		_disguise_window.visibility_changed.connect(_on_disguise_window_visibility)
		_add_hud_window(_disguise_window, USER_MOVE_HIDE | SHOW_ME_ALONE, 
			_centered(screen, _disguise_window))


	_clan_handover_window = KoClanHandoverWindow.create(Session.nation)
	if _clan_handover_window != null:
		_clan_handover_window.candidate_chosen.connect(_on_clan_handover_chosen)
		_add_hud_window(_clan_handover_window, USER_MOVE_HIDE | SHOW_ME_ALONE, 
			_centered(screen, _clan_handover_window))

	_warp_window = KoWarpWindow.create(Session.nation)
	if _warp_window != null:
		_warp_window.warp_requested.connect(send_warp_select)
		_add_hud_window(_warp_window, USER_MOVE_HIDE | SHOW_ME_ALONE, 
			_centered(screen, _warp_window))



	_dropped_item_window = KoDroppedItemWindow.create(Session.nation)
	if _dropped_item_window != null:
		_dropped_item_window.item_requested.connect(send_item_get)


		_dropped_item_window.slot_hovered.connect(_on_slot_hovered.bind(_dropped_item_window.item_tooltip))
		_dropped_item_window.slot_exited.connect(_on_slot_exited.bind(_dropped_item_window.item_tooltip))
		_add_hud_window(_dropped_item_window, USER_MOVE_HIDE, Vector2.ZERO)


	_merchant_window = KoMerchantWindow.create(Session.nation)
	if _merchant_window != null:
		_merchant_window.system_message.connect(_system_message)
		_merchant_window.slot_hovered.connect(_on_slot_hovered.bind(_merchant_window.item_tooltip))
		_merchant_window.slot_exited.connect(_on_slot_exited.bind(_merchant_window.item_tooltip))
		_merchant_window.open_requested.connect(_on_merchant_ok)

		_merchant_window.close_requested.connect(_merchant_request_close)
		_merchant_window.escape_pressed.connect(_on_merchant_escape)

		_merchant_window.visibility_changed.connect( func() -> void :
			if not _merchant_window.visible:
				_on_merchant_sell_window_hidden())
		_add_hud_window(_merchant_window, SHOW_ME_ALONE | USER_MOVE_HIDE, 
			_centered(screen, _merchant_window))

	_merchant_buy_window = KoMerchantBuyWindow.create(Session.nation)
	if _merchant_buy_window != null:
		_merchant_buy_window.buy_confirmed.connect(send_merchant_item_buy)
		_merchant_buy_window.system_message.connect(_system_message)
		_merchant_buy_window.player_info = func() -> Dictionary:
			return {"gold": gold}
		_merchant_buy_window.slot_hovered.connect(_on_slot_hovered.bind(_merchant_buy_window.item_tooltip))
		_merchant_buy_window.slot_exited.connect(_on_slot_exited.bind(_merchant_buy_window.item_tooltip))


		_merchant_buy_window.close_requested.connect(_merchant_close_buy_window)

		_merchant_buy_window.sell_confirmed.connect(send_merchant_buy_sell)

		_merchant_buy_window.acted.connect(_note_merchant_view_action)
		_merchant_buy_window.visibility_changed.connect( func() -> void :
			if not _merchant_buy_window.visible:
				_on_merchant_buy_window_hidden())
		_add_hud_window(_merchant_buy_window, SHOW_ME_ALONE | USER_MOVE_HIDE, 
			_centered(screen, _merchant_buy_window))


	_merchant_kind_window = KoMerchantKindWindow.create(Session.nation)
	if _merchant_kind_window != null:
		_merchant_kind_window.kind_chosen.connect(_on_merchant_kind_chosen)
		_add_hud_window(_merchant_kind_window, SHOW_ME_ALONE | USER_MOVE_HIDE, 
			_centered(screen, _merchant_kind_window))

	_sign_tooltip = KoItemTooltip.create(Session.nation)
	if _sign_tooltip != null:
		_ui.top_layer.add_child(_sign_tooltip)



	_trade_edit_dialog = KoTradeEditDialog.create(Session.nation)
	if _trade_edit_dialog != null:
		_trade_edit_dialog.answered.connect(_on_trade_edit_answered)
		_add_hud_window(_trade_edit_dialog, ALWAYSTOP, 
			_centered(screen, _trade_edit_dialog))


	_countable_edit = KoCountableItemEdit.create_countable(Session.nation)
	if _countable_edit != null:
		_countable_edit.answered.connect(_on_countable_edit_answered)
		if _shop_window != null:
			_shop_window.count_edit = _countable_edit
		if _warehouse_window != null:
			_warehouse_window.count_edit = _countable_edit
		_add_hud_window(_countable_edit, ALWAYSTOP, 
			_centered(screen, _countable_edit))
	_ui.edit_lock_query = _ui_edit_locked

	_quest_menu_window = KoQuestMenuWindow.create(Session.nation)
	if _quest_menu_window != null:
		_quest_menu_window.menu_selected.connect(send_select_menu)
		_add_hud_window(_quest_menu_window, USER_MOVE_HIDE, 
			_centered(screen, _quest_menu_window))

	_quest_talk_window = KoQuestTalkWindow.create(Session.nation)
	if _quest_talk_window != null:
		_add_hud_window(_quest_talk_window, USER_MOVE_HIDE, 
			_centered(screen, _quest_talk_window))

	_quest_content_window = KoQuestContentWindow.create(Session.nation)
	if _quest_content_window != null:
		_add_hud_window(_quest_content_window, USER_MOVE_HIDE, 
			_centered(screen, _quest_content_window))



	_party_window = KoPartyWindow.create(Session.nation)
	if _party_window != null:
		_party_window.member_clicked.connect(_on_party_member_clicked)
		_add_hud_window(_party_window, HIDE_UNABLE, 
			Vector2(screen.x - _party_window.size.x - _hud_right_reserve(), 0))

	_command_bar = KoCommandBar.create(Session.nation)
	if _command_bar != null:
		_command_bar.action_requested.connect(_on_command_bar)

		_add_hud_window(_command_bar, FOCUS_UNABLE | HIDE_UNABLE, Vector2(
			floorf((screen.x - _command_bar.size.x) * 0.5), 
			screen.y - _command_bar.size.y))
		_command_bar.set_ui_visible(true)
		_update_command_bar()

	_layout_chat(screen)



	_hotkey_bar = KoHotkeyBar.create(Session.nation, Platform.uses_skill_fan())
	if _hotkey_bar != null:
		_hotkey_bar.skill_used.connect(use_skill)
		_hotkey_bar.placeable_of = func(skill_id: int) -> bool: return not _refused_as_passive(skill_id)
		_hotkey_bar.cooldown_of = _skill_cooldown_state
		_hotkey_bar.usable_of = _check_valid_skill_magic
		_hotkey_bar.count_of = _inventory_count
		_hotkey_bar.slots_changed.connect(_on_hotkey_slots_changed)
		_hotkey_bar.item_dropped.connect(_on_hotkey_item_dropped)
		if _hotkey_bar.fan:



			_skill_fan_obstacles.clear()
			for window in _ui.window_layer.get_children():
				if window is KoWindow and window.ui_style & HIDE_UNABLE:
					_skill_fan_obstacles.append((window as KoWindow).get_rect())
			_add_hud_window(_hotkey_bar, HIDE_UNABLE, Vector2.ZERO)
			_place_skill_fan()
		else:
			var state_bottom: = 0.0 if _state_bar == null else _state_bar.size.y
			_add_hud_window(_hotkey_bar, HIDE_UNABLE, Vector2(0.0, state_bottom), 
				Settings.WND_HOTKEY)

		_hotkey_bar.set_ui_visible(true)

	_build_genie_ui()
	_build_auto_loot_ui(screen)


	_buff_bar = KoBuffBar.new()
	_buff_bar.cancel_requested.connect(_on_buff_cancel)
	_ui.window_layer.add_child(_buff_bar)

	var hud: = _hud_rect()
	var full: = _ui.design_size()
	_buff_bar.offset_left = hud.position.x
	_buff_bar.offset_top = hud.position.y
	_buff_bar.offset_right = hud.end.x - full.x - _hud_right_reserve()
	_buff_bar.offset_bottom = hud.end.y - full.y


	_skill_tree_window = KoSkillTreeWindow.create(Session.nation)
	if _skill_tree_window != null:
		_skill_tree_window.usable_of = _check_valid_skill_magic
		_skill_tree_window.bind_points(_on_skill_point, _point_hold_allowed)
		_skill_tree_window.skill_picked.connect(_on_skill_picked)
		_skill_tree_window.close_requested.connect(_skill_tree_window.close)
		_skill_tree_window.slide_side = KoWindow.SLIDE_RIGHT
		_add_hud_window(_skill_tree_window, POS_RIGHT, 
			Vector2(screen.x - _skill_tree_window.size.x, 10))




	_repair_tooltip = KoRepairTooltip.create(Session.nation)
	if _repair_tooltip != null:
		_ui.top_layer.add_child(_repair_tooltip)


	_build_mobile_hud()


func _place_skill_fan() -> void :
	if _hotkey_bar == null or not _hotkey_bar.fan:
		return
	var placement: = _hotkey_bar.place_fan(_hud_rect(), _skill_fan_obstacles)
	_write("Beceri yelpazesi: olcek %.2f, kaldirma %.2f, alan %s, engel %d"
		%[placement.x, placement.y, str(_hud_rect()), _skill_fan_obstacles.size()])


func _centered(screen: Vector2, window: Control) -> Vector2:
	return ((screen - window.size) * 0.5).floor()



func _on_command_bar(action: String) -> void :
	if _shop_window != null and _shop_window.visible:
		return
	_on_command(action)

func _on_command(action: String) -> void :
	match action:

		"attack":
			_command_toggle_attack()
		"run":
			_toggle_run()
		"sit":
			_command_sit_down(true, not sitting)
		"trade":
			_request_trade_with_target()
		"party_invite":
			_invite_target()
		"party_leave":
			_confirm_party_disband()
		"camera":
			cycle_viewpoint()
		"cmd_list":

			if _command_list != null and not _per_trading()\
			and not _merchant_locked():
				_command_list.toggle()
		"level_guide":
			_toggle_level_guide()
		"help":
			_toggle_help()
		"exit_menu":
			_request_exit()


		"chat_fold":
			_toggle_chat_fold()
		"message_fold":
			_toggle_message_fold()

		"auto_loot":
			_command_toggle_auto_loot()

		"guide":
			_command_toggle_guide()

		"drop_search":
			_command_toggle_drop_search()

		"event_schedule":
			_command_toggle_event_schedule()

		"view_switch":
			_on_view_switch()

		"commander_mount":
			send_commander_mount()
		_:
			_toggle_window(action)





func _invite_target() -> void :
	_invite_target_and_report()


func _invite_target_and_report() -> void :
	if not users.has(target_id):
		_system_message(GameData.text(IDS_HELP_PARTY) % GameData.text(IDS_CMD_PARTY), NOTICE_COLOR)
		return
	var name: = str(users[target_id].get("name", ""))
	if _alive_record(target_id).is_empty():
		_system_message(name + GameData.text(IDS_PARTY_INVITE_FAILED), NOTICE_COLOR)
		return
	if _is_hostile_id(target_id):
		_system_message(GameData.text(IDS_PARTY_OTHER_NATION), ERROR_COLOR)
		return
	_party_invite_and_report(name)


var _party_remove_id: = KoPartyRules.REMOVE_NOBODY






func _confirm_party_disband() -> void :
	var removed: = _party_remove_target()
	var message: = ""
	if KoPartyRules.remove_takes_out_another(removed, my_id):
		var member: = _party_member(removed)
		if not member.is_empty():
			message = str(member.get("name", "")) + GameData.text(IDS_PARTY_CONFIRM_DISCHARGE)
	elif removed != KoPartyRules.REMOVE_NOBODY:
		message = GameData.text(IDS_PARTY_CONFIRM_LEAVE)
	if message.is_empty():
		return
	_party_remove_id = removed
	_ask("party_disband", message, KoMessageBox.MB_YESNO)




func _party_remove_target() -> int:
	var condition: = _party_condition()
	var selected: = -1 if _party_window == null else _party_window.selected_member_id()
	var row: = -1
	if selected >= 0:
		for index in party_members.size():
			if int(party_members[index].get("id", -1)) == selected:
				row = index
				break
	return KoPartyRules.remove_target(condition["member"], condition["leader"], row, selected, my_id)




func _party_condition() -> Dictionary:
	var condition: = {"leader": false, "member": false, "member_index": -1, 
		"has_target": not _alive_record(target_id).is_empty()}
	if party_members.size() >= 2:
		condition["member"] = true
		if int(party_members[0].get("id", -1)) == my_id:
			condition["leader"] = true
		for index in party_members.size():
			if int(party_members[index].get("id", -1)) == target_id:
				condition["member_index"] = index
				break
	return condition



func _update_party_buttons() -> void :
	var condition: = _party_condition()
	if _party_window != null:
		_party_window.select_member(int(condition["member_index"]))
	if _command_bar != null:
		_command_bar.update_party_buttons(condition["leader"], condition["member"], 
			int(condition["member_index"]), condition["has_target"])

func _update_command_bar() -> void :
	if _command_bar != null:
		_command_bar.update_modes(running, sitting)






func _on_slot_hovered(slot: Dictionary, point: Vector2, price_line: int, 
		override_price: int, tooltip: KoItemTooltip) -> void :
	if slot.get("id", 0) <= 0 or tooltip == null:
		return




	if _inventory_window != null and tooltip == _inventory_window.item_tooltip\
	and _inventory_window.repair_mode:
		_show_repair_tooltip(slot, point)
		return

	if tooltip.blocked():
		tooltip.hide_item()
		return




	if price_line == KoItemTooltip.PriceLine.SELL and override_price < 0:
		override_price = _shop_sell_paid(int(slot["id"]), 1)
	tooltip.show_item(slot, _tooltip_player(), point, price_line, override_price)

func _on_slot_exited(tooltip: KoItemTooltip) -> void :
	if tooltip != null:
		tooltip.hide_item()
	if _repair_tooltip != null:
		_repair_tooltip.close()



func _tooltip_player() -> Dictionary:
	return {"race": my_race, "class": my_class, 
		"rank": my_rank, "title": my_title, "stats": stats, "gold": gold, 
		"magic_bag_until": magic_bag_until, "magic_bag_now": _magic_bag_now()}


func _show_repair_tooltip(slot: Dictionary, screen_position: Vector2) -> void :
	if _repair_tooltip == null:
		return

	var item_id: = int(slot.get("id", 0))
	if GameData.item(item_id) == null:
		return


	var cost: = GameData.repair_cost(item_id, int(slot.get("durability", 0)), premium_effective_type())
	_repair_tooltip.show_for(item_id, int(slot.get("durability", 0)), cost, 
		cost <= gold, screen_position)


func _toggle_window(window_name: String) -> void :
	match window_name:
		"inventory":
			_toggle_inventory()
		"state":
			_toggle_various()
		"skill":
			_toggle_skill_tree()
		"minimap":
			if _state_bar != null:
				_state_bar.toggle_minimap()




func _toggle_inventory() -> void :
	if _inventory_window == null:
		return



	if _world_input_locked():
		return

	for blocking in [_npc_event_window, _inn_window, _clan_name_window]:
		if blocking != null and blocking.visible:
			return




	for exclusive in [_warehouse_window, _shop_window]:
		if exclusive != null and exclusive.visible:
			if _inventory_window.visible:
				_inventory_window.close_by_key()
			return

	if _inventory_window.visible:
		_inventory_window.close_by_key()
		return


	if _skill_tree_window != null and _skill_tree_window.visible:
		_skill_tree_window.close()

	_inventory_window.set_ui_visible(true)



func _toggle_skill_tree() -> void :
	if _skill_tree_window == null:
		return


	if _per_trading() or _merchant_locked():
		return

	if _skill_tree_window.visible:
		_skill_tree_window.close()
		return

	for other in [_inventory_window, _shop_window, _warehouse_window]:
		if other != null and other.visible:
			other.close()



	_skill_tree_window.set_ui_visible(true)




func _toggle_various() -> void :
	if _various_frame == null:
		return

	if _various_frame.visible:
		_various_frame.close()
		return

	_various_frame.set_ui_visible(true)

func _update_inventory() -> void :
	_update_inventory_window()


	if _hotkey_bar != null:
		_hotkey_bar.refresh_counts()
	_refresh_skill_usability()
func _update_inventory_window() -> void :
	if _inventory_window != null:
		_inventory_window.update_items(equipped, inventory, gold)




func _refresh_skill_usability() -> void :
	if _hotkey_bar != null:
		_hotkey_bar.refresh_usable()
	if _skill_tree_window != null:
		_skill_tree_window.refresh_icons()

func _update_state_page() -> void :
	if _various_frame == null or _various_frame.state_page == null:
		return




	_various_frame.state_page.update_all({
		"name": my_name, "class": my_class, "race": my_race, 
		"nation": Session.nation, "level": my_level, 
		"hp": hp, "max_hp": max_hp, "mp": mp, "max_mp": max_mp, 
		"exp": exp, "max_exp": max_exp, 
		"loyalty": loyalty, "loyalty_monthly": loyalty_monthly, 
		"attack": attack, "defense": defense, 
		"attack_bonus": _buff_attack, "defense_bonus": _buff_ac, 
		"stats": stats, "stat_bonuses": stat_bonuses, "resists": resists, 
		"resist_bonuses": _buff_resists, 
		"bonus_points": bonus_points, 
	})



func _on_command_entered(command: String) -> void :

	var parts: = command.replace("\t", " ").split(" ", false)
	if parts.is_empty():
		return

	var name: = parts[0].to_lower()




	if parts[0] == "goto":
		send_warp(float(parts[1]) if parts.size() > 1 else 0.0, 
			float(parts[2]) if parts.size() > 2 else 0.0)

	if name == GameData.text(IDS_CMD_WHISPER).to_lower():


		send_chat_target(parts[1] if parts.size() >= 2 else "")
	elif name == GameData.text(IDS_CMD_TOWN).to_lower():
		send_home()
	elif name == GameData.text(IDS_CMD_TRADE).to_lower():
		_request_trade_with_target()
	elif name == GameData.text(IDS_CMD_PARTY).to_lower():


		_invite_target_and_report()
	elif name == GameData.text(IDS_CMD_LEAVEPARTY).to_lower():

		_party_remove_id = _party_remove_target()
		send_party_remove()


	elif name == GameData.text(IDS_CMD_FORBIDPARTY).to_lower():
		send_request_block(KoRequestBlockRules.Kind.PARTY, true)
	elif name == GameData.text(IDS_CMD_PERMITPARTY).to_lower():
		send_request_block(KoRequestBlockRules.Kind.PARTY, false)
	elif name == GameData.text(IDS_CMD_FORBIDTRADE).to_lower():
		send_request_block(KoRequestBlockRules.Kind.TRADE, true)
	elif name == GameData.text(IDS_CMD_PERMITTRADE).to_lower():
		send_request_block(KoRequestBlockRules.Kind.TRADE, false)
	elif name == GameData.text(IDS_CMD_PARTYLEADER).to_lower():
		_request_party_promote()
	elif name == GameData.text(IDS_CMD_RECRUITPARTY).to_lower():



		_open_party_bbs()
	elif name == GameData.text(IDS_CMD_MERCHANT).to_lower():
		_merchant_request_open()
	elif name == GameData.text(IDS_CMD_EXIT).to_lower():
		_request_exit()
	elif name == GameData.text(IDS_CMD_JOINCLAN).to_lower():
		_invite_target_to_clan()
	elif name == GameData.text(IDS_CMD_WITHDRAWCLAN).to_lower():
		send_knights_withdraw()
	elif name == GameData.text(IDS_CMD_FIRECLAN).to_lower():


		if knights_duty == Op.KNIGHTS_DUTY_CHIEF:
			send_knights_remove(parts[1] if parts.size() > 1 else "")
	elif name == GameData.text(IDS_CMD_APPOINTVICECHIEF).to_lower():
		if knights_duty == Op.KNIGHTS_DUTY_CHIEF:
			send_knights_appoint(parts[1] if parts.size() > 1 else "")
	elif name == GameData.text(IDS_CMD_COMMAND).to_lower():




		var order: = KoCommandChatRules.order_text(command.substr(parts[0].length()))
		if order != "":
			send_chat(Op.CHAT_COMMAND, order)
	elif name == GameData.text(IDS_CMD_MOUNT).to_lower():

		send_commander_mount()
	elif name == GameData.text(IDS_CMD_ADDFRIEND).to_lower():

		if parts.size() >= 2:
			_send_friend_name(Op.FRIEND_ADD, parts[1])
		else:
			_system_message(GameData.text(IDS_FRIEND_ADD_NO_TARGET), FRIEND_FAIL_COLOR)
	elif name == GameData.text(IDS_CMD_GAME_SAVE).to_lower():
		send_game_save()
	elif name == GameData.text(IDS_CMD_CONFEDERACY).to_lower():
		_request_ally_create()
	elif name == GameData.text(IDS_CMD_BAN_KNIGHTS).to_lower():
		_request_ally_punish()
	elif name == GameData.text(IDS_CMD_QUIT_KNIGHTS).to_lower():
		_request_ally_quit()
	elif name == GameData.text(IDS_CMD_BASE).to_lower():
		send_siege_base_build()
	elif _event_modules.on_command(name, command.substr(parts[0].length())): pass
	elif not _gm_command(name, parts, command.substr(parts[0].length()).strip_edges())\
	and not _memory_command(name, parts) and not _perf_command(name, parts):
		_gesture_command(name)








func _request_trade_with_target() -> void :
	if _player == null:
		return
	if not KoPerTradeRules.can_request(_per_trade_phase()):
		_system_message(GameData.text(IDS_PER_TRADE_ALREADY), PER_TRADEING_OTHER_COLOR)
		return



	var stall_refusal: = KoRequestBlockRules.merchant_refusal_of(_own_stall_active(), merchants.has(target_id))
	if stall_refusal != KoRequestBlockRules.REFUSAL_NONE:
		_trade_refused(target_id, stall_refusal)
		return


	if not users.has(target_id):
		_system_message(GameData.text(IDS_HELP_TRADE) % GameData.text(IDS_CMD_TRADE), NOTICE_COLOR)
		return
	var avatar: Node3D = _user_avatars.get(target_id)
	if avatar == null or (avatar is KoCharacter and (avatar as KoCharacter).is_dead()):
		_system_message(GameData.text(IDS_TRADE_BBS_FAIL5), ERROR_COLOR)
		return
	if avatar.position.distance_to(_player.position) >= _avatar_height(avatar) + 5.0:
		_system_message(TRADE_TOO_FAR_TEXT, ERROR_COLOR)
		return
	if _shop_window != null and _shop_window.visible:
		_system_message(GameData.text(IDS_TRADE_BBS_FAIL5), ERROR_COLOR)
		return
	if int(users[target_id].get("nation", Session.nation)) != Session.nation\
	and not can_trade_other_nation:
		_system_message(GameData.text(IDS_OTHER_NATION_USER), ERROR_COLOR)
		return

	var other_name: = str(users[target_id].get("name", ""))
	_system_message(other_name + GameData.text(IDS_PERSONAL_TRADE_REQUEST), 
		NOTICE_COLOR)
	send_trade_request(target_id, true)

	if _npc_event_window != null and _npc_event_window.visible:
		_npc_event_window.close()
	if _quest_talk_window != null and _quest_talk_window.visible:
		_quest_talk_window.close()
	if _quest_menu_window != null and _quest_menu_window.visible:
		_quest_menu_window.close()

	_per_trade_enter_wait(other_name, target_id)





func _update_state_bar(immediate: bool = false, exp_immediate: bool = false) -> void :
	if _state_bar != null:
		_state_bar.update_values(hp, max_hp, mp, max_mp, exp, max_exp, 
			immediate, exp_immediate)
	_update_state_page()
func _build_hud() -> void :
	_ui = KoUiManager.create(self)
	_messages = KoMessageBoxManager.create(_ui)


	_ui.world_wheel.connect( func(delta: int): _camera_zoom_step(delta * 0.05))








var _zone_loading: = false
var _held_packets: Array = []

var _zone_loaded_once: = false








func _load_zone() -> bool:
	_zone_loading = true

	Platform.set_session_stage("zone" if _zone_loaded_once else "entering")
	_show_loading("", 0)

	for node in [_objects, _water, _sky, _birds]:
		if node != null:
			remove_child(node)
			node.queue_free()

	_objects = null
	_water = null
	_sky = null
	_birds = null
	_reset_zone_terrain()

	var zone_name: = _zone_name(Session.zone_id)
	var outcome: = await KoZoneLoadGuard.run(_fetch_zone_packs.bind(zone_name), 
		_build_zone_terrain.bind(zone_name), _ask_zone_load_failed)
	if outcome != KoZoneLoadGuard.Cmd.READY:
		_abandon_zone_load(outcome)
		return false

	_write("Arazi: %s (%dx%d m)" % [zone_name, _terrain.world_size, 
		_terrain.world_size])


	_terrain.update(_position, KoSky.view_distance())
	_load_minimap()
	await get_tree().process_frame
	await _build_static_objects(zone_name)
	_build_water(zone_name)
	_build_sky(zone_name)

	_zone_lights.load_zone(zone_name)

	_birds = KoBirds.new()
	add_child(_birds)
	var bird_count: = _birds.load_zone(zone_name)
	if bird_count > 0:
		_write("Kuslar: %d" % bird_count)














	var warm_up: = _fx.warm_up(_camera, KoCharacter.warm_up_materials() + KoMaterial.world_warm_up_materials()
		+ KoCharacterShadow.warm_up_materials(), KoStaticObjects.warm_up_materials(), KoWeather.warm_up_materials(), 
		KoCharacter.warm_up_skinned_materials())
	var sky_warm_up: = _sky.warm_up()
	var shadow_warm_up: = _shadows.warm_up()
	_preload_fx()
	await get_tree().process_frame
	await get_tree().process_frame
	warm_up.queue_free()
	sky_warm_up.queue_free()
	if shadow_warm_up != null:
		shadow_warm_up.queue_free()

	_hide_loading()
	_finish_zone_loading()
	return true



func _reset_zone_terrain() -> void :
	if _terrain != null:
		remove_child(_terrain)
		_terrain.queue_free()
	_terrain = KoTerrain.new()


	if _fx != null:
		_fx.height_at = _terrain.height_at
	add_child(_terrain)




	if _target_symbol != null:
		_target_symbol.queue_free()
	_target_symbol = KoTargetSymbol.create()
	if _target_symbol != null:
		_target_symbol.height_at = _terrain.height_at
		add_child(_target_symbol)




func _fetch_zone_packs(zone_name: String) -> bool:
	if zone_name == "":
		_write("Bolge bilinmiyor (%d)" % Session.zone_id)
		return false
	if not await Packs.ensure("zone_" + zone_name, 
			"res://converted/zones/%s.terrain" % zone_name):
		_write("Bolge paketi alinamadi: zone_%s" % zone_name)
		return false
	if not await Packs.ensure("npcs", "res://converted/models/100.n3model"):
		_write("NPC paketi alinamadi: npcs")
		return false
	return true


func _build_zone_terrain(previous: int, zone_name: String) -> bool:
	if previous > 0:
		_reset_zone_terrain()
	_show_loading("Loading Terrain Patch Data...", 0)
	await get_tree().process_frame


	_trim_caches(1, "zone")
	if _terrain.load_zone(zone_name):

		_terrain.edge_margin = KoTerrainEdgeRules.edge_margin(Session.zone_id)
		return true
	_write("Arazi yuklenemedi (bolge %d). Once donusturucuyu calistir:"
		%Session.zone_id)
	_write("  n3convert terrain --zone %d" % (Session.zone_id * 10))
	return false



func _ask_zone_load_failed() -> int:
	return await KoZoneLoadGuard.ask_player(_messages, 
		func() -> bool: return Net.target != Net.Target.NONE, Platform.shell_outdated())





func _abandon_zone_load(outcome: KoZoneLoadGuard.Cmd) -> void :
	_held_packets.clear()
	var reason: = "baglanti yok"
	if outcome == KoZoneLoadGuard.Cmd.LEAVE:
		reason = "karakter secimi"
	elif outcome == KoZoneLoadGuard.Cmd.RELOAD:
		reason = "sayfa eski, yenileniyor"
	_write("Bolge yuklemesi birakildi (bolge %d, %s)" % [Session.zone_id, reason])
	if outcome == KoZoneLoadGuard.Cmd.LEAVE:
		_return_to_character_select()
	elif outcome == KoZoneLoadGuard.Cmd.RELOAD:
		Platform.reload_for_update()



func _finish_zone_loading() -> void :
	_zone_loading = false

	if KoPerfMonitor.on: _perf.world_entered(Session.zone_id)

	_zone_loaded_once = true
	Platform.set_session_stage("ingame")
	while not _held_packets.is_empty() and not _zone_loading:
		var held: Array = _held_packets.pop_front()
		_on_packet(held[0], held[1])

func _on_pack_progress(pack: String, received: int, total: int) -> void :
	var percent: = 0 if total <= 0 else clampi(received * 100 / total, 0, 100)
	_show_loading("Loading Character Data... %d %%" % percent if pack == "npcs" else "", 
		percent)



func _zone_entry(server_zone: int) -> Dictionary:
	var path: = "res://converted/zones/index.json"
	if not FileAccess.file_exists(path):
		return {}

	var parsed = JSON.parse_string(FileAccess.get_file_as_string(path))
	if typeof(parsed) != TYPE_DICTIONARY:
		return {}

	return parsed.get(str(server_zone * 10), {})

func _zone_name(server_zone: int) -> String:
	return _zone_entry(server_zone).get("name", "")




func _build_static_objects(zone_name: String) -> void :
	_objects = KoStaticObjects.new()
	add_child(_objects)
	_objects.progress.connect( func(loaded: int, total: int):
		var percent: = mini((loaded + 1) * 100 / maxi(total, 1), 100)
		_show_loading("Loading Objects... %d %%" % percent, percent))

	if not await _objects.load_zone(zone_name):
		_write("Nesne yerlesimi yok. Donusturucu: n3convert objects --zone %d"
			%(Session.zone_id * 10))
		return

	_write("Nesneler: %d parca, %d carpisma ucgeni" % [
		_objects.instance_count, _objects.collision.triangle_count])


func _build_water(zone_name: String) -> void :
	_water = KoWater.new()
	add_child(_water)

	if _water.load_zone(zone_name):
		_write("Su: %d yuzey" % _water.surface_count)


func _build_sky(zone_name: String) -> void :
	_sky = KoSky.new()
	add_child(_sky)

	_sky.set_fixed_sun_hour(int(_zone_entry(Session.zone_id).get("fixed_sun_hour", 0)))

	if not _sky.load_zone(zone_name):
		_write("Gokyuzu ayari yok (bolge %s)." % zone_name)


func _load_minimap() -> void :
	if _state_bar == null:
		return

	var zone: = _zone_entry(Session.zone_id)



	_indicate_enemy_player = bool(zone.get("indicate_enemy_player", true))
	var minimap: String = zone.get("minimap", "")
	if minimap == "":
		return

	var texture_path: = "res://converted/textures/" + minimap
	if not ResourceLoader.exists(texture_path):
		return

	_state_bar.load_map(load(texture_path), _terrain.world_size)



func _write(message: String) -> void :
	print(message)




func _exit_tree() -> void :
	Cursor.attack_continuous = false

	Cursor.end_look()

	Platform.set_leave_guard(false)

	Platform.set_session_stage("start")

	if _perf != null:
		_perf.close()
		_perf = null

	_zone_lights.clear()

	get_tree().auto_accept_quit = true


	if not Session.returning_to_select:
		Settings.user_run = 1 if running else 0
		Settings.camera_mode = _viewpoint
		Settings.save_profile()

	_release_sound()

func _process(delta: float) -> void :


	if KoPerfMonitor.on: _perf.begin()


	if Platform.leave_requested():
		_request_exit()
	_tick_link_notice()
	if KoPerfMonitor.on: _perf.mark("sekme kapatma")


	var hotkey: = _hotkey_pressed
	_hotkey_pressed = -1


	if Cursor.looking() and not _look_drag_allowed():
		Cursor.end_look()


	if _zone_loading:
		_memory_wall_last = 0
		return




	if _trade_window != null and KoPerTradeRules.hidden_window_cancels(_per_trade_phase(), _trade_window.visible):
		_per_trade_leave(PerTradeResult.MY_CANCEL)
	_close_player_windows_of_gone()
	if KoPerfMonitor.on: _perf.mark("bakis+takas")



	_trigger_hotkey(hotkey)
	if KoPerfMonitor.on: _perf.mark("kisayol")

	_tick_harpy_bans(delta)
	if KoPerfMonitor.on: _perf.mark("harpy")

	_tick_event_modules(delta)
	if KoPerfMonitor.on: _perf.mark("olay modulu")
	_update_movement(delta)
	_tick_tracker_loot_movement()
	_tick_tracker_loot_automation()
	_tick_loot_test()
	if KoPerfMonitor.on: _perf.mark("hareket")
	_tick_object_collision(delta)
	if KoPerfMonitor.on: _perf.mark("nesne carpismasi")

	if _player is Node3D and _fx != null:
		SoundMgr.set_listener(_position, _fx.char_direction(_player as Node3D))
	if KoPerfMonitor.on: _perf.mark("ses dinleyicisi")
	_tick_mb_rotate(delta)
	_tick_edge_rotate(delta)
	if KoPerfMonitor.on: _perf.mark("fare donusu")
	_update_camera()
	if KoPerfMonitor.on: _perf.mark("kamera")
	if _sky != null:
		_sky.update(delta)
		_camera.far = _sky.far_plane
	if KoPerfMonitor.on: _perf.mark("gokyuzu")


	_terrain.update(KoWorld.to_world(_camera.global_position), _camera.far)
	if KoPerfMonitor.on: _perf.mark("arazi")
	_update_own_lod()
	if KoPerfMonitor.on: _perf.mark("kendi LOD")
	_update_shadows()
	if KoPerfMonitor.on: _perf.mark("golge")
	if _weather != null:
		_weather.follow(KoWorld.to_scene(_position))
	if KoPerfMonitor.on: _perf.mark("hava")
	if _water != null:
		_water.update(delta)
	if KoPerfMonitor.on: _perf.mark("su")
	if _state_bar != null:

		_state_bar.update_position(_position, _yaw)
	if KoPerfMonitor.on: _perf.mark("durum cubugu")
	_tick_stealth_view()
	if KoPerfMonitor.on: _perf.mark("gizlenme gorusu")
	if _watch_move:
		_watch_tick(delta)
	if KoPerfMonitor.on: _perf.mark("test")
	_update_target_symbol()
	_tick_target_bar(delta)
	if KoPerfMonitor.on: _perf.mark("hedef")
	_update_avatars(delta)
	if KoPerfMonitor.on: _perf.mark("karakter esitleme")
	_update_nameplates(delta)
	if KoPerfMonitor.on: _perf.mark("isim etiketi")
	_tick_clan_symbols()
	if KoPerfMonitor.on: _perf.mark("klan sembolu")
	_update_minimap_marks()
	if KoPerfMonitor.on: _perf.mark("mini harita")
	_update_bgm()
	if KoPerfMonitor.on: _perf.mark("muzik")
	_update_merchants()
	_tick_merchant_view()
	if KoPerfMonitor.on: _perf.mark("tezgah")
	_tick_skill_timers(delta)
	if KoPerfMonitor.on: _perf.mark("beceri sayaci")
	_tick_own_revival(delta)
	_process_casting(delta)
	if KoPerfMonitor.on: _perf.mark("buyu okuma")
	_tick_skill_queue(delta)
	_tick_tracker_skill_queue(delta)
	if KoPerfMonitor.on: _perf.mark("beceri sirasi")
	if _debug_skill:
		_tick_clip_debug()
	if KoPerfMonitor.on: _perf.mark("test")
	_tick_region_magic(delta)
	if KoPerfMonitor.on: _perf.mark("alan buyusu")
	_tick_skill_tests()
	_tick_trade_name_test()
	_tick_target_name_test()
	if KoPerfMonitor.on: _perf.mark("test")
	_update_combat(delta)
	_tick_tracker_automation()
	if KoPerfMonitor.on: _perf.mark("savas")
	_tick_genie(delta)
	if KoPerfMonitor.on: _perf.mark("genie")
	_tick_auto_loot(delta)
	_tick_premium_hud(delta)
	if KoPerfMonitor.on: _perf.mark("oto loot")


	if in_world and not _pending_wear.is_empty()\
	and _pending_item_move.is_empty():
		if not _wear_listed:
			_wear_listed = true
			for index in inventory.size():
				var worn_id: int = inventory[index].get("id", 0)
				if worn_id > 0:
					var worn = GameData.item(worn_id)
					_write("CANTA %d: %d %s attach=%s" % [index, worn_id, 
						"?" if worn == null else str(worn.get("name", "")), 
						"?" if worn == null else str(worn.get("attach", -1))])
		_inv_ops_something(KoInventory.AREA_BAG, _pending_wear.pop_front(), "", -1)
	if KoPerfMonitor.on: _perf.mark("test")
	_quest_list_timer = maxf(_quest_list_timer - delta, 0.0)
	_tick_main_timers()
	if KoPerfMonitor.on: _perf.mark("ana sayaclar")


	if _pending_exit != "" and in_world:
		_exit_test_delay -= delta
		if _exit_test_delay <= 0.0:
			var which: = _pending_exit
			_pending_exit = ""
			if which == "chr":
				_on_character_select_requested()
			else:
				_on_quit_requested()



	if (_auto_confirm or _auto_attack_test) and _messages != null:
		var box: = _messages.focus_box()
		if box != null:
			box.confirm()
	if KoPerfMonitor.on: _perf.mark("test")

	if _memory_watch:
		_memory_tick(delta)
	if KoPerfMonitor.on: _perf.mark("bellek kaydi")

	if _perf_dump:
		_perf_timer += delta
		if _perf_timer >= PERF_DUMP_INTERVAL:
			_perf_timer = 0.0
			_dump_performance()

	_maybe_capture(delta)
	if KoPerfMonitor.on:
		_perf.mark("test")
		_perf.frame(delta)



func _perf_set(enabled: bool) -> void :
	KoPerfMonitor.on = enabled
	if _perf != null:
		_perf.close()
		_perf = null
	if enabled:
		_perf = KoPerfMonitor.open(self, _perf_scene_counts, _perf_refreshed, _perf_scene_info)




func _perf_scene_counts() -> Dictionary:
	var shown: = 0
	var band_total: = PackedInt32Array()
	band_total.resize(KoPerfMonitor.DISTANCE_BANDS.size() + 1)
	var band_shown: = band_total.duplicate()
	for group in [_user_avatars, _npc_avatars]:
		for id in group:
			var avatar = group[id]
			var on_screen: bool = avatar is KoCharacter and (avatar as KoCharacter).visible\
			and not (avatar as KoCharacter).is_animation_paused()
			if on_screen:
				shown += 1
			if avatar is Node3D and _player != null:
				var band: = KoPerfMonitor.distance_band((avatar as Node3D).position.distance_to(_player.position))
				band_total[band] += 1
				band_shown[band] += 1 if on_screen else 0
	return {"shown": shown, "total": users.size() + npcs.size(), "zone": Session.zone_id, 
		"bands": KoPerfMonitor.bands_report(band_total, band_shown)}



func _perf_scene_info() -> Dictionary:
	var roots: Array = [["terrain", _terrain], ["objects", _objects], ["water", _water], ["sky", _sky], 
		["weather", _weather], ["birds", _birds], ["fx", _fx], ["shadows", _shadows]]
	for group in [_user_avatars, _npc_avatars]:
		for id in group:
			roots.append([KoPerfMonitor.CENSUS_CHARACTERS, group[id]])
	if _player != null:
		roots.append([KoPerfMonitor.CENSUS_CHARACTERS, _player])
	var plates: = 0
	for id in _nameplates:
		if (_nameplates[id] as Control).visible:
			plates += 1
	return {"camera": _camera, "roots": roots, "map_size": _terrain.world_size if _terrain != null else 0.0, 
		"zone": Session.zone_id, "position": _position, 
		"culling": {"character_lod": _chr_lod_cull}, 
		"nameplates": {"visible": plates, "total": _nameplates.size()}}


func _perf_refreshed(lines: PackedStringArray) -> void :
	if _perf_dump:
		for line in lines:
			_write("KARE " + line)

func _maybe_capture(delta: float) -> void :
	if _screenshot_path == "" or not in_world:
		return




	_screenshot_delay += delta
	var wait: = _shot_wait if _shot_wait > 0.0\
	else (50.0 if _auto_attack_test or _pending_npc_type >= 0
		or _merchant_auto or _warp_test else 5.0)
	if _screenshot_delay < wait:
		return

	var image: = get_viewport().get_texture().get_image()
	image.save_png(_screenshot_path)
	_write("Ekran goruntusu: " + _screenshot_path)
	_write("Konum: (%.1f, %.1f, %.1f) yon=%.2f" % [_position.x, _position.y, 
		_position.z, _yaw])


	for id: int in users:
		var avatar: = _built_avatar_of(id)
		if avatar is KoCharacter:
			_write("Uzak oyuncu %s: animasyon %d" % [
				users[id].get("name", ""), (avatar as KoCharacter).current_animation()])

	for id: int in _corpses:
		var body: KoCharacter = _corpses[id]["avatar"]
		_write("Ceset %d: sure=%.1f gizli=%s gorunur=%s yigin=%d sandik=%s" % [id, 
			body.time_after_death, str(body.corpse_hidden), str(body.visible), 
			int(_corpses[id]["record"].get("bundle", 0)), str(_item_boxes.has(id))])
	_screenshot_path = ""
	get_tree().quit()

func _update_movement(delta: float) -> void :

	if _harpy_held:
		_position = KoWorld.to_world(_player.position)
		return
	var forward: = 0.0
	var turn: = 0.0



	var key_walk: = false

	if _stick_movement() == Vector2.ZERO:
		_stick_view_yaw = INF





	var typing: = _is_typing()




	if typing and not _was_typing:
		_typing_forward = 0.0
		if _moving and not _target_or_pos_move:
			_typing_forward = -1.0 if _backing else 1.0

		_move_keys_held = 0
		_move_tap_since = -1.0
	elif not typing and _was_typing:


		if _typing_forward > 0.0 and _moving and not _move_continuous and not dead:
			_move_continuous = true
			_set_move_buttons_down(true)
		_typing_forward = 0.0
	_was_typing = typing
	if typing and not dead and not _merchant_locked():
		forward = _typing_forward
		if _move_continuous and forward == 0.0:
			forward = 1.0


	if not dead and not typing:




		var stick: = _stick_movement()
		var stick_asks_close: = merchant_stick_asks_close(stick)
		var held_keys: = 0


		if _merchant_locked():
			if _merchant_state == MerchantState.SELLING:
				turn = _key_turn() + (0.0 if stick_asks_close else stick.x)
				if stick_asks_close and not _merchant_stick_was_down:
					_merchant_request_close()
		elif not _per_trading():

			held_keys = _move_tap_filter(_held_move_keys(stick))



			var walk_keys: = held_keys
			if KoSkillRules.held_walk_waits_for_read(_reading_arrow(), genie_running):
				walk_keys &= ~ _move_keys_held
			if walk_keys & MOVE_KEY_FORWARD_BITS:
				forward += 1.0
			if walk_keys & MOVE_KEY_BACK_BITS:
				forward -= 1.0
			turn += _key_turn()


			if turn != 0.0 and _dropped_item_window != null:
				_dropped_item_window.leave_dropped_state()






			if walk_keys & MOVE_KEY_STICK_BIT:
				if _move_keys_held == 0:
					_on_move_key_pressed()
				_face_stick(stick)
				forward += 1.0
			key_walk = walk_keys != 0

		_merchant_stick_was_down = stick_asks_close






		if not _per_trading():
			if _move_keys_held & ~ held_keys:
				_command_move_stop()
			_move_keys_held = held_keys


		if _move_continuous and forward == 0.0:
			forward = 1.0




	_tick_hold_move()

	if turn != 0.0:
		_yaw = wrapf(_yaw + clampf(turn, -1.0, 1.0) * ROTATE_KEY_SPEED * delta, 
			- PI, PI)


		_yaw_target = _yaw


	if _walk_file != "":
		if not in_world:
			_walk_remaining = 0.0
		else:
			_walk_file_poll -= delta
			if _walk_file_poll <= 0.0:
				_walk_file_poll = 0.05
				var content: = FileAccess.get_file_as_string(_walk_file)\
				if FileAccess.file_exists(_walk_file) else ""
				if not _walk_file_primed:

					_walk_file_primed = true
					_walk_file_seen = content
					_walk_remaining = 0.0
				elif content != _walk_file_seen:
					_walk_file_seen = content
					_walk_start = Vector3.ZERO


					var text: = content.strip_edges()
					if text.begins_with("w") or text.begins_with("r"):
						running = text.begins_with("r")
						text = text.substr(1)
					var seconds: = float(text) if text.is_valid_float() else 0.0
					_walk_direction = -1.0 if seconds < 0.0 else 1.0
					_walk_remaining = absf(seconds) if absf(seconds) > 0.0 and absf(seconds) < 100.0 else _walk_pending
			elif not _walk_file_primed:
				_walk_remaining = 0.0

	if _walk_remaining > 0.0 and in_world:
		if _walk_start == Vector3.ZERO:
			_walk_start = _position
		_walk_remaining -= delta
		forward += _walk_direction
		if _walk_remaining <= 0.0:
			_write("Yuruyus testi: %.1f,%.1f -> %.1f,%.1f (%.1f m)" % [
				_walk_start.x, _walk_start.z, _position.x, _position.z, 
				Vector2(_position.x - _walk_start.x, _position.z - _walk_start.z).length()])





	if forward != 0.0:
		if _ui != null and not _genie_acting:
			_ui.user_move_hide()
		_command_sit_down(false, false, true)
		if _move_held():
			forward = 0.0



	var backing: = forward < 0.0
	var direction: = Vector3.ZERO






	if _target_or_pos_move and not dead and not _stand_still\
	and (forward == 0.0 or _stick_movement() == Vector2.ZERO):
		var chase: = _target_or_pos_move_direction()
		if _tracker_loot_move_mode == "bundle" and _now() >= _tracker_loot_debug_next:
			_tracker_loot_debug_next = _now() + 1.0
			_write("LOOT_MOVE_TICK pos=(%.2f,%.2f) target=(%.2f,%.2f) chase=(%.3f,%.3f) start_check=%s moving=%s held=%s genie_hold=%s stand_still=%s" % [_position.x, _position.z, _move_target_pos.x, _move_target_pos.z, chase.x, chase.z, str(_move_start_check), str(_moving), str(_move_held()), str(_genie_holds_place()), str(_stand_still)])
		if chase.is_zero_approx():
			forward = 0.0
		elif forward == 0.0:
			direction = chase
	if forward != 0.0:
		direction = KoWorld.direction_from_yaw(_yaw) * signf(forward)



	if (_auto_attack_test or _pending_npc_type >= 0 or _pending_warp >= 0)\
	and direction.is_zero_approx() and not _stand_still\
	and target_id >= 0 and npcs.has(target_id)\
	and npcs[target_id].has("position"):
		var goal: Vector3 = npcs[target_id]["position"]
		var stop_distance: = _npc_event_limit(target_id) - 1.0\
		if _pending_npc_type >= 0\
		else _attackable_distance(target_id) - 0.1

		var to_goal: = goal - _position
		to_goal.y = 0.0
		if to_goal.length() > stop_distance:
			direction = to_goal.normalized()
			_yaw = KoWorld.yaw_from_direction(direction)
			_yaw_target = _yaw

	# Lider takibi, yalnizca baska bir hareket komutu yoksa devreye girer.
	if _tracker_follow_leader_enabled and direction.is_zero_approx() \
			and forward == 0.0 and turn == 0.0 and not _target_or_pos_move \
			and not _stand_still and not _move_held() and not _move_keys_down() \
			and not typing and not dead:
		var leader_state: Dictionary = _tracker_party_leader_position()
		if bool(leader_state.get("valid", false)):
			var leader_position: Vector3 = leader_state.get("position", _position)
			var to_leader: Vector3 = leader_position - _position
			to_leader.y = 0.0
			if to_leader.length() > 2.5:
				direction = to_leader.normalized()
				_yaw = KoWorld.yaw_from_direction(direction)
				_yaw_target = _yaw


	if _test_cam_distance > 0.0 and in_world:
		_viewpoint = ViewPoint.THIRD_PERSON
		_camera_distance = _test_cam_distance
		_camera_pitch = _test_cam_pitch
		_camera_yaw = _yaw

	if _face_target != Vector3.ZERO and in_world and direction.is_zero_approx():
		var to_face: = _face_target - _position
		to_face.y = 0.0
		if to_face.length_squared() > 0.01:
			_yaw = KoWorld.yaw_from_direction(to_face)
			_yaw_target = _yaw


	var start_check: = _move_start_check
	_move_start_check = false
	var was_moving: = _moving
	var was_backing: = _backing
	_moving = direction.length_squared() > 0.0 and in_world
	_backing = backing and _moving



	_note_step(was_moving, delta, not key_walk)

	if _moving:
		direction = direction.normalized()

		var distance: = _move_speed() * KoWorld.frame_seconds(delta)





		if start_check and distance != 0.0 and _check_collision(
				_position + direction * distance, direction, distance) == null:
			if _tracker_loot_move_mode == "bundle":
				_write("LOOT_MOVE_START_CHECK_REJECTED pos=(%.2f,%.2f) target=(%.2f,%.2f) direction=(%.3f,%.3f) distance=%.3f" % [_position.x, _position.z, _move_target_pos.x, _move_target_pos.z, direction.x, direction.z, distance])
			_command_move_stop()
			was_moving = false
			was_backing = false







		elif not _step(direction, distance):
			if _tracker_loot_move_mode == "bundle":
				_write("LOOT_MOVE_STEP_REJECTED pos=(%.2f,%.2f) target=(%.2f,%.2f) direction=(%.3f,%.3f) distance=%.3f" % [_position.x, _position.z, _move_target_pos.x, _move_target_pos.z, direction.x, direction.z, distance])
			_command_move_stop()
			if in_world:
				_send_move(false, false)
			was_moving = false
			was_backing = false


		if start_check:
			_set_move_buttons_down(true)

	if (_moving != was_moving or _backing != was_backing)\
	and _player is KoCharacter:
		(_player as KoCharacter).apply_movement_state(_moving, running, _backing)

		_attack_after_move_command()




	if _yaw != _yaw_target and not dead:
		var yaw_gap: = angle_difference(_yaw, _yaw_target)
		var yaw_step: = KoCharacter.ROTATE_RADIANS_PER_SEC * delta
		if absf(yaw_gap) <= yaw_step:
			_yaw = _yaw_target
		else:
			_yaw = wrapf(_yaw + signf(yaw_gap) * yaw_step, - PI, PI)



	if not _self_motion.is_empty():
		_position.y = KoRemoteMotion.settle_height(_self_motion, _position.y, 
			KoWorld.frame_seconds(delta))



	_player.position = KoWorld.to_scene(_position)
	_player.rotation.y = KoWorld.yaw_to_scene(_yaw)

	if not in_world:
		return

	_move_timer += delta
	if _moving and ( not was_moving or _move_timer >= _move_send_interval or _stick_heading_stale()):
		_send_move(true, was_moving)
		_move_timer = 0.0
	elif was_moving and not _moving:
		_send_move(false, false)
		_move_timer = 0.0

	_rotate_timer += delta
	if not _move_continuous and _yaw != _yaw_sent\
	and _rotate_timer >= ROTATE_PACKET_INTERVAL:
		_send_rotate()


func _stick_movement() -> Vector2:
	return _ui.touch.movement if _ui != null and _ui.touch != null else Vector2.ZERO


var _stick_view_yaw: = INF





func _face_stick(stick: Vector2) -> void :
	var view_yaw: = _camera_yaw
	if _viewpoint == ViewPoint.THIRD_PERSON:
		_stick_view_yaw = INF
	else:
		if is_inf(_stick_view_yaw):
			_stick_view_yaw = _yaw
		view_yaw = _stick_view_yaw
	_yaw = KoTouchControls.screen_yaw(view_yaw, stick)
	_yaw_target = _yaw




func _stick_heading_stale() -> bool:
	return _stick_movement() != Vector2.ZERO and KoTouchControls.heading_stale(_move_sent_yaw, _yaw, _move_timer)


const BODY_BLOCK_RANGE: = 32.0
const BODY_BLOCK_DIVISOR: = 2.5




func _place_player(position: Vector3) -> void :
	_stop_sent = false
	if _terrain.map_size > 0:
		var terrain_height: = _terrain.height_at(position.x, position.z)
		var object_height: = - INF if _objects == null\
		else _objects.collision.height_nearest(position)
		position.y = object_height\
		if absf(position.y - object_height) < absf(position.y - terrain_height)\
		else terrain_height
	_position = position
	KoRemoteMotion.place(_self_motion, _position)
func _init_player_position(position: Vector3) -> void :
	if _player == null:
		_place_player(position)
		return












	_target_or_pos_move = false
	_move_target_id = -1

	_place_player(position)
	_player.position = KoWorld.to_scene(_position)
	_moving = false
	_backing = false
	_move_timer = 0.0
	_yaw_sent = _yaw
	_command_sit_down(false, false, true)
	_clear_target()



	_object_target_id = 0
	if _player is KoCharacter:
		(_player as KoCharacter).apply_movement_state(false)

		(_player as KoCharacter).force_basic()





func _regenerate_player_collision() -> void :
	if _player is KoCharacter:
		var body: = _player as KoCharacter
		body.regenerate_collision_mesh(body.basic_end_frame())





func _step(direction: Vector3, distance: float) -> bool:
	if distance == 0.0:
		return true
	var next: = _position + direction * distance
	var y_next = _check_collision(next, direction, distance)
	if y_next == null:
		return false
	_position.x = next.x
	_position.z = next.z
	KoRemoteMotion.force_height(_self_motion, y_next)
	return true












func _check_collision(next: Vector3, direction: Vector3, distance: float):
	var manager: = my_authority == Op.AUTHORITY_MANAGER

	var reason: = ""


	if not manager and not _terrain.is_in_terrain(next.x, next.z):
		reason = KoMoveRule.REASON_BORDER






	if reason == "" and not manager:
		for id: int in users:
			var avatar: Node3D = _user_avatars.get(id)
			if avatar == null or (avatar is KoCharacter and (avatar as KoCharacter).is_dying()):
				continue

			if _unseen(id):
				continue
			if _is_hostile_id(id) and _body_blocks(avatar, next):
				reason = "oyuncu govdesi %d" % id
				break



	var y_next: = 0.0
	if reason == "":
		var collision: KoCollision = null if _objects == null else _objects.collision
		var result: = KoMoveRule.surface(_terrain, collision, _position, next, direction, 
			distance, manager)
		reason = result[0]
		y_next = result[1]

	if reason != "":
		if _tracker_loot_move_mode == "bundle":
			_write("LOOT_MOVE_COLLISION_BLOCK reason=%s pos=(%.2f,%.2f) next=(%.2f,%.2f) direction=(%.3f,%.3f) distance=%.3f start_check=%s" % [reason, _position.x, _position.z, next.x, next.z, direction.x, direction.z, distance, str(_move_start_check)])
		if _debug_skill:
			_write("CARPISMA %s: (%.1f, %.1f) -> (%.1f, %.1f)"
				%[reason, _position.x, _position.z, next.x, next.z])
		return null
	return y_next





func _body_blocks(avatar: Node3D, next: Vector3) -> bool:
	var there: = KoWorld.to_world(avatar.position)
	var distance: = (there - _position).length()
	if distance >= BODY_BLOCK_RANGE:
		return false
	if distance >= (_avatar_height(avatar) + _avatar_height(_player)) / BODY_BLOCK_DIVISOR:
		return false
	return (there - next).length() < distance




func _tick_object_collision(delta: float) -> void :
	if _objects == null or _camera == null:
		return
	_objects.collision.tick(KoWorld.to_world(_camera.global_position), _camera.far, 
		_camera.get_frustum(), KoWorld.frame_seconds(delta))





func _move_speed() -> float:
	var base: = WALK_SPEED if _backing\
	else WALK_SPEED * (RUN_MULTIPLIER if running else 1.0)


	if my_authority == Op.AUTHORITY_MANAGER and _key_held(KEY_Q)\
	and not _is_typing():
		return base * _move_delta * GM_TURBO_MULTIPLIER
	return base * _move_delta


const GM_TURBO_MULTIPLIER: = 10.0



func _toggle_run() -> void :
	running = not running
	if _player is KoCharacter and _moving:
		(_player as KoCharacter).apply_movement_state(true, running)
	_update_command_bar()
	_set_move_buttons_down(_move_continuous)


func _set_move_buttons_down(down: bool) -> void :
	if _command_bar != null:
		_command_bar.set_down(["btn_walk", "btn_run"], down)




const SIT_INTERVAL: = 0.5



var _sit_time: = - SIT_INTERVAL - 1.0









func _command_sit_down(limit_interval: bool, sit_down: bool, 
		immediate: bool = false) -> void :
	if dead:
		return

	if sit_down == sitting:
		return



	var now: = _now()
	if limit_interval and now - _sit_time < SIT_INTERVAL:
		return

	if sit_down:


		if _moving:
			return

		if _is_casting():
			return

		if attacking:
			_stop_auto_attack()

	if limit_interval:
		_sit_time = now

	sitting = sit_down

	var writer: = PacketWriter.new(Op.WIZ_STATE_CHANGE)
	writer.u8(Op.SP_STATE_CHANGE_SITDOWN)
	writer.i16(2 if sitting else 1)
	Net.send(writer)

	if _player is KoCharacter:
		if sitting:
			(_player as KoCharacter).sit_down(immediate)
		else:
			(_player as KoCharacter).stand_up(immediate)
	_update_command_bar()

	if _command_bar != null:
		_command_bar.set_down(["btn_sit", "btn_stand"], true)



var _stop_sent: = false
var _stop_sent_key: = Vector3i.ZERO

var _move_sent_yaw: = 0.0




func _send_move(moving: bool, continuous: bool) -> void :
	var target: = _position
	var speed: = 0.0
	var flags: = 0



	if moving and dead:
		return
	if not moving:

		_clear_target_pointer()
		_target_or_pos_move = false
		_move_target_id = -1

	if moving:



		speed = - _move_speed() if _backing else _move_speed()
		flags |= 1
		var heading: = KoWorld.direction_from_yaw(_yaw)
		target = _position + heading * speed * KoMoveSendRules.LEAD
		_move_sent_yaw = _yaw
	if continuous:
		flags |= 2






	if moving and KoMoveSendRules.wire_speed(speed) == 0:
		moving = false
		target = _position
		speed = 0.0
		flags = 0



	var stop_key: = Vector3i(int(target.x * 10.0), int(target.y * 10.0), int(target.z * 10.0))
	if not moving and _stop_sent and stop_key == _stop_sent_key:
		return
	_stop_sent = not moving
	_stop_sent_key = stop_key

	var writer: = PacketWriter.new(Op.WIZ_MOVE)
	writer.coord(target.x)
	writer.coord(target.z)
	writer.coord_y(target.y)
	writer.u16(int(speed * 10.0) & 65535)
	writer.u8(flags)
	Net.send(writer)
	if _debug_skill:
		_write("HAREKET kare=%d %s bayrak=%d (%.1f, %.1f)" % [
			Engine.get_process_frames(), "yuru" if moving else "DUR", flags, 
			target.x, target.z])


func _send_rotate() -> void :

	if dead:
		return
	var writer: = PacketWriter.new(Op.WIZ_ROTATE)
	writer.i16(int(_yaw * 100.0))
	Net.send(writer)
	_yaw_sent = _yaw
	_rotate_timer = 0.0






func send_chat(chat_type: int, text: String) -> void :
	var bytes: = KoText.encode(text)
	if bytes.is_empty() or bytes.size() >= 128:
		return
	if (chat_type == Op.CHAT_CLAN or chat_type == Op.CHAT_ALLIANCE) and knights_id <= 0:
		return

	var writer: = PacketWriter.new(Op.WIZ_CHAT)
	writer.u8(chat_type)
	writer.i16(bytes.size())
	writer.raw(bytes)
	Net.send(writer)





func send_chat_target(target_id: String, open_box: = true) -> void :
	var bytes: = KoText.encode(target_id)
	if bytes.is_empty() or bytes.size() > 20:
		return


	_whisper_server_target = target_id
	if open_box:
		_whisper_open_on_confirm = target_id.to_lower()

	var writer: = PacketWriter.new(Op.WIZ_CHAT_TARGET)
	writer.i16(bytes.size())
	writer.raw(bytes)
	Net.send(writer)


func send_warp(x: float, z: float) -> void :
	var writer: = PacketWriter.new(Op.WIZ_WARP)
	writer.u16(int(x * 10.0))
	writer.u16(int(z * 10.0))
	Net.send(writer)



func _recv_warp(reader: PacketReader) -> void :
	var x: = reader.coord()
	var z: = reader.coord()



	var y: = _terrain.height_at(x, z)
	if _objects != null:
		y = maxf(y, _objects.collision.height_highest(x, z))
	var before: = _position
	_init_player_position(Vector3(x, y, z))

	_genie_on_warp(before, Vector3(x, y, z))


	if _fx != null:
		_fx.trigger(my_id, -1, KoFx.FXID_WARP_KARUS if Session.nation == Op.NATION_KARUS
			else KoFx.FXID_WARP_ELMORAD, my_id, -1)



func send_home() -> void :

	if _stunned:
		return

	if not KoGenieRules.health_lets_go_home(hp, max_hp):

		_system_message(GameData.text(IDS_ERR_GOTO_TOWN_OUT_OF_HP), 
			Color(1.0, 0.0, 1.0))
		return


	var writer: = PacketWriter.new()
	writer.u16(Op.WIZ_HOME)
	Net.send(writer)




func send_private_chat_block(blocked: bool) -> void :
	var writer: = PacketWriter.new(Op.WIZ_CHAT_TARGET)
	writer.i16(Op.CHAT_TARGET_BLOCK_SET)
	writer.u8(1 if blocked else 0)
	Net.send(writer)







func _recv_chat_target(reader: PacketReader) -> void :
	var result: = reader.u8()
	if not KoPrivateChatRules.carries_name(result):
		var blocked: = reader.u8() != 0
		if _chat_window != null:
			_chat_window.set_private_blocked(blocked)
		_system_message(GameData.text(KoPrivateChatRules.state_text(blocked)), NOTICE_COLOR)
		return

	var target_name: = reader.text2()
	if KoPrivateChatRules.selects_target(result):
		_whisper_server_target = target_name
		_whisper_true_name(target_name)
		_whisper_target_confirmed(target_name)
	else:
		if _whisper_server_target.to_lower() == target_name.to_lower():
			_whisper_server_target = ""
		if _whisper_open_on_confirm == target_name.to_lower():
			_whisper_open_on_confirm = ""

	_system_message("%s %s" % [target_name, GameData.text(KoPrivateChatRules.result_text(result))], 
		NOTICE_COLOR)





func _chat_message(text: String, color: Color = Color.WHITE, 
		mode: int = Op.CHAT_NORMAL) -> void :
	if text == "":
		return

	if _chat_window != null:
		_chat_window.append_line(text, color, mode)
	else:
		_write(text)


func _system_message(text: String, color: Color = Color.WHITE) -> void :
	if text == "" or _message_mute > 0:
		return

	if _message_window != null:
		_message_window.add_message(text, color)
	else:
		_write(text)



var _message_mute: = 0



const CHAT_COLORS: = {
	Op.CHAT_NORMAL: Color.WHITE, 
	Op.CHAT_PARTY: Color8(0, 192, 192), 
	Op.CHAT_FORCE: Color8(0, 192, 192), 
	Op.CHAT_SHOUT: Color8(248, 102, 5), 
	Op.CHAT_CLAN: Color8(0, 255, 0), 
	Op.CHAT_ALLIANCE: Color8(128, 255, 128), 
	Op.CHAT_PUBLIC: Color8(255, 255, 0), 
	Op.CHAT_WAR: Color8(255, 255, 0), 
	Op.CHAT_TITLE: Color8(255, 255, 0), 
	Op.CHAT_CONTINUE: Color8(255, 255, 0), 
	Op.CHAT_COMMAND: KoCommandChatRules.COLOR, 

	Op.CHAT_UNIQUE_DROP: Color8(0, 255, 0), 
}



func _recv_chat(reader: PacketReader) -> void :
	var mode: = reader.u8()
	var nation: = reader.u8()
	var sender_id: = reader.i16()
	var sender: = reader.text1()
	var message: = reader.text2()


	var line: = ("%s : %s" % [sender, message]) if sender != "" else message


	if mode == Op.CHAT_CONTINUE_DELETE:
		if _chat_window != null:
			_chat_window.delete_continue()
		return

	if mode == Op.CHAT_TITLE_DELETE:
		if _chat_window != null:
			_chat_window.set_notice_title("", Color.WHITE)
		return

	var color: Color = CHAT_COLORS.get(mode, Color.WHITE)


	if mode == Op.CHAT_TITLE:
		if _chat_window != null:
			_chat_window.set_notice_title(line, color)
		return




	if KoCommandChatRules.shows_in_war_marquee(mode) and _war_message != null:
		_war_message.set_message(line, color)

	line = _translate(line, mode, nation, sender_id)


	if mode == Op.CHAT_CONTINUE:
		if _chat_window != null:
			_chat_window.add_continue(line, color)
		return


	if mode == Op.CHAT_PLAIN_NOTICE and _event_modules.defers(-1, _chat_message.bind(line, color, mode)):
		return


	_show_balloon(mode, sender_id, line)
	if mode == Op.CHAT_PRIVATE:
		_whisper_recv_chat_msg(sender_id, sender, line)
	else:
		_chat_message(line, color, mode)




func _translate(line: String, mode: int, nation: int, sender_id: int) -> String:
	if mode not in [Op.CHAT_NORMAL, Op.CHAT_PRIVATE, Op.CHAT_SHOUT]:
		return line
	if nation == Session.nation or can_talk_other_nation:
		return line
	var talker: Dictionary = users.get(sender_id, {})
	if my_authority == Op.AUTHORITY_MANAGER or ( not talker.is_empty()
			and int(talker.get("authority", Op.AUTHORITY_USER)) == Op.AUTHORITY_MANAGER):
		return line

	var start: = line.find(":")
	if start < 0:
		return line

	var garbled: = line.substr(0, start)
	for _index in range(start, line.length()):
		garbled += char("!".unicode_at(0) + randi() % 10)

	return garbled


func _show_balloon(mode: int, sender_id: int, line: String) -> void :
	if mode != Op.CHAT_NORMAL and mode != Op.CHAT_SHOUT:
		return

	var plate: KoNameplate = _nameplates.get(sender_id)
	if plate == null:
		return

	var avatar: Node3D = _player if sender_id == my_id else _avatar_of(sender_id)
	if avatar == null\
	or avatar.position.distance_to(_player.position) >= BALLOON_RANGE:
		return

	plate.say(line, Color.WHITE if mode == Op.CHAT_NORMAL
		else Color8(248, 102, 5))










func _input(event: InputEvent) -> void :
	if not (event is InputEventMouseMotion) or not in_world or _zone_loading:
		return
	var motion: = event as InputEventMouseMotion
	if Cursor.look_owns_motion(Cursor.looking(), motion.button_mask) and _look_drag_allowed():
		_apply_look_drag(motion.relative)
		get_viewport().set_input_as_handled()
		return

	if _world_input_locked():
		return

	var point: = _ui.to_layer(motion.position)
	_tick_sign_tooltip(point, get_viewport().gui_get_hovered_control() != null)





static func sign_tooltip_ids(ids: Array, me: int, state: MerchantState) -> Array:
	if state == MerchantState.SELLING:
		return [me] if ids.has(me) else []
	if state != MerchantState.NONE:
		return []

	var ordered: = ids.duplicate()
	ordered.sort()
	if ordered.has(me):
		ordered.erase(me)
		ordered.push_front(me)
	return ordered



func _tick_sign_tooltip(point: Vector2, over_ui: bool) -> void :
	if _sign_tooltip == null:
		return

	if not over_ui:
		for id: int in sign_tooltip_ids(merchants.keys(), my_id, _merchant_state):
			var sign: KoMerchantSign = merchants[id].get("sign")
			if sign == null:
				continue
			var hit: = sign.slot_at(point)
			if not hit.is_empty():
				if _debug_skill and not _sign_tooltip.visible:
					_write("TABELA balonu: satici %d esya %d fiyat %d" % [id, 
						int(hit["slot"]["id"]), int(hit["price"])])
				var line: = (KoItemTooltip.PriceLine.SELL if bool(merchants[id].get("buying", false))
					else KoItemTooltip.PriceLine.BUY)
				_sign_tooltip.show_item(hit["slot"], _tooltip_player(), point, line, int(hit["price"]))
				return

	if _debug_skill and _sign_tooltip.visible:
		_write("TABELA balonu kapandi (arayuz=%s mesgul=%s)" % [str(over_ui), 
			str(_merchant_busy())])
	_sign_tooltip.hide_item()










func _perf_toggle_key(event: InputEvent) -> bool:
	if not _perf_keys or not (event is InputEventKey):
		return false
	var key: = event as InputEventKey
	if not key.pressed or key.echo:
		return false
	if key.keycode == KEY_F7:
		_merge_bodies = not _merge_bodies
		_write("Olcum: govde birlestirme %s" % ("ACIK" if _merge_bodies else "KAPALI"))
		return true
	return false

func _unhandled_input(event: InputEvent) -> void :

	if not in_world or _zone_loading or _harpy_held:
		return
	if _perf_toggle_key(event):
		get_viewport().set_input_as_handled()
		return




	if _chat_enter_key(event):
		get_viewport().set_input_as_handled()
		return


	if _per_trading():
		return




	if _merchant_locked():
		_merchant_locked_input(event)
		return

	if event is InputEventMouseMotion:


		var motion: = event as InputEventMouseMotion
		if motion.button_mask & MOUSE_BUTTON_MASK_RIGHT:
			_apply_look_drag(motion.relative)
		return

	if event is InputEventMouseButton:
		var button: = event as InputEventMouseButton
		match button.button_index:
			MOUSE_BUTTON_LEFT:
				if button.pressed:
					_on_left_press(button.position, button.double_click)
				else:
					_lb_world_down = false
			MOUSE_BUTTON_RIGHT:
				if button.pressed:
					_on_right_press(button.position, button.double_click)
				elif not button.canceled:
					_on_right_release(button.position)
			MOUSE_BUTTON_MIDDLE:


				if not button.pressed:
					_mb_rotate_time = 0.0
		return

	if event is InputEventKey and event.pressed and not event.echo and not _keyboard_muted():
		_on_world_key((event as InputEventKey).physical_keycode)





var _hotkey_pressed: = -1










func _shortcut_input(event: InputEvent) -> void :
	if _hotkey_blocked():
		return

	var key: = event as InputEventKey
	if key == null or not key.pressed or key.echo or _keyboard_muted():
		return
	if key.physical_keycode < KEY_1 or key.physical_keycode > KEY_8:
		return

	var slot: = int(key.physical_keycode - KEY_1)
	if _hotkey_pressed < 0 or slot < _hotkey_pressed:
		_hotkey_pressed = slot
	get_viewport().set_input_as_handled()




func _hotkey_blocked() -> bool:
	return not in_world or _zone_loading or _per_trading()\
	or _merchant_locked() or _is_typing() or _harpy_held




func _trigger_hotkey(slot: int) -> void :
	if slot < 0 or _hotkey_blocked() or _hotkey_bar == null:
		return
	_hotkey_bar.use_slot(slot)




func _toggle_player_names() -> void :
	Session.player_names_hidden = not Session.player_names_hidden



func _key_held(key: Key) -> bool:
	return not _keyboard_muted() and Input.is_physical_key_pressed(key)



func _mouse_held(button: MouseButton) -> bool:
	return Input.is_mouse_button_pressed(button)



func _key_turn() -> float:
	var turn: = 0.0
	if _key_held(KEY_A) or _key_held(KEY_LEFT):
		turn -= 1.0
	if _key_held(KEY_D) or _key_held(KEY_RIGHT):
		turn += 1.0
	return turn


func _keyboard_muted() -> bool:
	return _ui != null and _ui.keyboard_muted


func _is_typing() -> bool:



	return get_viewport().gui_get_focus_owner() is LineEdit



func _chat_enter_key(event: InputEvent) -> bool:
	var key: = event as InputEventKey
	if key == null or not key.pressed or key.echo or _keyboard_muted():
		return false
	if key.physical_keycode != KEY_ENTER and key.physical_keycode != KEY_KP_ENTER:
		return false
	if _is_typing() or _chat_window == null:
		return false
	_chat_window.focus_input()
	return true



func _on_world_key(keycode: Key) -> void :


	if keycode == KEY_F9:
		_command_camera_change()
		return



	if _is_typing():
		return

	match keycode:

		KEY_R:
			if attacking:
				_stop_auto_attack()
			else:
				_try_start_attack()

		KEY_T:
			_toggle_run()

		KEY_Z:
			_target_nearest(_is_hostile_id, INF)
		KEY_X:
			_target_nearest(_is_party_member, INF)
		KEY_B:


			_target_nearest( func(id: int) -> bool: return npcs.has(id), 
				float(Settings.view_distance))


		KEY_TAB:
			if party_members.size() >= 2 and _party_window != null:
				_party_window.pick_next_member()


		KEY_W, KEY_UP, KEY_S, KEY_DOWN:
			_move_key_pressed()

		KEY_E:
			if not _move_keys_down():
				_toggle_move_continuous()

		KEY_I:
			_toggle_window("inventory")
		KEY_U:
			_toggle_window("state")
		KEY_K:
			_toggle_window("skill")
		KEY_H:
			_on_command("cmd_list")
		KEY_C:
			_command_sit_down(true, not sitting)
		KEY_F10:
			_toggle_help()
		KEY_M:
			_toggle_window("minimap")

		KEY_O:
			_toggle_player_names()

		KEY_PAGEUP:
			if _hotkey_bar != null:
				_hotkey_bar.change_page(-1)
		KEY_PAGEDOWN:
			if _hotkey_bar != null:
				_hotkey_bar.change_page(1)
		KEY_F1, KEY_F2, KEY_F3, KEY_F4, KEY_F5, KEY_F6, KEY_F7, KEY_F8:
			if _hotkey_bar != null:
				_hotkey_bar.set_page(keycode - KEY_F1)






var _lb_click_time: = 0.0
var _lb_world_down: = false


var _object_target_id: = 0

var _mb_rotate_time: = -1.0


var _window_focused: = true
var _mouse_in_window: = true


var _edge_exit_hold: = false


const CLICK_MOVE_MIN_DISTANCE: = 1.5


const HOLD_MOVE_DELAY: = 0.1

const TERRAIN_PICK_DISTANCE: = 600.0




func _on_left_press(screen_position: Vector2, double_click: bool) -> void :
	_lb_world_down = true

	if not double_click:
		_target_before_left_press = target_id


	var box: = _pick_item_box_at(screen_position)
	if box >= 0:
		send_bundle_open(box)
		return

	var picked: = _pick_character_at(screen_position)


	if picked < 0:
		picked = _pick_merchant_stall_at(screen_position)
	_target_select(picked)

	var found_corpse: = false
	if picked < 0:


		_stop_auto_attack()
		var event: = _pick_object_event(screen_position)
		_object_target_id = int(event.get("id", 0))
		if _object_target_id <= 0:
			var corpse: = _pick_corpse_at(screen_position)
			if corpse >= 0:
				send_bundle_open(corpse)
				found_corpse = true



	if _region_state == REGION_AIMING:
		_fx.set_bundle_pos(_region_fx_id(), _region_fx_id(), _region_point)
		_region_state = REGION_FIRE

	var ctrl: = _key_held(KEY_CTRL)

	if not dead and _viewpoint == ViewPoint.THIRD_PERSON:
		_lb_click_time = _now()
		_stand_up()

		if picked >= 0:
			if ctrl:
				_attack_or_approach(picked)
			elif _target_or_pos_move and _move_target_id != picked:
				_command_move_stop()
		elif not found_corpse and not _genie_holds_place():







			var point: = _pick_terrain_at(screen_position)
			if point != Vector3.INF:
				_place_target_pointer(point)
				_rotate_toward(point)
				if (point - _position).length() > CLICK_MOVE_MIN_DISTANCE:
					_set_move_target_pos(point)
				elif _target_or_pos_move:
					_command_move_stop()
	elif not dead and picked >= 0 and ctrl:

		if _is_attackable(picked, false):
			if _target_or_pos_move:
				_command_move_stop()
			_start_auto_attack(picked)
		else:
			attacking = false
			_command_toggle_attack()

	if double_click:
		_on_left_double_click(screen_position)


	if _magic_id > 0 and not _in_spell_stance():
		_release_drawn_arrow("tik")








func _on_left_double_click(screen_position: Vector2) -> void :
	var seller: = _merchant_at_pointer(screen_position)
	if seller >= 0:
		if stall_gesture(MOUSE_BUTTON_LEFT, true, KoTouchControls.finger_pointer)\
		and KoStallViewRules.opens_stall(seller, _target_before_left_press):
			_merchant_request_item_list(seller)
		return

	if finger_uses_object(true, KoTouchControls.finger_pointer):
		var event: = _pick_object_event(screen_position)
		if not event.is_empty() and int(event["id"]) == _object_target_id:
			_request_shape_event(event)
			return

	if not double_click_starts_attack(_pick_character_at(screen_position)):
		return
	_try_start_attack()







static func double_click_starts_attack(picked: int) -> bool:
	return picked >= 0









static func finger_uses_object(double_click: bool, finger: bool) -> bool:
	return finger and double_click





static func stall_gesture(button: int, double_click: bool, finger: bool) -> bool:
	if button == MOUSE_BUTTON_RIGHT:
		return true
	return finger and button == MOUSE_BUTTON_LEFT and double_click



func _merchant_at_pointer(screen_position: Vector2) -> int:
	var id: = _pick_character_at(screen_position)
	if not users.has(id):
		id = _pick_merchant_stall_at(screen_position)
	return id if merchants.has(id) else -1




func _try_start_attack() -> bool:
	if target_id < 0 or not (npcs.has(target_id) or users.has(target_id))\
	or _is_manager(target_id):
		target_id = -1
		_update_target_bar()
		return false

	if _viewpoint == ViewPoint.THIRD_PERSON:
		_attack_or_approach(target_id, true)
	else:
		attacking = false
		_command_toggle_attack()

	return true





func _attack_or_approach(id: int, always_stop: = false) -> void :
	if _is_attackable(id, false):
		if always_stop or _target_or_pos_move:
			_command_move_stop()
		_start_auto_attack(id)
	else:
		_set_move_target_id(id)











func _on_right_press(screen_position: Vector2, double_click: bool) -> void :
	_note_right_press(screen_position, double_click)
	var seller: = -1
	if not _key_held(KEY_CTRL)\
	and stall_gesture(MOUSE_BUTTON_RIGHT, double_click, KoTouchControls.finger_pointer):
		seller = _merchant_at_pointer(screen_position)


	if _key_held(KEY_CTRL) or (double_click and seller < 0):
		if _hotkey_bar != null:
			_hotkey_bar.cast_armed()
		return


	var box: = _pick_item_box_at(screen_position)
	if box >= 0:
		send_bundle_open(box)
		return

	if seller >= 0:
		if KoStallViewRules.opens_stall(seller, target_id):
			_merchant_request_item_list(seller)
		return

	var npc_id: = _pick_npc_at(screen_position)
	if npc_id < 0:


		var corpse: = _pick_corpse_at(screen_position)
		if corpse >= 0:
			send_bundle_open(corpse)
			return

		var event: = _pick_object_event(screen_position)
		if not event.is_empty() and int(event["id"]) == _object_target_id:
			_request_shape_event(event)
		return

	if npc_id != target_id:
		return



	if _event_modules.claims_npc(npc_id):
		_interact_with_target()
		return




	var avatar: = _avatar_of(npc_id)
	if avatar != null and avatar.has_meta("shape_id"):
		_request_object_npc_event(npc_id)
	elif not _is_hostile_id(npc_id):

		_interact_with_target()



func _note_right_press(screen_position: Vector2, double_click: bool) -> void :
	_rb_press_player = _player_at_pointer(screen_position)
	_rb_second_press = double_click
	_rb_ctrl = _key_held(KEY_CTRL)
	_rb_turned = false


func _player_at_pointer(screen_position: Vector2) -> int:
	var id: = _pick_character_at(screen_position)
	return id if users.has(id) else KoPlayerMenuRules.NOBODY




func _on_right_release(screen_position: Vector2) -> void :
	var pressed: = _rb_press_player
	_rb_press_player = KoPlayerMenuRules.NOBODY
	if _player_menu == null:
		return
	var released: = _player_at_pointer(screen_position)
	if not KoPlayerMenuRules.opens_on_release(pressed, released, my_id, target_id, Session.zone_id, zone_ability_type, 
			zone_invaded, _merchant_at_pointer(screen_position) >= 0, _rb_turned, _rb_ctrl or _key_held(KEY_CTRL), 
			_rb_second_press, KoTouchControls.finger_pointer):
		return
	_write("Oyuncu menusu: %s (id %d)" % [str(users[released].get("name", "")), released])
	_player_menu.open_for(released, str(users[released].get("name", "")), _ui.to_layer(screen_position), 
		_ui.design_size())



func _on_player_menu_chosen(button: int, id: int, name_text: String) -> void :
	_write("Oyuncu menusu: %s -> %s (id %d)" % [KoPlayerMenuRules.LABELS[button], name_text, id])
	match button:
		KoPlayerMenuRules.Choice.PRIVATE_MESSAGE:
			send_chat_target(name_text)
		KoPlayerMenuRules.Choice.TRADE:
			_target_select(id)
			_request_trade_with_target()
		KoPlayerMenuRules.Choice.PARTY:
			_target_select(id)
			_invite_target_and_report()
		KoPlayerMenuRules.Choice.FRIEND:
			_send_friend_name(Op.FRIEND_ADD, name_text)
		KoPlayerMenuRules.Choice.VIEW_ITEMS:
			send_equip_view(id)


func send_equip_view(id: int) -> void :
	_equip_view_asked = id
	var writer: = PacketWriter.new(Op.WIZ_EQUIP_VIEW)
	writer.i16(id)
	Net.send(writer)


var _equip_view_asked: = KoPlayerMenuRules.NOBODY



func _recv_equip_view(reader: PacketReader) -> void :
	var id: = reader.i16()
	var shown: = reader.u8()
	if id != _equip_view_asked:
		return
	_equip_view_asked = KoPlayerMenuRules.NOBODY
	if shown != KoEquipViewRules.SHOWN:
		_system_message(KoEquipViewRules.NOT_SHOWN_NOTICE, NOTICE_COLOR)
		return
	var equipment: Array = []
	for slot in KoEquipViewRules.SLOTS:
		var item_id: = reader.u32()
		equipment.append({"id": item_id, "durability": reader.i16()})
	if _player_inspect != null and users.has(id):
		_player_inspect.show_equipment(id, str(users[id].get("name", "")), equipment)


func _close_player_windows_of_gone() -> void :
	for window: KoWindow in [_player_menu, _player_inspect]:
		if window != null and window.visible and not users.has(int(window.get("player_id"))):
			window.close()




func _request_shape_event(event: Dictionary) -> void :
	var event_id: = int(event["id"])
	var kind: = int(event["type"])

	if _shape_event_distance(event_id) > _shape_event_limit(event_id):
		_system_message(GameData.text(IDS_BIND_POINT_REQUEST_FAIL
			if kind == Op.OBJECT_TYPE_BINDPOINT
			else IDS_ERR_REQUEST_OBJECT_EVENT_SO_FAR), OBJECT_FAR_COLOR)
		return

	if kind == Op.OBJECT_TYPE_BINDPOINT:
		_ask("bindpoint", GameData.text(IDS_REQUEST_BINDPOINT), 
			KoMessageBox.MB_YESNO)
	elif kind == Op.OBJECT_TYPE_WARP_GATE:
		send_object_event(int(event["id"]))





func _request_object_npc_event(npc_id: int) -> void :
	var avatar: = _avatar_of(npc_id)
	if avatar == null:
		return
	var event: = _object_event_by_id(int(avatar.get_meta("shape_id", 0)))
	if event.is_empty() or int(event["type"]) == Op.OBJECT_TYPE_ARTIFACT:
		return

	var event_id: = int(event["id"])
	if _shape_event_distance(event_id) > _shape_event_limit(event_id):
		_system_message(GameData.text(IDS_ERR_REQUEST_OBJECT_EVENT_SO_FAR), 
			OBJECT_FAR_COLOR)
		return

	send_object_event(int(event["id"]), npc_id)


const OBJECT_FAR_COLOR: = Color(1.0, 0.5, 0.5)
const IDS_BIND_POINT_REQUEST_FAIL: = 1002
const IDS_REQUEST_BINDPOINT: = 3901




func _shape_event_distance(event_id: int) -> float:
	if _objects == null:
		return INF
	return (KoWorld.to_world(_objects.shape_origin(event_id))\
	- _position).length()

func _shape_event_limit(event_id: int) -> float:
	if _objects == null:
		return 0.0
	return (_avatar_radius(_player) + _objects.shape_radius(event_id)) * 2.0

func _object_event_by_id(event_id: int) -> Dictionary:
	if _objects == null or event_id <= 0:
		return {}
	for event in _objects.events:
		if int(event["id"]) == event_id:
			return event
	return {}






func _look_drag_allowed() -> bool:
	return in_world and not _zone_loading and not _world_input_locked()









func _apply_look_drag(relative: Vector2) -> void :
	if KoTouchControls.finger_pointer:



		var turn: = KoTouchControls.look_radians(relative, get_viewport().get_visible_rect().size.x)
		_look_turn(turn.x)
		if turn.y != 0.0:
			if _viewpoint == ViewPoint.THIRD_PERSON:
				_camera_zoom_by( - turn.y, 1.0)
			else:
				_add_camera_pitch(turn.y)
		return

	var delta: = get_process_delta_time()

	var look_scale: = Platform.look_drag_scale()
	var rot_y: float = PI * relative.x * 0.02 * look_scale
	var rot_x: float = PI * relative.y * 0.02




	if rot_y != 0.0 or rot_x != 0.0:
		Cursor.set_cursor(Cursor.Id.UNKNOWN)

		_rb_turned = true

	_look_turn(rot_y * delta)

	if rot_x != 0.0:
		if _viewpoint == ViewPoint.THIRD_PERSON:
			_camera_zoom_step( - rot_x)
		else:
			_add_camera_pitch(rot_x * look_scale * delta)



func _look_turn(radians: float) -> void :
	if radians == 0.0 or dead:
		return
	if _viewpoint == ViewPoint.THIRD_PERSON:
		_camera_yaw = wrapf(_camera_yaw + radians, - PI, PI)
	elif not _stunned:
		_yaw = wrapf(_yaw + radians, - PI, PI)
		_yaw_target = _yaw






func _camera_zoom_step(amount: float) -> void :
	_camera_zoom_by(amount, get_process_delta_time())


func _camera_zoom_by(amount: float, seconds: float) -> void :

	if _event_modules.zoom_camera(amount * seconds):
		return
	match _viewpoint:
		ViewPoint.BACKWARD, ViewPoint.FORWARD:
			_camera_zoom = clampf(_camera_zoom - amount * seconds, CAMERA_ZOOM_MIN, CAMERA_ZOOM_MAX)
		ViewPoint.THIRD_PERSON:
			_camera_distance = clampf(_camera_distance - 4.0 * amount * seconds, 
				CAMERA_DISTANCE_MIN, _camera_distance_max())



func _tick_mb_rotate(delta: float) -> void :
	if _mb_rotate_time < 0.0:
		return

	var radian: = delta * TAU
	_mb_rotate_time += radian
	if _mb_rotate_time > PI:
		radian -= _mb_rotate_time - PI
		_mb_rotate_time = -1.0

	if radian == 0.0 or dead:
		return

	if _viewpoint == ViewPoint.THIRD_PERSON:
		_camera_yaw = wrapf(_camera_yaw + radian, - PI, PI)
	elif not _stunned:

		_yaw = wrapf(_yaw + radian, - PI, PI)
		_yaw_target = _yaw

















func _tick_edge_rotate(delta: float) -> void :
	if _ui == null or KoTouchControls.finger_pointer or not in_world\
	or not _window_focused or _per_trading() or _merchant_locked()\
	or Input.is_mouse_button_pressed(MOUSE_BUTTON_RIGHT):
		_edge_exit_hold = false
		return







	var web: = Platform.is_web()
	var grid: = maxf(DisplayServer.screen_get_scale(), 1.0) if web else 1.0
	var band: = EDGE_BAND_WEB if web else EDGE_BAND_DESKTOP
	var side: = edge_side(Cursor.pointer_in_window, Vector2(get_window().size), grid, band)
	if not _mouse_in_window:
		_edge_exit_hold = _edge_exit_hold and Platform.web_page_has_focus()
		side = Vector2i(side.x, 0) if _edge_exit_hold else Vector2i.ZERO
	var rot_y: = EDGE_YAW_PER_SEC * side.x
	var rot_x: = EDGE_PITCH_PER_SEC * side.y

	if rot_y != 0.0:
		if _viewpoint == ViewPoint.THIRD_PERSON:
			_camera_yaw = wrapf(_camera_yaw + rot_y * delta, - PI, PI)
		else:
			_yaw = wrapf(_yaw + rot_y * delta, - PI, PI)
			_yaw_target = _yaw

	if rot_x != 0.0 and _viewpoint != ViewPoint.THIRD_PERSON:
		_add_camera_pitch(rot_x * delta)


const EDGE_YAW_PER_SEC: = 2.0
const EDGE_PITCH_PER_SEC: = 1.0






const EDGE_BAND_DESKTOP: = 1.0
const EDGE_BAND_WEB: = 2.0




const EDGE_SNAP: = 0.015









static func edge_side(pointer: Vector2, window: Vector2, grid: = 1.0, band: = EDGE_BAND_DESKTOP) -> Vector2i:
	return Vector2i(_edge_axis(pointer.x, window.x, grid, band), _edge_axis(pointer.y, window.y, grid, band))


static func _edge_axis(at: float, length: float, grid: float, band: float) -> int:
	var from_start: = _edge_snap(at / grid)
	if from_start < 0.0 or at >= length:
		return 0
	if from_start < band:
		return -1
	return 1 if _edge_snap((length - at) / grid) <= band else 0

static func _edge_snap(pixels: float) -> float:
	var line: = roundf(pixels)
	return line if absf(pixels - line) < EDGE_SNAP else pixels



func _command_camera_change() -> void :
	if _viewpoint == ViewPoint.THIRD_PERSON and _target_or_pos_move:
		_move_continuous = false
		_target_or_pos_move = false
		_toggle_move_continuous()
	cycle_viewpoint()








func _pick_character_at(screen_position: Vector2) -> int:
	return _nearest_on_screen(screen_position, func(id: int, entry: Dictionary) -> bool:
		return id != my_id and (users.has(id) or not _is_avatar_dead(id)), true)


func _pick_npc_at(screen_position: Vector2) -> int:
	return _nearest_on_screen(screen_position, func(id: int, entry: Dictionary) -> bool:
		return npcs.has(id) and not _is_avatar_dead(id))







func _pick_corpse_at(screen_position: Vector2) -> int:
	if _camera == null:
		return -1

	var ray: = _viewport_to_ray(screen_position)
	var origin: Vector3 = ray[0]
	var direction: Vector3 = ray[1]
	if direction.length_squared() <= 0.0:
		return -1

	var best_id: = -1
	var best_camera_distance: = INF
	var camera_origin: = _camera.global_position

	for id in _corpses:
		if int(_corpses[id]["record"].get("bundle", 0)) <= 0:
			continue

		var avatar: Node3D = _corpses[id]["avatar"]
		if avatar != null and _hidden_from_picking(avatar):
			continue
		var hit: = avatar != null and _ray_hits_body(origin, direction, avatar)
		if not hit:
			hit = _ray_hits_item_box(origin, direction, id)
		if not hit:
			continue

		var reference: Node3D = avatar
		if reference == null:
			reference = _item_boxes.get(id)
		if reference == null:
			continue

		var camera_distance: = camera_origin.distance_to(reference.global_position)
		if camera_distance < best_camera_distance:
			best_camera_distance = camera_distance
			best_id = id

	return best_id






func _pick_item_box_at(screen_position: Vector2) -> int:
	if _camera == null or _item_boxes.is_empty():
		return -1

	var ray: = _viewport_to_ray(screen_position)
	var direction: Vector3 = ray[1]
	if direction.length_squared() <= 0.0:
		return -1

	var best_id: = -1
	var best_distance: = INF
	var camera_origin: = _camera.global_position
	for id: int in _item_boxes:
		if int(_record_of(id).get("bundle", 0)) <= 0:
			continue
		if not _ray_hits_item_box(ray[0], direction, id):
			continue
		var distance: = camera_origin.distance_to((_item_boxes[id] as Node3D).global_position)
		if distance < best_distance:
			best_distance = distance
			best_id = id
	return best_id




func _ray_hits_item_box(origin: Vector3, direction: Vector3, id: int) -> bool:
	var box: Node3D = _item_boxes.get(id)
	return box != null and _ray_hits_shape(origin, direction, box)



func _is_merchant_stall_at(id: int, screen_position: Vector2) -> bool:
	var stall: Node3D = merchants.get(id, {}).get("stall")
	if stall == null or _camera == null:
		return false

	var ray: = _viewport_to_ray(screen_position)
	var direction: Vector3 = ray[1]
	return direction.length_squared() > 0.0\
	and _ray_hits_shape(ray[0], direction, stall)




func _pick_merchant_stall_at(screen_position: Vector2) -> int:
	var ids: = merchants.keys()
	ids.sort()
	for id: int in ids:
		if id != my_id and users.has(id) and not _unseen(id)\
		and _is_merchant_stall_at(id, screen_position):
			return id
	return -1




func _ray_hits_shape(origin: Vector3, direction: Vector3, shape: Node3D) -> bool:
	for child in shape.get_children():
		var mesh_node: = child as MeshInstance3D
		if mesh_node == null or mesh_node.mesh == null:
			continue

		var to_local: = mesh_node.global_transform.affine_inverse()
		var local_origin: = to_local * origin
		var local_direction: = to_local.basis * direction
		if local_direction.length_squared() <= 0.0:
			continue


		if mesh_node.get_aabb().intersects_ray(local_origin, 
				local_direction) == null:
			continue

		if _mesh_hit(mesh_node, local_origin, local_direction):
			return true

	return false




func _mesh_hit(mesh_node: MeshInstance3D, origin: Vector3, direction: Vector3) -> bool:
	if not mesh_node.has_meta("faces"):
		mesh_node.set_meta("faces", mesh_node.mesh.get_faces())
	var triangles: PackedVector3Array = mesh_node.get_meta("faces")

	var index: = 0
	while index + 2 < triangles.size():
		if Geometry3D.ray_intersects_triangle(origin, direction, 
				triangles[index], triangles[index + 1], 
				triangles[index + 2]) != null:
			return true
		index += 3

	return false










func _nearest_on_screen(screen_position: Vector2, accept: Callable, 
		precise: = false) -> int:
	if _camera == null:
		return -1

	var ray: = _viewport_to_ray(screen_position)
	var origin: Vector3 = ray[0]
	var direction: Vector3 = ray[1]
	if direction.length_squared() <= 0.0:
		return -1

	var camera_origin: = _camera.global_position
	var hits: Array = []
	for table in [npcs, users]:
		for id in table:
			if not accept.call(id, table[id]):
				continue

			var avatar: = _built_avatar_of(id) if id != my_id else null
			if avatar == null:
				continue
			if _hidden_from_picking(avatar):
				continue
			if not _ray_hits_body(origin, direction, avatar):
				continue

			hits.append([camera_origin.distance_to(avatar.global_position), id, avatar])

	if hits.is_empty():
		return -1
	hits.sort_custom( func(a: Array, b: Array) -> bool: return a[0] < b[0])
	if not precise or hits.size() == 1:
		return hits[0][1]

	for hit: Array in hits:
		var avatar: Node3D = hit[2]
		if avatar.has_meta("shape_id") or avatar is KoEventModules.Body:
			return hit[1]
		if avatar is KoCharacter\
		and (avatar as KoCharacter).check_collision_precisely(origin, direction):
			return hit[1]
	return -1




func _hidden_from_picking(avatar: Node3D) -> bool:
	return avatar is KoCharacter and ((avatar as KoCharacter).culled
		or (avatar as KoCharacter).is_unseen())









func _ray_hits_body(origin: Vector3, direction: Vector3, 
		avatar: Node3D) -> bool:
	for pair: Array in _body_boxes(avatar):
		var to_local: = (pair[0] as Transform3D).affine_inverse()

		var local_direction: = to_local.basis * direction
		if local_direction.length_squared() <= 0.0:
			continue
		if (pair[1] as AABB).intersects_ray(to_local * origin, local_direction) != null:
			return true
	return false







func _body_boxes(avatar: Node3D) -> Array:
	if avatar is KoEventModules.Body:
		return (avatar as KoEventModules.Body).pick_boxes()

	if avatar is KoCharacter:

		var box: = (avatar as KoCharacter).pick_box()
		return [] if box.size == Vector3.ZERO else [[avatar.global_transform, box]]

	var shape_id: = int(avatar.get_meta("shape_id", 0))
	if shape_id > 0 and _objects != null and _objects.has_shape(shape_id):
		return _objects.shape_boxes(shape_id)
	return []



func _pick_object_event(screen_position: Vector2) -> Dictionary:
	if _objects == null or _camera == null:
		return {}
	var ray: = _viewport_to_ray(screen_position)
	return _objects.pick_event(ray[0], ray[1])



func _pick_terrain_at(screen_position: Vector2) -> Vector3:
	if _terrain == null or _camera == null:
		return Vector3.INF
	var ray: = _viewport_to_ray(screen_position)
	return _terrain.pick(KoWorld.to_world(ray[0]), KoWorld.to_world(ray[1]), 
		TERRAIN_PICK_DISTANCE)


func _screen_distance(entry: Dictionary, screen_position: Vector2) -> float:
	if not entry.has("position"):
		return -1.0

	var world: Vector3 = entry["position"]
	world.y = _terrain.height_at(world.x, world.z) + 0.9

	var at: = _world_to_design(KoWorld.to_scene(world))
	if at.x < 0.0:
		return -1.0
	return at.distance_to(_ui.to_layer(screen_position))









func _target_select(id: int) -> void :
	var reading: = _magic_id > 0
	if reading and not _can_retarget_while_reading():
		return

	var previous: = target_id
	_object_target_id = 0

	if id < 0 or _is_manager(id) or _stealth_hidden(id):
		_clear_target(reading)
		return




	target_id = id
	if previous != id:
		_stop_auto_attack(reading)

		var entry: Dictionary = npcs.get(id, users.get(id, {}))
		target_name = entry.get("name", "")
		target_hp = 0
		target_max_hp = 0
		_update_target_bar()
		if not _is_avatar_dead(id):
			_request_target_hp(true)
			_target_hp_timer = 0.0
		_write("Hedef: %s (id %d)" % [target_name, target_id])
	_update_party_buttons()



func _can_retarget_while_reading() -> bool:
	return KoSkillRules.can_retarget_while_reading(_is_read_heal(_magic_id, GameData.skill(_magic_id)))



func _is_manager(id: int) -> bool:
	return users.has(id)\
	and int(users[id].get("authority", Op.AUTHORITY_USER)) == Op.AUTHORITY_MANAGER





func _target_nearest(accept: Callable, max_distance: float) -> void :
	var best_id: = -1
	var best_distance: = max_distance

	for table in [npcs, users]:
		for id in table:
			if id == my_id or not table[id].has("position")\
			or _is_avatar_dead(id) or _unseen(id)\
			or not accept.call(id):
				continue
			var distance: = (_chr_position(id) - _position).length()
			if distance < best_distance:
				best_distance = distance
				best_id = id

	if _debug_skill:
		_write("Z secilen=%d uzaklik=%.1f olmekte_olan=%d ceset=%d" % [best_id, 
			best_distance if best_id >= 0 else -1.0, _dying_npc_count(), _corpses.size()])
	_target_select(best_id)
	if best_id >= 0:
		_face_my_target()

func _is_party_member(id: int) -> bool:
	for member in party_members:
		if int(member.get("id", -1)) == id:
			return true
	return false


func _in_my_party(id: int) -> bool:
	if party_members.is_empty():
		return false
	if id == my_id:
		return true
	for member in party_members:
		if int(member.get("id", -1)) == id:
			return true
	return false


func _is_hostile_id(id: int) -> bool:
	return _is_hostile_between(my_id, id)


func _is_hostile_npc(id: int) -> bool:
	return npcs.has(id) and _is_hostile_id(id)




func _hostility_record(id: int) -> Dictionary:
	if id == my_id:
		return {"nation": Session.nation, "knights": knights_id, 
			"alliance": alliance_id, "authority": my_authority}
	var entry = npcs.get(id)
	if entry == null:
		entry = users.get(id)
	return {} if entry == null else entry


func _is_hostile_between(viewer_id: int, other_id: int) -> bool:
	return _is_hostile_from(_hostility_record(viewer_id), viewer_id, other_id)









func _is_hostile_from(viewer: Dictionary, viewer_id: int, other_id: int) -> bool:
	if viewer_id == other_id:
		return false



	match _event_modules.relation(viewer_id, other_id, my_id):
		KoEventModules.HOSTILE:
			return true
		KoEventModules.FRIENDLY, KoEventModules.ISOLATED:
			return false
	var other: = _hostility_record(other_id)
	if viewer.is_empty() or other.is_empty():
		return false

	if int(viewer.get("authority", Op.AUTHORITY_USER)) == Op.AUTHORITY_LIMITED_MANAGER:
		return false

	var viewer_npc: bool = viewer_id != my_id and npcs.has(viewer_id)
	var other_npc: bool = other_id != my_id and npcs.has(other_id)
	var viewer_nation: = int(viewer.get("nation", 0))
	var other_nation: = int(other.get("nation", 0))
	var viewer_knights: = int(viewer.get("knights", 0))
	var other_knights: = int(other.get("knights", 0))

	match zone_ability_type:



		Op.ZONE_ABILITY_SPECTATOR, Op.ZONE_ABILITY_CAITHAROS_ARENA:
			return not (other_npc and other_nation != Op.NATION_NONE)
		Op.ZONE_ABILITY_NEUTRAL:



			if not viewer_npc and not other_npc:
				return false
			return other_nation == Op.NATION_NONE
		Op.ZONE_ABILITY_PVP:
			return viewer_nation != other_nation
		Op.ZONE_ABILITY_PVP_NEUTRAL_NPCS:
			if viewer_nation == other_nation:
				return false
			if viewer_npc or other_npc:
				if viewer_nation != Op.NATION_NONE:
					return other_nation == Op.NATION_NONE
				return other_nation != Op.NATION_NONE
			return true
		Op.ZONE_ABILITY_SIEGE_TYPE_1:
			if other_knights <= 0 and other_npc and other_nation != Op.NATION_NONE:
				return false
			return not (viewer_knights > 0 and viewer_knights == other_knights)
		Op.ZONE_ABILITY_SIEGE_TYPE_2:
			if other_knights <= 0 and other_npc and other_nation != Op.NATION_NONE:
				return false
			if int(viewer.get("alliance", 0)) > 0:
				return int(viewer.get("alliance", 0)) != int(other.get("alliance", 0))
			return not (viewer_knights > 0 and viewer_knights == other_knights)
		Op.ZONE_ABILITY_SIEGE_TYPE_3:
			return true
		Op.ZONE_ABILITY_SIEGE_DISABLED:
			if other_npc and other_nation != Op.NATION_NONE:
				return false
			return not (viewer_knights > 0 and other_knights == viewer_knights)
	return true




func _radius_limit(target: int) -> float:
	return (_avatar_radius(_player) + _avatar_radius(_avatar_of(target))) / 2.0



func _attackable_distance(target: int) -> float:
	return _radius_limit(target) + _attack_range()












func _my_blink() -> int:
	return _blink_of_body(_player)


func _blink_of_body(body: Node3D) -> int:
	var blinking: = body is KoCharacter\
	and not is_equal_approx((body as KoCharacter).flicker_factor(), 1.0)
	return KoBlinkRules.blink_of(blinking, Session.zone_id)

func _is_attackable(id: int, measure_angle: bool = true) -> bool:



	if not KoBlinkRules.can_melee(_my_blink()):
		return false

	var entry: Dictionary = npcs.get(id, users.get(id, {}))



	if _is_avatar_dead(id):
		return false
	if entry.is_empty() or not _is_hostile_id(id) or not entry.has("position"):
		return false



	if not KoBlinkRules.can_be_meleed(_blink_of_body(_avatar_of(id))):
		return false

	var target_position: = _chr_position(id)
	var gap: Vector3 = target_position - _position
	var avatar: = _avatar_of(id)
	if avatar != null and avatar.has_meta("shape_id"):
		gap.y = 0.0
	if gap.length() > _attackable_distance(id):
		return false
	if not measure_angle:
		return true

	var facing: = KoWorld.direction_from_yaw(_yaw)
	var toward: = target_position - _position
	toward.y = 0.0
	return facing.dot(toward.normalized()) > 0.7




const IDS_MSG_ATTACK_DISABLE: = 3001
const IDS_MSG_ATTACK_START: = 3002
const IDS_MSG_ATTACK_STOP: = 3003
const ATTACK_MESSAGE_COLOR: = Color(0.0, 1.0, 1.0)



func _command_toggle_attack() -> void :
	var valid: = target_id >= 0 and (npcs.has(target_id) or users.has(target_id))
	if attacking or not valid:
		_stop_auto_attack()
	else:
		_start_auto_attack(target_id)




func _start_auto_attack(id: int) -> void :
	if attacking:
		return


	if _stunned:
		return

	if _ui != null and not _genie_acting:
		_ui.user_move_hide()

	_face_selected(id)
	if not _is_hostile_id(id):
		return


	if not _is_attackable(id) and not genie_running:
		_system_message(GameData.text(IDS_MSG_ATTACK_DISABLE), NOTICE_COLOR)

	attacking = true

	Cursor.set_cursor(Cursor.Id.ATTACK)
	var entry: Dictionary = npcs.get(id, users.get(id, {}))
	if not genie_running:
		_system_message(GameData.text(IDS_MSG_ATTACK_START)
			%str(entry.get("name", "")), ATTACK_MESSAGE_COLOR)


	if _play_battle_music() and _debug_skill:
		_write("MUZIK savas baslatildi (3 sn gecikme)")

	if _player is KoCharacter:
		(_player as KoCharacter).play_basic()
	_update_command_bar()
	if _command_bar != null:
		_command_bar.set_down(["btn_attack"], true)





func _stop_auto_attack(keep_stance: = false) -> void :
	if not attacking:
		return

	attacking = false

	Cursor.set_cursor(Cursor.normal_for_nation())
	if not genie_running:
		_system_message(GameData.text(IDS_MSG_ATTACK_STOP), ATTACK_MESSAGE_COLOR)

	if _player is KoCharacter and not keep_stance:
		(_player as KoCharacter).play_basic()
	_update_command_bar()
	if _command_bar != null:
		_command_bar.set_down(["btn_attack"], false)




func _attack_target_valid() -> bool:
	return _has_record(target_id) and not _is_avatar_dead(target_id)\
	and _is_hostile_id(target_id)




func _attack_after_move_command() -> void :
	if dead or not attacking or not (_player is KoCharacter):
		return
	if _is_attackable(target_id):
		(_player as KoCharacter).play_attack()




var _target_or_pos_move: = false
var _move_target_pos: = Vector3.ZERO
var _move_target_id: = -1

var _move_continuous: = false


var _move_keys_held: = 0


var _typing_forward: = 0.0
var _was_typing: = false


var _move_start_check: = false







func _command_move_forward_start() -> bool:
	if dead:
		return false


	if _genie_holds_place():
		_write("LOOT_MOVE_BLOCKED reason=genie_holds_place genie=%s movement=%d" % [str(genie_running), int(genie_settings.get("movement", -1))])
		return false

	if _ui != null and not _genie_acting:
		_ui.user_move_hide()
	_command_sit_down(false, false, true)
	if _move_held():
		_write("LOOT_MOVE_BLOCKED reason=move_held stunned=%s event_hold=%s" % [str(_stunned), str(_event_modules.holds_in_place())])
		return false
	_move_start_check = true
	_write("LOOT_MOVE_START_ACCEPTED")
	return true







func _set_move_target_pos(point: Vector3) -> void :
	if not _target_or_pos_move and not _command_move_forward_start():
		return
	_move_target_pos = point
	_move_target_id = -1
	_target_or_pos_move = true






func _set_move_target_id(id: int) -> void :
	if not _command_move_forward_start():
		return
	_move_target_id = id
	_target_or_pos_move = true








func _place_target_pointer(point: Vector3) -> void :
	if _fx == null:
		return
	_clear_target_pointer()
	_fx.trigger_at(my_id, 0, KoFx.FXID_TARGET_POINTER, point, KoFx.FXID_TARGET_POINTER)





func _clear_target_pointer() -> void :
	if _fx != null:
		_fx.stop(my_id, KoFx.FXID_TARGET_POINTER, KoFx.FXID_TARGET_POINTER, true)







func _command_move_stop() -> void :
	if dead:
		return
	_move_continuous = false


	_moving = false
	_backing = false
	if _player is KoCharacter:
		(_player as KoCharacter).apply_movement_state(false)
	_set_move_buttons_down(false)
	if in_world:
		_send_move(false, false)
		_move_timer = 0.0

	_attack_after_move_command()


func _toggle_move_continuous() -> void :
	if dead:
		return

	_move_continuous = not _move_continuous
	if _move_continuous:


		_command_sit_down(false, false, true)
		_move_start_check = true
		_set_move_buttons_down(true)
	else:
		_command_move_stop()



func _on_move_key_pressed() -> void :

	_genie_manual_until = _now() + KoGenieRules.MANUAL_PAUSE_SECONDS


	_move_start_check = _viewpoint != ViewPoint.THIRD_PERSON or not _target_or_pos_move
	if _viewpoint != ViewPoint.THIRD_PERSON:
		return
	_target_or_pos_move = false
	_move_target_id = -1
	_clear_target_pointer()
	if attacking:
		_command_toggle_attack()



func _held_move_keys(stick: Vector2) -> int:
	var held: = 0
	for index in MOVE_KEYS.size():
		if _key_held(MOVE_KEYS[index]):
			held |= 1 << index
	if stick != Vector2.ZERO:
		held |= MOVE_KEY_STICK_BIT
	return held

const MOVE_KEYS: Array[Key] = [KEY_W, KEY_UP, KEY_S, KEY_DOWN]


const MOVE_KEY_FORWARD_BITS: = 3
const MOVE_KEY_BACK_BITS: = 12
const MOVE_KEY_BITS: = MOVE_KEY_FORWARD_BITS | MOVE_KEY_BACK_BITS
const MOVE_KEY_STICK_BIT: = 16


var _move_tap_since: = -1.0


func _move_tap_pending() -> bool:
	return _move_tap_since >= 0.0 and KoSkillRules.move_tap_held_back(_now() - _move_tap_since)







func _move_key_pressed() -> void :
	if _move_tap_pending():
		return
	if (_move_keys_held & MOVE_KEY_BITS) == 0 and KoSkillRules.casting_holds_move_tap(_move_tap_window, _magic_id > 0, 
			_reading_arrow(), _reading_warp(), KoSkillRules.move_tap_free_class(GameData.represent_class(my_class)), 
			genie_running):
		_move_tap_since = _now()
		if _debug_skill:
			_write("BUYU hareket dokunusu bekletiliyor (okunan=%d)" % _magic_id)
		return
	_on_move_key_pressed()




func _move_tap_filter(held: int) -> int:
	if _move_tap_since < 0.0:
		return held
	var seconds: = _now() - _move_tap_since
	if (held & MOVE_KEY_BITS) == 0:
		if _debug_skill:
			_write("BUYU hareket dokunusu yok sayildi (%.3f sn)" % seconds)
		_move_tap_since = -1.0
		return held
	if KoSkillRules.move_tap_held_back(seconds):
		return held & ~ MOVE_KEY_BITS
	if _debug_skill:
		_write("BUYU hareket dokunusu hareket oldu (%.3f sn)" % seconds)
	_move_tap_since = -1.0
	_on_move_key_pressed()
	return held


func _move_keys_down() -> bool:
	if _key_held(KEY_W) or _key_held(KEY_UP)\
	or _key_held(KEY_S) or _key_held(KEY_DOWN):
		return true
	return _stick_movement() != Vector2.ZERO





func _target_or_pos_move_direction() -> Vector3:
	var goal: = _move_target_pos
	if _move_target_id >= 0:
		var entry: Dictionary = npcs.get(_move_target_id, users.get(_move_target_id, {}))
		if not entry.has("position"):
			_command_move_stop()
			return Vector3.ZERO


		goal = _chr_position(_move_target_id)

	var to_goal: = goal - _position
	to_goal.y = 0.0
	if to_goal.length_squared() > 0.0001:
		_yaw = KoWorld.yaw_from_direction(to_goal)
		_yaw_target = _yaw

	if _move_target_id >= 0:
		if (goal - _position).length() < _attackable_distance(_move_target_id):
			var id: = _move_target_id
			_command_move_stop()
			_start_auto_attack(id)
			return Vector3.ZERO
	elif to_goal.length() < 0.5:
		_command_move_stop()
		return Vector3.ZERO

	return to_goal.normalized()







static func typing_stops_held_walk(typing: bool, finger: bool) -> bool:
	return typing and finger













func _tick_hold_move() -> void :
	if _lb_world_down and not _mouse_held(MOUSE_BUTTON_LEFT):
		_lb_world_down = false
	if not _lb_world_down or dead or _viewpoint != ViewPoint.THIRD_PERSON\
	or _per_trading() or _merchant_locked()\
	or _key_held(KEY_W) or _genie_holds_place()\
	or typing_stops_held_walk(_is_typing(), KoTouchControls.finger_pointer)\
	or KoSkillRules.held_walk_waits_for_read(_magic_id > 0, genie_running)\
	or _now() - _lb_click_time <= HOLD_MOVE_DELAY:
		return

	var point: = _pick_terrain_at(get_viewport().get_mouse_position())
	if point == Vector3.INF:
		return

	if attacking:
		_command_toggle_attack()
	_stand_up()
	_rotate_toward(point)

	if _target_or_pos_move or (point - _position).length() > CLICK_MOVE_MIN_DISTANCE:
		_set_move_target_pos(point)



func _stand_up() -> void :
	_command_sit_down(false, false)


func _rotate_toward(point: Vector3) -> void :
	var heading: = point - _position
	heading.y = 0.0
	if heading.length_squared() > 0.0001:
		_yaw = KoWorld.yaw_from_direction(heading)
		_yaw_target = _yaw

func _now() -> float:
	return Time.get_ticks_msec() / 1000.0



func _select_nearest_npc() -> void :
	var best_id: = -1
	var best_distance: = INF




	for id in npcs:
		var entry: Dictionary = npcs[id]
		if not entry.has("position") or entry.get("npc_type", -1) not in [0, 3]:
			continue

		var position: Vector3 = entry["position"]
		var distance: = Vector2(position.x - _position.x, 
			position.z - _position.z).length()
		if distance < best_distance:
			best_distance = distance
			best_id = id

	if best_id < 0:
		return

	target_id = best_id
	target_name = npcs[best_id].get("name", "")
	attacking = true
	_face_my_target()
	_attack_time_recent = 0.0
	_update_target_bar()
	_play_battle_music()
	_write("Otomatik hedef: %s (%.1f m) - hedefe yuruluyor" % [target_name, best_distance])

func _clear_target(keep_stance: = false) -> void :
	if target_id >= 0:
		_write("Hedef birakildi.")
	target_id = -1
	target_name = ""
	target_hp = 0
	target_max_hp = 0
	_update_target_bar()
	_stop_auto_attack(keep_stance)
	_update_party_buttons()


func _face_my_target() -> void :
	_face_selected(target_id)




func _face_selected(id: int) -> void :
	if not _has_record(id):
		return




	var heading: Vector3 = _chr_position(id) - _position
	heading.y = 0.0
	if heading.length_squared() > 0.0001:
		_yaw_target = KoWorld.yaw_from_direction(heading)
	if _debug_skill:
		var body: = _chr_position(id)
		var record: Vector3 = _record_of(id).get("position", body)
		_write("YON hedef=%d govde=(%.1f, %.1f) kayit=(%.1f, %.1f) fark=%.1f m yaw=%.2f" % [id, body.x, body.z, 
			record.x, record.z, Vector2(body.x - record.x, body.z - record.z).length(), _yaw_target])


const BATTLE_MUSIC_RANGE: = 12.0


static func in_battle_music_range(mine: Vector3, other: Vector3) -> bool:
	return mine.distance_to(other) < BATTLE_MUSIC_RANGE




func _enemy_in_battle_music_range() -> bool:
	for table in [npcs, users]:
		for id: int in table:
			if not _is_hostile_id(id) or _unseen(id):
				continue
			var entry: Dictionary = table[id]
			if entry.has("position") and in_battle_music_range(_position, entry["position"]):
				return true
	return false








func _play_battle_music() -> bool:
	if not _enemy_in_battle_music_range():
		return false
	return SoundMgr.play_battle_music()





func _update_bgm() -> void :
	if not SoundMgr.is_battle_started():
		if attacking and _play_battle_music() and _debug_skill:
			_write("MUZIK savas baslatildi (dusman menzile girdi)")
		return

	if _enemy_in_battle_music_range():
		return

	if SoundMgr.play_town_music() and _debug_skill:
		_write("MUZIK kasabaya donus (12 m icinde dusman yok)")






func _recv_dead(reader: PacketReader) -> void :
	var id: = reader.i16()
	if id == my_id:
		_merchant_finalize()
		_siege_finalize()
		_my_death()
	_character_dying(id)
func _my_death() -> void :
	if KoTransformRules.ends_on_death(transform_kind):
		_transform_clear(my_id)
	_regene_sent = false


	_end_own_revival(false)


	if _event_modules.owns_revival():
		return
	_ask_regene()





func _ask_regene() -> void :
	var scroll: = _own_revival_scroll_skill()
	var style: = KoMessageBox.MB_YESNO if scroll > 0 else KoMessageBox.MB_OK
	_ask("regene", GameData.text(IDS_REGENERATION), style, "", KoWindow.UISTYLE_KEY_UNABLE)
	var box: KoMessageBox = null if _messages == null or scroll <= 0\
	else _messages.boxes.get(GameData.text(IDS_REGENERATION))
	if box != null:
		box.set_button_caption("btn_no", GameData.item_trade_name(int(GameData.skill(scroll).get("exhaust_item", 0))))



func _own_revival_scroll_skill() -> int:
	if _event_modules.owns_revival():
		return 0
	for slot in inventory:
		var basic = GameData.item(int(slot.get("id", 0)))
		if basic == null:
			continue
		var skill_id: = int(basic.get("effect1", 0))
		var entry: = GameData.skill(skill_id)
		if _revives_own_dead(skill_id, entry) and _inventory_count(int(entry.get("exhaust_item", 0))) > 0:
			return skill_id
	return 0


func _revives_own_dead(skill_id: int, entry: Dictionary) -> bool:
	return not entry.is_empty() and KoSkillRules.revives_own_dead(skill_id, int(entry.get("type1", 0)), 
		int(entry.get("target", 0)), int(entry.get("exhaust_item", 0)))



func _use_own_revival_scroll() -> void :
	var skill_id: = _own_revival_scroll_skill()
	if skill_id > 0 and _msg_send_magic_process(my_id, skill_id):
		return
	if dead:
		_ask_regene()





func _begin_own_revival(skill_id: int, entry: Dictionary) -> void :
	_own_revival_skill = skill_id
	_own_revival_read_left = _read_seconds(entry, _attack_delta)
	_own_revival_answer_left = 0.0
	if _messages != null:
		_messages.close_behaviours(["regene"])
	send_magic(Op.MAGIC_CASTING, skill_id, my_id)



func _tick_own_revival(delta: float) -> void :
	if _own_revival_skill <= 0:
		return
	if not dead:
		_end_own_revival(false)
		return
	if _own_revival_read_left > 0.0:
		_own_revival_read_left -= delta
		if _own_revival_read_left > 0.0:
			return
		send_magic(Op.MAGIC_EFFECTING, _own_revival_skill, my_id)
		_set_skill_cooldown(_own_revival_skill, GameData.skill(_own_revival_skill))
		_own_revival_answer_left = KoSkillRules.SENT_CAST_ANSWER_SECONDS
		return
	_own_revival_answer_left -= delta
	if _own_revival_answer_left <= 0.0:
		_end_own_revival(true)


func _end_own_revival(ask_again: bool) -> void :
	if _own_revival_skill <= 0:
		return
	_own_revival_skill = 0
	_own_revival_read_left = 0.0
	_own_revival_answer_left = 0.0
	if ask_again and dead:
		_ask_regene()



func _own_revival_refused(reason: int, skill_id: int, entry: Dictionary, detail: int) -> void :
	if reason == Op.SKILLMAGIC_FAIL_UNUSED:
		_clear_skill_cooldown(skill_id)
	_own_fail_message(reason, skill_id, entry, detail)
	_end_own_revival(true)





func _character_dying(id: int) -> void :


	if id != my_id:
		_on_cast_target_lost(id, KoSkillRules.TARGET_LOSS_DIED)

	var avatar: Node3D = _player if id == my_id else _avatar_of(id)
	if avatar == null:
		return


	_end_sleep(id)

	if avatar.has_meta("shape_id") and npcs.has(id):
		var shape_id: = int(avatar.get_meta("shape_id"))
		if _objects != null and _objects.collision.event_type(shape_id) == Op.OBJECT_TYPE_ARTIFACT:
			_objects.set_shape_visible(shape_id, false)
		npcs.erase(id)
		_drop_orphan_avatar(id)
	elif avatar is KoCharacter:
		var body: = avatar as KoCharacter
		body.time_after_death = 0.1
		body.play_dying(KoCharacter.DyingState.KEEP_POSITION, 
			KoWorld.to_scene(Vector3(0.0, 0.0, 1.0)))


	if id == target_id:
		_update_target_bar()
	if id == my_id:
		dead = true
		_drop_skills_on_death()



		_clear_type4(true)




func _drop_skills_on_death() -> void :
	if _magic_id > 0:
		var entry: = GameData.skill(_magic_id)
		if not entry.is_empty():
			_stop_cast_fx(entry, my_id)
		_magic_id = -1
		_casting_time = 0.0

	_non_action_casting = false
	_non_action_cast_time = 0.0
	_non_action_magic_id = 0
	_non_action_magic_target = -1

	_clear_skill_queue("olum")
	_sent_casts.clear()
	_cancel_region_aim()
	_flying_skills.clear()
	_stop_auto_attack()




func _ask(action: String, message: String, style: int, title: String = "", ui_style: int = 0) -> void :
	if _messages == null:
		return

	var box: = _messages.post(message, title, style, action, false, false, ui_style)
	if box != null and not box.confirmed.is_connected(_on_message_box_confirmed):
		box.confirmed.connect(_on_message_box_confirmed)
		box.cancelled.connect(_on_message_box_cancelled)

func _on_message_box_confirmed(action: String) -> void :
	match action:


		"exit":
			_quit_game()
		PARTY_INVITE_BOX:
			send_party_permit(true)

		"party_promote":
			send_party_promote()

		"party_disband":
			send_party_remove()


		"bindpoint":
			if _object_target_id > 0:
				send_object_event(_object_target_id)

		"trade_permit":
			_per_trade_proceed(true)
		"trade_decide":
			_per_trade_my_decision()
		"regene":
			send_regene()

		"merchant_close":
			send_merchant_close()
		"clan":
			send_knights_join_reply(true)
		"clan_create":
			send_knights_create(_pending_clan_name)
			_pending_clan_name = ""
		"cape_buy":
			send_cape_buy(_pending_cape_id)

		"transform":
			send_magic(Op.MAGIC_EFFECTING, _pending_transform_skill, my_id)
		"clan_symbol_register":
			_clan_symbol_register_confirmed()
		"siege_challenge_cancel":
			send_siege(Op.SIEGE_CANCEL)
		"siege_tax_change":
			send_siege_tax_set()
		"siege_tax_collect":
			send_siege(Op.SIEGE_TAX_COLLECT)
		"knights_ally_permit":
			send_ally_answer(true)


		"party_bbs_register":
			send_party_bbs_register(true)
		"party_bbs_delete":
			send_party_bbs_register(false)

		"market_bbs_register":


			if _bbs_edit_window != null and _market_bbs_window != null:
				_market_bbs_window.show_child(_bbs_edit_window, 
					_centered(_ui.design_size(), _bbs_edit_window))
				_bbs_edit_window.set_ui_visible(true)
		"market_bbs_trade":
			send_market_bbs_trade()


		"option_exit":
			_quit_game()

		GENDER_CHANGE_LEAVE_BOX:
			_return_to_character_select()

		CLAN_HANDOVER_BOX:
			_clan_handover_confirmed()

		MAGIC_BAG_ACTIVATE_BOX:
			_magic_bag_activate_confirmed()

		PREMIUM_COUPON_BOX:
			_premium_coupon_confirmed()

		PREMIUM_CHAR_BOX:
			_premium_char_confirmed()

func _on_message_box_cancelled(action: String) -> void :
	match action:

		"regene":
			_use_own_revival_scroll()
		MAGIC_BAG_ACTIVATE_BOX:
			_magic_bag_confirm_open = false
		PREMIUM_COUPON_BOX:
			_premium_coupon_confirm_item = 0
		PREMIUM_CHAR_BOX:
			_premium_char_confirm_open = false
		CLAN_HANDOVER_BOX:
			_clan_handover_choice = ""
		PARTY_INVITE_BOX:
			send_party_permit(false)

		"trade_permit":
			_per_trade_leave(PerTradeResult.MY_DISAGREE)
		"trade_wait":
			_per_trade_leave(PerTradeResult.MY_CANCEL)

		"trade_decide":
			pass
		"clan":
			send_knights_join_reply(false)
		"knights_ally_permit":
			send_ally_answer(false)




func send_regene() -> void :
	if _regene_sent:
		return

	_regene_sent = true
	var writer: = PacketWriter.new(Op.WIZ_REGENE)
	writer.u8(1)
	Net.send(writer)





func _recv_regene(reader: PacketReader) -> void :
	var x: = reader.coord()
	var z: = reader.coord()
	var y: = reader.coord_y()

	dead = false
	if _player is KoCharacter:
		(_player as KoCharacter).revive()
	_init_player_position(Vector3(x, y, z))
	_regenerate_player_collision()

	_regene_sent = false
	_clear_type4(true)
	_play_regen_fx()

	_write("Dirildi: (%.1f, %.1f)" % [x, z])




	_event_modules.on_revived()
	if _messages != null:
		_messages.close_behaviours(["regene"])
	if _target_bar != null:
		_target_bar.clear_target()





func _avatar_of(id: int) -> Node3D:
	if _pending_bodies.has(id):
		_build_pending(id)
	return _built_avatar_of(id)



func _built_avatar_of(id: int) -> Node3D:
	if _user_avatars.has(id):
		return _user_avatars[id]
	if _npc_avatars.has(id):
		return _npc_avatars[id]
	if _corpses.has(id):
		return _corpses[id]["avatar"]
	return null


func _record_of(id: int) -> Dictionary:
	if npcs.has(id):
		return npcs[id]
	if users.has(id):
		return users[id]
	if _corpses.has(id):
		return _corpses[id]["record"]
	return {}

func _update_combat(delta: float) -> void :
	if not in_world or dead:
		return


	if _pending_npc_type >= 0:
		_approach_npc(delta)
		return

	if _pending_warp >= 0:
		_approach_warp_gate()
		return

	if _auto_attack_test and target_id < 0 and not npcs.is_empty():
		_select_nearest_npc()

	if target_id < 0:
		return

	var entry: Dictionary = npcs.get(target_id, users.get(target_id, {}))
	if entry.is_empty():
		_clear_target()
		return



	if not attacking or _stand_still:
		return





	if _bow_auto_attack_skill() != 0:
		_tick_bow_auto_attack()
		return




	if _auto_attack_held():
		return



	var now: = float(Time.get_ticks_msec()) / 1000.0
	if now <= _attack_time_recent + _attack_interval() / _attack_delta:
		return




	if not _is_attackable(target_id):
		var tracker_holds_position: bool = _tracker_auto_enabled \
			and _tracker_stay_in_place and target_id == _tracker_auto_target_id
		if _viewpoint == ViewPoint.THIRD_PERSON and not tracker_holds_position:
			_face_my_target()
			var goal: Vector3 = _chr_position(target_id)
			if (goal - _position).length() > _attackable_distance(target_id)\
			and not (_target_or_pos_move and _moving):
				_set_move_target_id(target_id)


		if _player is KoCharacter:
			var body: = _player as KoCharacter
			if body.action_state != KoCharacter.ActionState.SPELLMAGIC\
			and not body.is_sitting():
				body.play_basic()
		return




	var target_position: = _chr_position(target_id)
	var distance: = (target_position - _position).length()\
	- _radius_limit(target_id)



	if _in_spell_stance():
		(_player as KoCharacter).force_basic()
	_attack_time_recent = now
	_send_attack(distance)
	_stand_up()


func _equipped_id(slot: int) -> int:
	if slot < 0 or slot >= equipped.size():
		return 0
	return equipped[slot].get("id", 0)




const ARCHERY_SKILL: = 102003
const ARCHERY_INTERVAL_MARGIN: = 0.15


const ARCHERY_RETRY: = 0.1










func _bow_auto_attack_skill() -> int:
	var left: = GameData.item_class(_equipped_id(ITEM_SLOT_HAND_LEFT))
	var right: = GameData.item_class(_equipped_id(ITEM_SLOT_HAND_RIGHT))
	if left == GameData.ITEM_CLASS_BOW or left == GameData.ITEM_CLASS_BOW_LONG\
	or right == GameData.ITEM_CLASS_BOW_CROSS:
		return _archery_skill()

	return 0




func _archery_skill() -> int:
	return KoSkillRules.fitted_skill(ARCHERY_SKILL, my_class, _genie_need_skill_of)


func _archery_interval() -> float:
	var cast_time: = float(int(GameData.skill(_archery_skill()).get("cast_time", 0)))
	var interval: = cast_time / 10.0 + ARCHERY_INTERVAL_MARGIN
	if _attack_delta > 0.0:
		interval /= _attack_delta
	return interval


func _tick_bow_auto_attack() -> void :
	if _is_avatar_dead(target_id):
		return

	var interval: = _archery_interval()
	var now: = _now()
	if now <= _attack_time_recent + interval:
		return







	if _is_skill_locked() or _queued_skill_id > 0:
		return





	_auto_shot_press = true
	var sent: = _msg_send_magic_process(target_id, _archery_skill())
	_auto_shot_press = false
	if not sent:
		_attack_time_recent = now - interval + ARCHERY_RETRY
		return
	_attack_time_recent = now


	_stand_up()


func _weapon_id() -> int:
	return _equipped_id(ITEM_SLOT_HAND_RIGHT)



func _attack_interval() -> float:
	return GameData.attack_interval(_weapon_id(), ATTACK_INTERVAL_NAKED)




func _attack_range() -> float:
	var right = GameData.item(_weapon_id())
	if right != null:
		return float(int(right.get("range", 0))) / 10.0

	var left = GameData.item(_equipped_id(ITEM_SLOT_HAND_LEFT))
	if left != null and int(left.get("attach", -1)) == ATTACH_TWOHAND_LEFT:
		return float(int(left.get("range", 0))) / 10.0

	return 0.0




func _send_attack(distance: float) -> void :
	if _debug_skill:
		var record: Dictionary = npcs.get(target_id, users.get(target_id, {}))
		_write("VURUS gonder hedef=%d (%s) mesafe=%.2f sinir=%.2f "
			%[target_id, str(record.get("name", "")), distance, 
				_attackable_distance(target_id)]
			+ "yaricap ben=%.2f hedef=%.2f silah=%.2f yuruyor=%s"
			%[_avatar_radius(_player), _avatar_radius(_avatar_of(target_id)), 
				_attack_range(), str(_moving)])


	if _player is KoCharacter:
		(_player as KoCharacter).target_id = target_id

	var writer: = PacketWriter.new(Op.WIZ_ATTACK)
	writer.u8(1)
	writer.u8(1)
	writer.i16(target_id)
	writer.i16(int((_attack_interval() + 0.1) * 100.0))
	writer.i16(int(distance * 10.0))
	_write("ATTACK_PACKET_SEND opcode=%d target=%d distance=%.2f" % [int(Op.WIZ_ATTACK), target_id, distance])
	Net.send(writer)


	_face_selected(target_id)




	if _player is KoCharacter:
		var character: = _player as KoCharacter
		if character.action_state == KoCharacter.ActionState.BASIC\
		and KoBlinkRules.can_melee(_my_blink()):
			character.play_attack(true)


const IDS_MSG_FMT_TARGET_ATTACK_FAILED: = 3015






func _recv_attack(reader: PacketReader) -> void :
	var type: = reader.u8()
	var result: = reader.u8()
	var attacker: = reader.i16()
	var victim: = reader.i16()

	if attacker == my_id:
		_write("ATTACK_PACKET_RESULT tip=%d sonuc=%d saldiran=%d kurban=%d"
			%[type, result, attacker, victim])
	elif _debug_skill and victim == my_id:
		_write("VURUS al tip=%d sonuc=%d saldiran=%d kurban=%d"
			%[type, result, attacker, victim])


	if attacker == victim:
		return





	var attacker_avatar: = _avatar_of(attacker)
	if attacker != my_id and (attacker_avatar == null
			or (attacker_avatar is KoCharacter
				and (attacker_avatar as KoCharacter).is_dead())):
		if attacker > Op.NPC_BAND:
			_request_entity_info(Op.WIZ_REQ_NPCIN, [attacker])
		elif attacker < ATTACK_REQUEST_USER_ID_LIMIT:
			_request_entity_info(Op.WIZ_REQ_USERIN, [attacker])





		if not (victim == my_id and result == Op.ATTACK_TARGET_DEAD):
			return
		attacker_avatar = null




	if victim == my_id:
		_stand_up()



	if victim != my_id and _avatar_of(victim) == null:
		return








	if attacker != my_id and attacker_avatar is KoCharacter\
	and not (attacker_avatar as KoCharacter).is_dying():
		var attacker_body: = attacker_avatar as KoCharacter
		_face_avatar(attacker_body, victim)
		attacker_body.target_id = victim

		_genie_on_monster_hit(attacker, victim)
		if type == 1:
			if _is_hostile_between(attacker, victim):
				attacker_body.play_attack()
		elif type == 2:
			attacker_body.play_spell(attacker_body.magic_animation)

	var victim_avatar: Node3D = _player if victim == my_id else _avatar_of(victim)
	var victim_body: = victim_avatar as KoCharacter
	if victim_body != null:
		victim_body.guard_success = false





	if (attacker == my_id or victim == my_id)\
	and (attacker == my_id or attacker_avatar != null)\
	and victim_avatar != null:
		_battle_delays_exit()

	if result == Op.ATTACK_FAIL:


		if victim_body != null and not victim_body.is_dying()\
		and victim_body.action_state == KoCharacter.ActionState.SPELLMAGIC:
			victim_body.guard_success = true
			victim_body.play_guard()
		if attacker == my_id:
			_system_message(GameData.text(IDS_MSG_FMT_TARGET_ATTACK_FAILED)
				%str(_record_of(victim).get("name", "")), Color.WHITE)
		return




	if result == Op.ATTACK_TARGET_DEAD:
		if victim == my_id:
			_my_death()
		_character_dying(victim)




const ATTACK_REQUEST_USER_ID_LIMIT: = 3000


const SOUND_THROW_ARROW: = 5500

const HIT_COLOR: = Color(1.0, 0.2, 0.2)
const HIT_COLOR_TIME: = 0.3

func _on_player_strike_frame() -> void :
	if _player is KoCharacter:
		_process_attack(my_id, _player as KoCharacter)

func _on_avatar_strike_frame(id: int) -> void :
	var avatar: = _avatar_of(id)
	if avatar is KoCharacter:
		_process_attack(id, avatar as KoCharacter)







func _process_attack(attacker_id: int, attacker: KoCharacter) -> void :
	if _debug_skill:
		_write("VURUS karesi geldi: saldiran=%d saldiri=%s okuma=%s hedef=%d animasyon=%d"
			%[attacker_id, str(attacker.is_attacking()), 
				str(attacker.action_state == KoCharacter.ActionState.SPELLMAGIC), 
				attacker.target_id, attacker.current_animation()])

	if not attacker.is_attacking()\
	and attacker.action_state != KoCharacter.ActionState.SPELLMAGIC:
		return



	var victim_id: = attacker.target_id
	var victim: Node3D = _player if victim_id == my_id else _avatar_of(victim_id)
	if victim == null or victim == attacker:
		return

	var point: = _strike_point(attacker, victim)
	if point == Vector3.INF:
		return
	var world_point: = KoWorld.to_world(point)
	var body: = victim as KoCharacter

	if _debug_skill:
		_write("VURUS karesi saldiran=%d hedef=%d nokta=(%.1f, %.1f, %.1f)"
			%[attacker_id, victim_id, world_point.x, world_point.y, world_point.z])



	if body != null and body.time_after_death > 0.0 and not body.is_dead():
		var state: = KoCharacter.DyingState.KEEP_POSITION
		var right_class: = attacker.hand_class(true)
		if right_class in [GameData.ITEM_CLASS_SWORD_2H, GameData.ITEM_CLASS_AXE_2H, 
				GameData.ITEM_CLASS_MACE_2H, GameData.ITEM_CLASS_POLEARM]:
			state = KoCharacter.DyingState.DISJOINT
		elif right_class in [GameData.ITEM_CLASS_SWORD, GameData.ITEM_CLASS_AXE, 
				GameData.ITEM_CLASS_MACE, GameData.ITEM_CLASS_SPEAR]:
			state = KoCharacter.DyingState.KNOCK_DOWN


		if body != null:
			body.play_blow_sound()
		_strike_fx(attacker, victim_id, world_point)

		body.play_dying(state, (attacker.position - victim.position).normalized())
		if _debug_skill:
			_write("VURUS karesi olum bicimi=%d" % state)
		return


	if body != null and body.is_dying():
		return
	if body != null and body.guard_success:
		return

	if body != null:
		body.play_blow_sound()
	_strike_fx(attacker, victim_id, world_point)
	if body != null:
		body.set_duration_color(HIT_COLOR, HIT_COLOR_TIME)

		body.play_struck_sound()
		body.play_struck()












func _strike_point(attacker: KoCharacter, victim: Node3D) -> Vector3:
	var unset: = KoWorld.to_scene(Vector3.ZERO)
	if victim is KoCharacter:
		for plug_position in [KoCharacter.PLUG_POS_RIGHTHAND, KoCharacter.PLUG_POS_LEFTHAND]:
			var by_plug: = attacker.check_collision_to_target_by_plug(
				victim as KoCharacter, plug_position)
			if by_plug["hit"]:
				return by_plug["point"] if by_plug["has_point"] else unset

	var from: = attacker.position\
	+ Vector3(0.0, _avatar_height(attacker) / 2.0, 0.0)
	if attacker.skeleton != null and attacker.skeleton.get_bone_count() > 0:
		from = attacker.plug_trace_point(KoCharacter.PLUG_POS_RIGHTHAND, 
			attacker.plug_trace(KoCharacter.PLUG_POS_RIGHTHAND).y)

	var body: = victim as KoCharacter
	if body != null and body.skeleton != null and body.skeleton.get_bone_count() > 0:
		var to: = body.root_position()
		var hit: = body.check_collision_by_box(from, to)
		if hit["hit"]:
			return hit["point"] if hit["has_point"] else unset
		var back: = from - to
		if back.length_squared() < 1e-06:
			return to
		return to + back.normalized() * (_avatar_height(victim) / 3.0)

	if int(victim.get_meta("shape_id", 0)) <= 0 or _objects == null:
		return Vector3.INF
	var shape_id: = int(victim.get_meta("shape_id"))
	var facing: = KoWorld.direction_from_yaw(KoWorld.yaw_to_world(attacker.rotation.y))
	var origin: = KoWorld.to_world(from)
	var shape_hit: = _objects.collision.check_shape_mesh(shape_id, origin, origin + facing * 256.0)
	if shape_hit["hit"]:
		return KoWorld.to_scene(shape_hit["point"]) if shape_hit["has_point"] else unset
	var center: = _objects.shape_origin(shape_id)\
	+ Vector3(0.0, _avatar_height(victim) / 2.0, 0.0)
	var toward: = center - from
	if toward.length_squared() < 1e-06:
		return center
	return from + toward.normalized() * _avatar_radius(attacker)







func _body_hit_point(from: Vector3, to: Vector3, avatar: Node3D):
	if not (avatar is KoCharacter):
		return null
	var hit: = (avatar as KoCharacter).check_collision_by_box(from, to)
	if not hit["hit"]:
		return null
	return hit["point"] if hit["has_point"] else from



func _strike_fx(attacker: KoCharacter, victim_id: int, world_point: Vector3) -> void :
	if _fx == null:
		return
	var affected: = false
	for right in [true, false]:
		if affected:
			break
		var item_id: = attacker.hand_item(right)
		if item_id > 0:
			affected = _weapon_element_fx(item_id, victim_id, world_point)
	if not affected:
		_fx.trigger_at(victim_id, 0, KoFx.FXID_BLOOD, world_point)





const WEAPON_HIT_FX: = {
	KoItemGlowRules.Element.FIRE: KoFx.FXID_SWORD_FIRE_TARGET, 
	KoItemGlowRules.Element.ICE: KoFx.FXID_SWORD_ICE_TARGET, 
	KoItemGlowRules.Element.POISON: KoFx.FXID_SWORD_POISON_TARGET, 
	KoItemGlowRules.Element.LIGHTNING: KoFx.FXID_SWORD_LIGHTNING_TARGET, 
}

func _weapon_element_fx(item_id: int, victim_id: int, world_point: Vector3) -> bool:
	var element: = KoItemGlowRules.item_hit_element(item_id)
	if not WEAPON_HIT_FX.has(element):
		return false

	_fx.trigger_at(victim_id, 0, int(WEAPON_HIT_FX[element]), world_point)
	return true




func _request_target_hp(immediate: bool) -> void :
	if target_id < 0:
		return
	var request: = PacketWriter.new(Op.WIZ_TARGET_HP)
	request.i16(target_id)
	request.u8(1 if immediate else 0)
	Net.send(request)
	_target_hp_told = target_id


func _tell_target_cleared() -> void :
	if target_id >= 0 or _target_hp_told < 0:
		return
	var request: = PacketWriter.new(Op.WIZ_TARGET_HP)
	request.i16(-1)
	request.u8(0)
	Net.send(request)
	_target_hp_told = -1




func _recv_target_hp(reader: PacketReader) -> void :
	var id: = reader.i16()
	var immediate: = reader.u8() != 0
	var maximum: = reader.i32()
	var current: = reader.i32()
	var change: = reader.i16()

	if _debug_skill:
		_write("HEDEF can id=%d can=%d/%d degisim=%d" % [id, current, maximum, change])


	if id == target_id:
		target_max_hp = maximum
		target_hp = current
		if _target_bar != null:
			_target_bar.update_hp(current, maximum, immediate)




	var entry: = _alive_record(id)
	if entry.is_empty():
		return

	entry["hp"] = current
	entry["max_hp"] = maximum
	var who: String = str(entry.get("name", ""))

	if change < 0:
		_system_message(GameData.text(IDS_MSG_FMT_TARGET_HP_LOST)
			%[who, - change], Color.WHITE)
	elif change > 0:
		_system_message(GameData.text(IDS_MSG_FMT_TARGET_HP_RECOVER)
			%[who, change], HP_RECOVER_COLOR)



func _target_color(id: int) -> Color:
	var entry: Dictionary = npcs.get(id, users.get(id, {}))
	if entry.is_empty():
		return Color.WHITE

	var enemy: bool = int(entry.get("nation", 0)) != Session.nation
	if users.has(id):
		return TARGET_COLOR_ENEMY_USER if enemy else TARGET_COLOR_ALLY_USER

	return TARGET_COLOR_ENEMY_NPC if enemy else TARGET_COLOR_ALLY_NPC





func _tick_target_bar(delta: float) -> void :
	_tell_target_cleared()
	_expire_target_slow_mark()

	if _target_bar == null or not _target_bar.visible:
		return

	var avatar: = _avatar_of(target_id)
	if avatar is KoCharacter and (avatar as KoCharacter).is_dying():
		_target_bar.clear_target()
		return

	var entry: Dictionary = npcs.get(target_id, users.get(target_id, {}))
	if entry.is_empty():
		target_id = -1
		_target_bar.clear_target()
		return

	_target_hp_timer += delta
	if _target_hp_timer >= TARGET_HP_INTERVAL:
		_target_hp_timer = 0.0
		_request_target_hp(false)

func _update_target_bar() -> void :



	if _player is KoCharacter:
		var entry: Dictionary = npcs.get(target_id, users.get(target_id, {}))
		var target_avatar: = _avatar_of(target_id)
		var hostile: bool = target_id >= 0 and not entry.is_empty()\
		and int(entry.get("nation", 0)) != Session.nation\
		and not (target_avatar is KoCharacter
			and (target_avatar as KoCharacter).is_dying())
		(_player as KoCharacter).set_combat_stance(hostile)

	if _target_bar == null:
		return

	if target_id < 0:
		_target_bar.clear_target()
		return



	var avatar: = _avatar_of(target_id)
	if avatar is KoCharacter and (avatar as KoCharacter).is_dying():
		_target_bar.clear_target()
		return

	_target_bar.show_target(target_name, _target_color(target_id))
	_refresh_target_suffering()



enum ViewPoint{BACKWARD, FIRST_PERSON, FORWARD, THIRD_PERSON}



func cycle_viewpoint() -> void :

	if _event_modules.toggle_camera():
		return
	_viewpoint = (_viewpoint + 1) % ViewPoint.size()
	_write("Kamera: %s" % VIEWPOINT_NAMES[_viewpoint])

const VIEWPOINT_NAMES: = ["arkadan", "birinci sahis", "onden", "ucuncu sahis"]


var _zone_lights: = KoZoneLights.new()

func _update_camera() -> void :


	_zone_lights.tick(KoWorld.to_world(_camera.global_position))




	var height: = CAMERA_TARGET_HEIGHT
	if _player is KoCharacter and (_player as KoCharacter).joint_height > 0.0:
		height = (_player as KoCharacter).head_anchor_height()
	var target_height: = height * 0.8



	var base: = _position
	if _player is KoCharacter and (_player as KoCharacter).is_sitting():
		base.y += (_player as KoCharacter).root_height() - height / 2.0

	_tick_camera_keys()




	var radius: = height * 2.0
	var look_at: = base + Vector3(0.0, target_height, 0.0)
	var eye: = look_at
	var first_person: = false

	match _viewpoint:
		ViewPoint.BACKWARD:

			eye = look_at + _rotate_offset(
				- (radius / CAMERA_FOV) * _camera_zoom, _yaw, _pitch_backward)
		ViewPoint.FIRST_PERSON:

			eye = base + Vector3(0.0, height - 0.1, 0.0)
			look_at = eye + _rotate_offset(1.0, _yaw, _pitch_first_person)
			first_person = true
		ViewPoint.FORWARD:

			eye = look_at + _rotate_offset(
				radius * _camera_zoom, _yaw, - _pitch_forward)
		_:
			eye = look_at + _rotate_offset(
				- _camera_distance, _camera_yaw, _camera_pitch)





	var collides: = not first_person
	var event_view: = _event_modules.camera_override(_position)
	if not event_view.is_empty():
		eye = event_view["eye"]
		look_at = event_view["at"]
		collides = not event_view.get("free", false)
	_camera.fov = float(event_view.get("fov", rad_to_deg(CAMERA_FOV)))
	_event_reach = float(event_view.get("reach", 0.0))
	if _sky != null:
		_sky.far_floor = KoSky.reach_far_floor(_event_reach)




	if collides:
		var lift: = _terrain.height_at(eye.x, eye.z) - eye.y + _camera.near
		if lift >= 0.0:
			eye.y += lift
		if _objects != null:
			eye = _objects.collision.check_collision_camera(eye, look_at, _camera.near)

	_camera.position = KoWorld.to_scene(eye)
	_camera.look_at(KoWorld.to_scene(look_at), Vector3.UP)

	if _fx != null:
		_fx.camera_eye = eye
		_fx.camera_at = look_at
		_fx.camera_near = _camera.near
		_fx.camera_fov = deg_to_rad(_camera.fov)



func _rotate_offset(distance: float, yaw: float, pitch: float) -> Vector3:
	return Vector3(
		distance * cos(pitch) * sin(yaw), 
		- distance * sin(pitch), 
		distance * cos(pitch) * cos(yaw))






func _add_camera_pitch(step: float) -> void :
	match _viewpoint:
		ViewPoint.BACKWARD:
			_pitch_backward = clampf(_pitch_backward + step, 
				CAMERA_PITCH_LOW, CAMERA_PITCH_HIGH)
		ViewPoint.FIRST_PERSON:
			_pitch_first_person = clampf(_pitch_first_person + step, 
				CAMERA_PITCH_LOW, CAMERA_PITCH_HIGH)
		ViewPoint.FORWARD:
			_pitch_forward = clampf(_pitch_forward + step, 
				CAMERA_PITCH_LOW, CAMERA_PITCH_HIGH)
		_:

			_camera_pitch = clampf(_camera_pitch + step, 
				CAMERA_PITCH_MIN, CAMERA_PITCH_HIGH)















func _render_size() -> Vector2:
	var size: = Vector2(get_window().size)
	return size if size.x > 0.0 and size.y > 0.0 else Vector2(1.0, 1.0)



func _render_projection() -> Projection:
	return Projection.create_perspective(_camera.fov, _render_size().aspect(), 
		_camera.near, _camera.far, false)




func _world_to_design(point: Vector3) -> Vector2:
	if _camera == null or _ui == null:
		return Vector2(-1.0, -1.0)


	var local: = _camera.get_camera_transform().affine_inverse() * point
	var clip: = _render_projection() * Vector4(local.x, local.y, local.z, 1.0)
	if clip.w == 0.0:
		return Vector2(-1.0, -1.0)




	var depth: = clip.z / clip.w
	if depth < -1.0 or depth > 1.0:
		return Vector2(-1.0, -1.0)


	var design: = _ui.design_size()
	return Vector2(
		floorf((clip.x / clip.w + 1.0) * design.x / 2.0), 
		floorf((1.0 - clip.y / clip.w) * design.y / 2.0))




func _viewport_to_ray(point: Vector2) -> Array:
	if _camera == null:
		return [Vector3.ZERO, Vector3.FORWARD]

	var view: = get_viewport().get_visible_rect().size
	var ndc: = Vector2(point.x / view.x * 2.0 - 1.0, 
		1.0 - point.y / view.y * 2.0)
	var inverse: = _render_projection().inverse()
	var near: = inverse * Vector4(ndc.x, ndc.y, -1.0, 1.0)
	var far: = inverse * Vector4(ndc.x, ndc.y, 1.0, 1.0)
	if near.w == 0.0 or far.w == 0.0:
		return [Vector3.ZERO, Vector3.FORWARD]

	var transform: = _camera.get_camera_transform()
	var origin: = transform * (Vector3(near.x, near.y, near.z) / near.w)
	var target: = transform * (Vector3(far.x, far.y, far.z) / far.w)
	return [origin, (target - origin).normalized()]

func _tick_camera_keys() -> void :


	if _per_trading() or _merchant_locked():
		return


	if _viewpoint != ViewPoint.THIRD_PERSON:
		return

	var turn: = 0.0
	if _key_held(KEY_HOME):
		turn = PI / 4.0
	elif _key_held(KEY_END):
		turn = - PI / 4.0
	if turn == 0.0:
		return

	_add_camera_pitch(turn * get_process_delta_time())





func _update_avatars(delta: float) -> void :

	_frustum_planes = _camera.get_frustum()


	_view_cache.begin_frame(_view_inputs())
	_lod_total = 0
	_lod_pending.clear()
	_lod_pending_values.clear()
	_build_pending_bodies()
	_sync_avatars(users, _user_avatars, delta)
	_sync_avatars(npcs, _npc_avatars, delta)
	_tick_corpses()


	if _lod_total >= 100:
		_lod_delta = 3
	elif _lod_total >= 60:
		_lod_delta = 2
	elif _lod_total >= 30:
		_lod_delta = 1
	else:
		_lod_delta = 0
	_apply_pending_lods()



func _apply_pending_lods() -> void :
	for index in _lod_pending.size():
		var avatar = _lod_pending[index]
		if is_instance_valid(avatar):
			(avatar as KoCharacter).set_lod(mini(_lod_level(_lod_pending_values[index], _lod_delta), 
				CHR_LOD_COARSEST_FOR_OTHERS))
	_lod_pending.clear()
	_lod_pending_values.clear()








var _event_modules: = KoEventModules.create()

var _event_held: = false

var _event_revival_asked: = false

var _event_looks_serial: = 0

var _channel_bar: KoChannelBar



func _recv_event_module(reader: PacketReader) -> void :
	var note: = _event_modules.receive(reader)
	if not note.is_empty():
		_write("OLAY MODULU paketi yok sayildi: " + note)



func _tick_event_modules(delta: float) -> void :
	_note_event_hold()
	var area: = _hud_rect()
	var top_clear: = area.position.y if _target_bar == null else _target_bar.position.y + _target_bar.size.y
	_event_modules.tick(delta, area, top_clear)
	if _channel_bar != null:
		_channel_bar.show_channel(_event_modules.channel(), area)
	_tick_event_revival()
	_tick_event_looks()




func _tick_event_revival() -> void :
	var left: = _event_modules.revival_countdown()
	if left < 0.0:
		if _event_revival_asked and _messages != null:
			_messages.close_behaviours(["regene"])
		_event_revival_asked = false
		return
	if not _event_revival_asked and dead:
		_event_revival_asked = true
		_ask_regene()
	var box: KoMessageBox = null if _messages == null else _messages.boxes.get(GameData.text(IDS_REGENERATION))
	if _event_revival_asked and box != null and box.visible:
		box.set_countdown(int(ceilf(left)))



func _tick_event_looks() -> void :
	var serial: = _event_modules.appearance_serial()
	if serial == _event_looks_serial:
		return
	_event_looks_serial = serial
	if _player is KoCharacter:
		_apply_event_looks(my_id, _player as KoCharacter)
	for id: int in _user_avatars:
		var avatar: Node3D = _user_avatars[id]
		if avatar is KoCharacter:
			_apply_event_looks(id, avatar as KoCharacter)


func _apply_event_looks(id: int, character: KoCharacter) -> void :
	character.set_cape_tint(_event_modules.cape_colour(id))
	character.blink_shown = _event_modules.blinks(id)



func _note_event_hold() -> void :
	var held: = _event_modules.holds_in_place()
	if held and not _event_held:
		_command_move_stop()
	_event_held = held


func _move_held() -> bool:
	return _stunned or _event_modules.holds_in_place()



func _may_help_id(id: int) -> bool:
	return not _is_hostile_id(id) and _event_modules.relation(my_id, id, my_id) != KoEventModules.ISOLATED



func _event_position(id: int) -> Variant:
	if id == my_id:
		return _position
	var avatar: = _built_avatar_of(id)
	return null if avatar == null else KoWorld.to_world(avatar.position)


func _event_self() -> Dictionary:
	return {"position": _position, "nation": Session.nation}



func _event_record(id: int) -> Dictionary:
	var entry = npcs.get(id)
	if entry == null:
		entry = users.get(id)
	return {} if entry == null else entry



func _event_act_on_target() -> bool:
	if target_id < 0 or not npcs.has(target_id) or not _event_modules.claims_npc(target_id):
		return false
	_interact_with_target()
	return true



func _event_touch_controls() -> Array[Rect2]:
	var rects: Array[Rect2] = []
	if _hotkey_bar != null:
		rects = _hotkey_bar.touch_rects()


	if _mobile_hud != null:
		rects.append_array(_mobile_hud.touch_rects())
	return rects




func _event_whisper_echo(target_name: String, text: String) -> void :
	_whisper_true_name(target_name)
	var window: = _whisper_open(target_name)
	if window == null:
		return
	if not window.is_open() and not window.visible:
		window.minimize()
	window.append_line(text, true)


func _on_channel_cancel() -> void :
	_event_modules.on_channel_cancelled()



const EVENT_SKILL_REFUSAL_NOTICE_SECONDS: = 2.0

var _event_skill_refusal_said: = ""
var _event_skill_refusal_at: = - INF





func _event_skill_refused(skill_id: int, target: int) -> bool:
	if not npcs.has(target):
		return false
	var row: = GameData.skill(skill_id)
	if KoSkillRules.is_basic_bow_shot(int(row.get("type1", 0)), int(row.get("need_skill", 0))):
		return false
	var refusal: = _event_modules.skill_refusal(target)
	if refusal.is_empty():
		return false

	var now: = _now()
	if _message_mute == 0 and (refusal != _event_skill_refusal_said
			or now - _event_skill_refusal_at >= EVENT_SKILL_REFUSAL_NOTICE_SECONDS):
		_event_skill_refusal_said = refusal
		_event_skill_refusal_at = now
		_system_message(refusal, NOTICE_COLOR)
	return true







var _harpy_bans: Dictionary = {}


var _harpy_held: = false



func _recv_harpy_ban(reader: PacketReader) -> void :
	var id: = reader.i16()
	var degrees: = reader.u16()
	if _harpy_bans.has(id) or not KoHarpyBanRules.is_direction(degrees):
		return
	var body: KoCharacter = null
	if id == my_id:
		body = _player as KoCharacter
	elif users.has(id):
		body = _avatar_of(id) as KoCharacter
	if body == null:
		return
	var scene: = KoHarpyBanScene.create(id, body, degrees)
	if scene == null:
		return
	if id == my_id:
		_hold_me_for_harpy()
	else:
		_remove_merchant(id)
		users.erase(id)
		_user_avatars.erase(id)
		if target_id == id:
			_clear_target()
	_harpy_bans[id] = scene
	add_child(scene)
	if _debug_skill:
		_write("HARPY id=%d yon=%d" % [id, degrees])




func _hold_me_for_harpy() -> void :
	_harpy_held = true
	_drop_skills_on_death()
	_moving = false
	_move_continuous = false
	_target_or_pos_move = false
	var focus: = get_viewport().gui_get_focus_owner()
	if focus != null:
		focus.release_focus()
	if _ui != null:
		_ui.operation_enabled = false


func _tick_harpy_bans(delta: float) -> void :
	for id: int in _harpy_bans.keys():
		if not (_harpy_bans[id] as KoHarpyBanScene).tick(delta):
			_end_harpy_ban(id)



func _end_harpy_ban(id: int) -> void :
	var scene: KoHarpyBanScene = _harpy_bans[id]
	_harpy_bans.erase(id)
	if id == my_id:
		scene.body.visible = false
	else:
		scene.body.queue_free()
		_remove_nameplate(id)
		_fx_owner_gone(id)
	scene.finish()


func _nameplate_body(id: int) -> Node3D:
	if id == my_id:
		return _player
	if _harpy_bans.has(id):
		return (_harpy_bans[id] as KoHarpyBanScene).body
	return _built_avatar_of(id)









const TIME_CORPSE_REMAIN: = 90.0
const TIME_CORPSE_REMOVE: = 10.0

const IDS_TOO_FAR_FROM_OBJECT: = 1914



var _corpses: Dictionary = {}




func _corpse_add(id: int, record: Dictionary, body: KoCharacter) -> void :
	if _corpses.has(id):
		_free_corpse(id)
	_corpses[id] = {"avatar": body, "record": record}
	if _debug_skill:
		_write("CESET listesine gecti id=%d sure=%.1f yigin=%d" % [id, 
			body.time_after_death, int(record.get("bundle", 0))])
	_remove_nameplate(id)
	if target_id == id:
		_clear_target()





func _corpse_add_user(id: int) -> void :
	var avatar: Node3D = _user_avatars.get(id)
	if not users.has(id) or not avatar is KoCharacter:
		return
	var body: = avatar as KoCharacter
	body.force_dead()
	body.time_after_death = TIME_CORPSE_REMAIN - 10.0
	var record: Dictionary = users[id]
	users.erase(id)
	_user_avatars.erase(id)
	_corpse_add(id, record, body)

func _free_corpse(id: int) -> void :
	if _debug_skill:
		_write("CESET silindi id=%d sure=%.1f" % [id, 
			(_corpses[id]["avatar"] as KoCharacter).time_after_death])
	(_corpses[id]["avatar"] as Node).queue_free()
	_corpses.erase(id)
	_fx_owner_gone(id)
	_remove_item_box(id)



func _tick_corpses() -> void :
	for id in _corpses.keys():
		var corpse: Dictionary = _corpses[id]
		var body: KoCharacter = corpse["avatar"]
		if body.time_after_death >= TIME_CORPSE_REMAIN:
			_free_corpse(id)
			continue
		var record: Dictionary = corpse["record"]

		body.release_sound()
		_tick_item_box(id, body, record)
		_tick_corpse_body(body, record)
		if not body.corpse_hidden:
			_cull_avatar(body)




func _update_sound_range(character: KoCharacter) -> void :
	if not _player is Node3D:
		return
	var distance: = character.position.distance_to((_player as Node3D).position)
	if distance < SOUND_RANGE_TO_SET:
		character.set_sound_and_init()
	elif distance > SOUND_RANGE_TO_RELEASE:
		character.release_sound()





func _set_player_sound(character: KoCharacter) -> void :
	if _my_sound_plug < 0:
		return
	character.sound_look_id = my_race
	character.set_sound_and_init()
	character.set_sound_plug(_my_sound_plug)


func _my_plug_set(item_id: int) -> void :
	if _my_sound_plug < 0:
		return
	_my_sound_plug = maxi(item_id, 0)
	if _player is KoCharacter:
		(_player as KoCharacter).set_sound_plug(_my_sound_plug)



func _release_sound() -> void :
	if _sky != null:
		_sky.release_sound()
	SoundMgr.release_main_music()




func _tick_item_box(id: int, body: KoCharacter, record: Dictionary) -> void :
	var elapsed: = body.time_after_death
	var wanted: = KoCharacter.item_box_shown(int(record.get("bundle", 0)) > 0, body.is_dead(), elapsed)
	if wanted and not _item_boxes.has(id):
		_add_item_box(id)
		if _debug_skill:
			_write("SANDIK kuruldu id=%d sure=%.1f" % [id, elapsed])
	elif not wanted and _item_boxes.has(id):
		_remove_item_box(id)
		if _debug_skill:
			_write("SANDIK kalkti id=%d sure=%.1f" % [id, elapsed])




func _tick_corpse_body(body: KoCharacter, record: Dictionary) -> void :
	var elapsed: = body.time_after_death
	if int(record.get("bundle", 0)) > 0 and elapsed > 3.0:
		if elapsed > 3.0 + TIME_CORPSE_REMOVE:
			body.corpse_hidden = true
		else:
			body.set_alpha_factor((3.0 + TIME_CORPSE_REMOVE - elapsed) / TIME_CORPSE_REMOVE)
	elif elapsed > TIME_CORPSE_REMAIN - TIME_CORPSE_REMOVE:
		body.set_alpha_factor((TIME_CORPSE_REMAIN - elapsed) / TIME_CORPSE_REMOVE)






func _nameplate_color(id: int, entry: Dictionary, is_player: bool) -> Color:
	var hostile: bool = int(entry.get("nation", 0)) != Session.nation

	if is_player:


		if _is_party_member(id):
			return PARTY_NAME_COLOR

		if hostile:
			return Color8(255, 96, 96)


		return Color8(128, 128, 255)
	return Color8(255, 128, 128) if hostile else Color8(192, 192, 255)


func _is_party_leader(entry: Dictionary) -> bool:
	return int(entry.get("party_leader", 0)) != 0


func _tracker_party_leader_position() -> Dictionary:
	if party_members.size() < 2 or _my_party_leader:
		return {"valid": false}
	for member: Dictionary in party_members:
		var id: int = int(member.get("id", -1))
		if id < 0 or id == my_id:
			continue
		var entry: Dictionary = users.get(id, {})
		if entry.is_empty() or not _is_party_leader(entry):
			continue
		if not entry.has("position") or _is_avatar_dead(id) or _unseen(id):
			return {"valid": false}
		return {"valid": true, "id": id, "position": _chr_position(id)}
	return {"valid": false}



func _own_name_color() -> Color:
	return PARTY_NAME_COLOR if party_members.size() >= 2 else OWN_NAME_COLOR


func _own_party_leader() -> bool:
	return _my_party_leader and party_members.size() >= 2




func _refresh_party_name_colors() -> void :
	for id: int in _nameplates:
		_refresh_party_mark(id)



func _refresh_party_mark(id: int) -> void :
	var plate: KoNameplate = _nameplates.get(id)
	if plate == null:
		return

	if id == my_id:
		plate.set_name_color(_own_name_color())
		plate.set_leader(_own_party_leader())
	elif users.has(id):
		plate.set_name_color(_nameplate_color(id, users[id], true))
		plate.set_leader(_is_party_leader(users[id]))



func _is_clan_chief(id: int) -> bool:
	if id == my_id:
		return KoClanChiefMarkRules.is_chief(knights_id, knights_duty)
	var entry: Dictionary = users.get(id, {})
	return KoClanChiefMarkRules.is_chief(int(entry.get("knights", 0)), int(entry.get("fame", 0)))


func _refresh_chief_mark(id: int) -> void :
	var plate: KoNameplate = _nameplates.get(id)
	if plate != null:
		plate.set_chief(_is_clan_chief(id))




func _rank_symbol_of(id: int) -> int:
	if id == my_id:
		return KoNpRankRules.shown_symbol(my_np_total_rank, my_np_monthly_rank)
	var entry: Dictionary = users.get(id, {})
	return KoNpRankRules.shown_symbol(int(entry.get("knights_rank", KoNpRankRules.NOT_RANKED)), 
		int(entry.get("personal_rank", KoNpRankRules.NOT_RANKED)))


func _refresh_rank_symbol(id: int) -> void :
	var plate: KoNameplate = _nameplates.get(id)
	if plate != null:
		plate.set_rank_symbol(_rank_symbol_of(id))

func _add_nameplate(id: int, entry: Dictionary) -> void :
	var character_name: String = entry.get("name", "")
	if character_name == "" or _ui == null:
		return


	var is_player: bool = entry.has("items")
	var plate: = KoNameplate.new()
	plate.player = is_player
	plate.setup(character_name, _nameplate_color(id, entry, is_player), 
		str(entry.get("knights_name", "")), not is_player)
	if is_player:
		plate.set_leader(_is_party_leader(entry))
		plate.set_chief(_is_clan_chief(id))
	_ui.world_layer.add_child(plate)
	_nameplates[id] = plate
	_refresh_info_line(id)
	_refresh_genie_mark(id)
	_refresh_rank_symbol(id)






func _info_line_text(id: int) -> Array:
	var entry: Dictionary = npcs.get(id, users.get(id, {}))
	if entry.is_empty():
		return ["", Color.WHITE, KoPlayerNameToggleRules.Line.INFO]



	if npcs.has(id):
		if my_authority != Op.AUTHORITY_MANAGER:
			return ["", Color.WHITE, KoPlayerNameToggleRules.Line.INFO]
		return ["ID(%d) : TYPE(0)" % id, INFO_GM_NPC_COLOR, KoPlayerNameToggleRules.Line.INFO]



	if merchants.has(id):
		return [str(merchants[id].get("message", "")), INFO_MERCHANT_COLOR, KoPlayerNameToggleRules.Line.INFO]




	if entry.has("party_info"):
		var party_info: = str(entry["party_info"])
		if party_info == "":
			return ["", Color.WHITE, KoPlayerNameToggleRules.Line.INFO]
		return [party_info, INFO_RECRUIT_COLOR, KoPlayerNameToggleRules.Line.RECRUIT]
	if int(entry.get("need_party", 0)) == RECRUIT_PARTY_SEEKING:
		return [recruit_party_text(), INFO_RECRUIT_COLOR, KoPlayerNameToggleRules.Line.RECRUIT]

	return ["", Color.WHITE, KoPlayerNameToggleRules.Line.INFO]


func _refresh_info_line(id: int) -> void :
	var plate: KoNameplate = _nameplates.get(id)
	if plate == null:
		return

	var info: = _info_line_text(id)
	plate.set_info(str(info[0]), info[1], int(info[2]))







var _minimap_mark_wait: = 0.0

func _update_minimap_marks() -> void :



	if _state_bar == null or not _state_bar.minimap_shown():
		_minimap_mark_wait = _minimap_mark_interval
		return
	if _minimap_mark_interval > 0.0:
		_minimap_mark_wait += get_process_delta_time()
		if _minimap_mark_wait < _minimap_mark_interval:
			return
		_minimap_mark_wait = 0.0

	var marks: Array = []
	var top_marks: Array = []

	var own: = _hostility_record(my_id)

	for id: int in npcs:
		var npc: Dictionary = npcs[id]
		if not npc.has("position"):
			continue
		marks.append({
			"position": npc["position"], 
			"color": MINIMAP_ENEMY_NPC_COLOR if _is_hostile_from(own, my_id, id)
				else MINIMAP_ALLY_NPC_COLOR, 
		})

	for id: int in users:
		var user: Dictionary = users[id]
		if id == my_id or not user.has("position") or _is_manager(id) or _stealth_hidden(id):
			continue

		if _is_hostile_from(own, my_id, id):
			var avatar: = _built_avatar_of(id)
			if avatar is KoCharacter and (avatar as KoCharacter).is_sitting():
				continue
			if not _indicate_enemy_player:
				continue
			marks.append({
				"position": user["position"], 
				"color": MINIMAP_ENEMY_USER_COLOR, 
			})
			continue

		if _party_member(id).is_empty():
			marks.append({
				"position": user["position"], 
				"color": MINIMAP_ALLY_USER_COLOR, 
			})
		else:
			top_marks.append({
				"position": user["position"], 
				"color": MINIMAP_PARTY_COLOR, 
			})

	_state_bar.set_marks(marks, top_marks)




func _apply_spawn_state(id: int, entry: Dictionary, character: KoCharacter) -> void :
	if not entry.has("items"):
		return

	if _debug_skill:
		_write("DOGUS id=%d durum=%d anormal=%d" % [id, 
			int(entry.get("res_hp_type", 0)), int(entry.get("abnormal_type", 0))])



	match int(entry.get("res_hp_type", USER_STATUS_STANDING)):
		USER_STATUS_SITDOWN:
			character.sit_down(true)
		USER_STATUS_DEAD:
			character.force_dead()


			character.time_after_death = 0.1


	character.apply_abnormal(int(entry.get("abnormal_type", 
		KoCharacter.ABNORMAL_NORMAL)))



	character.operator_drawn = _operator_drawn(id)






func _apply_clan_look(character: KoCharacter, clan_id: int, 
		grade: int, rank: int) -> void :
	var race: = character.look_id
	var attached: = character.attach_clan_addon(race, 
		0 if clan_id <= 0 else grade)
	if not attached or _fx == null:
		return

	var source: Dictionary = _fx.plug_fx_source(KoFx.FXID_CLAN_RANK_1)\
	if rank >= 1 and rank <= 5 else {}
	character.set_plug_fx(KoCharacter.PLUG_POS_KNIGHTS_GRADE, 
		source.get("part", {}), source.get("texture"))





func _update_shadows() -> void :
	if _shadows == null or _camera == null:
		return

	if _shadows.normal_at != _terrain.normal_at:
		_shadows.normal_at = _terrain.normal_at
	_shadows.debug = _debug_skill


	if not Settings.use_shadow:
		_shadows.update({}, 0.0, _camera)
		return

	var candidates: Dictionary = {}
	var eye: = _camera.global_position

	if _player is KoCharacter and _player.visible:
		candidates[_player] = 0.0

	for table in [_user_avatars, _npc_avatars]:
		for id: int in table:
			var avatar: Node3D = table[id]
			if avatar is KoCharacter and avatar.visible:
				candidates[avatar] = avatar.global_position.distance_to(eye)

	for id: int in _corpses:
		var body: KoCharacter = _corpses[id]["avatar"]
		if body.visible:
			candidates[body] = body.global_position.distance_to(eye)

	_shadows.update(candidates, 0.0 if _sky == null else _sky.sun_radian(), 
		_camera)


func _refresh_own_nameplate() -> void :
	_remove_nameplate(my_id)

	if my_name == "" or _ui == null:
		return

	var plate: = KoNameplate.new()
	plate.player = true


	plate.setup(my_name, _own_name_color(), knights_name)
	plate.set_leader(_own_party_leader())
	plate.set_chief(_is_clan_chief(my_id))
	_ui.world_layer.add_child(plate)
	_nameplates[my_id] = plate
	_refresh_rank_symbol(my_id)



	if need_party:
		plate.set_info(recruit_party_text(), INFO_RECRUIT_COLOR, KoPlayerNameToggleRules.Line.RECRUIT)

func _remove_nameplate(id: int) -> void :
	if _nameplates.has(id):
		(_nameplates[id] as Node).queue_free()
		_nameplates.erase(id)




func _update_nameplates(delta: float) -> void :
	if _camera == null:
		return


	var own: = _hostility_record(my_id)
	for id in _nameplates:
		var avatar: Node3D = _nameplate_body(id)
		var plate: KoNameplate = _nameplates[id]
		plate.tick_balloon(delta)
		plate.tick_genie(delta)


		plate.set_names_hidden(Session.player_names_hidden)
		if avatar == null:
			plate.visible = false
			continue


		if not avatar.visible:
			plate.visible = false
			continue






		var character: KoCharacter = avatar as KoCharacter
		if _corpses.has(id) and is_same(avatar, _corpses[id]["avatar"]):
			plate.visible = false
			continue
		if id != my_id and character != null and character.is_sitting()\
		and _is_hostile_from(own, my_id, id):
			plate.visible = false
			continue







		if id != my_id:

			var player_distance: = avatar.position.distance_to(_player.position)
			if player_distance < KoClanChiefMarkRules.reach(SOUND_RANGE_TO_SET, plate.chief):
				plate.in_sound_range = true
			elif player_distance > KoClanChiefMarkRules.reach(SOUND_RANGE_TO_RELEASE, plate.chief):
				plate.in_sound_range = false
			plate.enabled = plate.in_sound_range or _is_party_member(id)
			if not plate.enabled:
				plate.visible = false
				continue









		var height: = _avatar_height(avatar)
		var chr_height: = height if character != null else 0.0
		var head_y: = chr_height + height / 10.0
		if avatar is KoEventModules.Body:
			head_y = height
		if character != null and character.is_sitting():
			head_y += character.root_height() - height / 2.0

		var head: = avatar.position + Vector3(0.0, head_y, 0.0)




		var key: = plate.get_instance_id()
		if _view_cache.view_changed\
		or _view_cache.changed(key, nameplate_inputs(_view_cache.view, plate, avatar.position, head)):
			plate.place_above(_world_to_design(head), 
				avatar.position.distance_to(_camera.global_position))
			if not _view_cache.view_changed:
				_view_cache.store(key, nameplate_inputs(_view_cache.view, plate, avatar.position, head))




static func nameplate_inputs(view: int, plate: KoNameplate, position: Vector3, head: Vector3) -> Array:
	return [view, head, position, plate.layout_version, plate.visible]










func _update_target_symbol() -> void :
	if _target_symbol == null:
		return

	var entry: Dictionary = npcs.get(target_id, users.get(target_id, {})) if target_id >= 0 else {}
	if entry.is_empty():
		_update_object_target_symbol()
		return


	var avatar: = _avatar_of(target_id)
	var world_position: Vector3 = _chr_position(target_id)
	var height: = 0.0
	var radius: = _avatar_radius(avatar)
	if avatar != null:


		world_position = KoWorld.to_world((avatar as KoCharacter).symbol_center() if avatar is KoCharacter
			else avatar.global_position)
		height = _avatar_height(avatar)




		var shape_id: = int(avatar.get_meta("shape_id", 0))
		if shape_id > 0 and _objects != null and _objects.has_shape(shape_id):
			world_position = KoWorld.to_world(_objects.shape_origin(shape_id))

	_target_symbol.update_target(world_position, height, radius)



func _update_object_target_symbol() -> void :
	var box: Array = [] if _object_target_id <= 0 or _objects == null\
	else _objects.collision.object_target_box(_object_target_id)
	if box.is_empty():
		_target_symbol.clear_target()
		return
	_target_symbol.update_object_target(box[0], box[1])






func _avatar_radius(avatar: Node3D) -> float:
	if avatar == null:
		return 0.0

	if avatar is KoCharacter:
		return (avatar as KoCharacter).radius()

	if avatar is KoEventModules.Body:
		return (avatar as KoEventModules.Body).body_radius()

	var shape_id: = int(avatar.get_meta("shape_id", 0))
	if shape_id > 0 and _objects != null and _objects.has_shape(shape_id):
		return _objects.shape_radius(shape_id)

	return 0.0

func _avatar_height(avatar: Node3D) -> float:
	if avatar is KoCharacter:
		return (avatar as KoCharacter).head_anchor_height()

	if avatar is KoEventModules.Body:
		return (avatar as KoEventModules.Body).body_height()

	var shape_id: = int(avatar.get_meta("shape_id", 0))
	if shape_id > 0 and _objects != null and _objects.has_shape(shape_id):
		return _objects.shape_bounds(shape_id).size.y * avatar.scale.y
	return 0.0





const FALLBACK_LOOK_ID: = 100

const MISSING_LOOK_COLOR: = Color(1.0, 0.0, 1.0)

func _make_avatar(entry: Dictionary, color: Color) -> Node3D:




	var is_player: bool = entry.has("items")

	if not is_player:
		var module_body: = _event_modules.body_of(entry)
		if module_body != null:
			return module_body

	var look_id: int = int(entry.get("race", 0)) if is_player\
	else int(entry.get("pid", 0))






	if not entry.has("items") and int(entry.get("object_type", 0)) != 0:
		var shape_id: = int(entry.get("pid", 0))
		if _objects != null and _objects.has_shape(shape_id):


			if not _objects.collision.is_extra_shape(shape_id):
				_write("No Resource NPC In : [Name(%s), ResourceID(%d)]"
					%[str(entry.get("name", "")), shape_id])
				return Node3D.new()



			_object_npc_collision_in(shape_id, int(entry.get("gate_open", 0)))


			var handle: = Node3D.new()
			handle.set_meta("shape_id", shape_id)
			return handle

		return _make_fallback_avatar(entry, "Object NPC In", shape_id, color)





	var transform: int = int(entry.get("transform_id", 0))
	if transform > 0:
		var weapon: = KoCharacter.new()
		if weapon.load_model(transform):


			weapon.disguised_body = KoTransformRules.casts_as_monster(
				GameData.transform_kind_of_look(transform) as KoTransformRules.Kind)
			weapon.play_animation(KoCharacter.ANI_BREATH)
			weapon.scale = Vector3.ONE * _transform_scale(entry)

			_attach_npc_weapons(weapon, KoDisguiseWeapons.of(transform))
			KoChrFxPlug.attach(weapon, _fx, GameData.npc_fx_plug(transform))
			return weapon
		weapon.queue_free()

	if look_id > 0:
		var character: = KoCharacter.new()
		if character.load_model(look_id, is_player):
			character.play_animation(KoCharacter.ANI_BREATH)


			if entry.has("items"):

				character.set_face(int(entry.get("face", 0)))
				character.set_hair(int(entry.get("hair", 0)))
				_equip_hands(character, entry["items"], 6, 7)
				_equip_armor(character, entry["items"], entry.get("race", 0))
				character.set_hands(_look_item(entry["items"], 6), 
					_look_item(entry["items"], 7))
				_apply_look_durability(character, entry["items"])





			if entry.has("items"):
				var clan_id: = int(entry.get("knights", 0))
				if clan_id > 0:
					_apply_cape_symbol(character, clan_id)
				character.set_rank(int(entry.get("rank", KoKingCapeRules.NO_RANK)))
				character.attach_cape(int(entry.get("race", 0)), 
					int(entry.get("cape", KoKingCapeRules.NO_CAPE)) if clan_id > 0 else KoKingCapeRules.NO_CAPE)

			_apply_npc_scale_and_weapons(character, entry)
			if not is_player:

				KoChrFxPlug.attach(character, _fx, GameData.npc_fx_plug(look_id))
			return character
		character.queue_free()




		if not is_player:
			return _make_fallback_avatar(entry, "Normal NPC In", look_id, color)

	return _make_capsule(color)




func _make_fallback_avatar(entry: Dictionary, kind: String, resource_id: int, 
		color: Color) -> Node3D:
	_system_message("%s : [Name(%s), ResourceID(%d)]"
		%[kind, str(entry.get("name", "")), resource_id], MISSING_LOOK_COLOR)

	var character: = KoCharacter.new()
	if character.load_model(FALLBACK_LOOK_ID):
		character.play_animation(KoCharacter.ANI_BREATH)
		_apply_npc_scale_and_weapons(character, entry)
		return character

	character.queue_free()
	return _make_capsule(color)



func _apply_npc_scale_and_weapons(character: KoCharacter, entry: Dictionary) -> void :
	if not entry.has("size"):
		return
	var scale: = int(entry["size"]) / 100.0
	if scale > 0.0:
		character.scale = Vector3.ONE * scale
	_attach_npc_weapons(character, entry)



func _attach_npc_weapons(character: KoCharacter, weapons: Dictionary) -> void :
	var hands: = {"weapon1": KoCharacter.PLUG_POS_RIGHTHAND, 
		"weapon2": KoCharacter.PLUG_POS_LEFTHAND}
	for key in hands:
		var weapon: int = weapons.get(key, 0)
		if weapon > 0 and character.attach_plug(weapon, hands[key]):
			_apply_weapon_fx(character, hands[key], weapon)



func _make_capsule(color: Color) -> Node3D:
	var capsule_mesh: = CapsuleMesh.new()
	capsule_mesh.radius = 0.4
	capsule_mesh.height = 1.8

	var mesh_instance: = MeshInstance3D.new()
	mesh_instance.mesh = capsule_mesh
	mesh_instance.material_override = KoMaterial.flat_color(color)
	mesh_instance.position = Vector3(0.0, 0.9, 0.0)

	var root: = Node3D.new()
	root.add_child(mesh_instance)
	return root










const CHR_LOD_LEVELS: Array = [
	[8.0, 16.0, 48.0, 128.0], 
	[4.0, 8.0, 24.0, 64.0], 
	[2.0, 4.0, 12.0, 32.0], 
	[1.0, 3.0, 5.0, 7.0], 
]

const CHR_LOD_COUNT: = 4





const CHR_LOD_COARSEST_FOR_OTHERS: = CHR_LOD_COUNT - 2






var _lod_delta: = 0
var _lod_total: = 0



var _lod_pending: Array = []
var _lod_pending_values: = PackedFloat64Array()



var _chr_lod_cull: float = CHR_LOD_LEVELS[0][CHR_LOD_COUNT - 1]




var _event_reach: = 0.0
const CHR_LOD_FOV: = 70.0 * PI / 180.0



const CULL_HYSTERESIS: = 1.1




func _cull_avatar(avatar: KoCharacter) -> void :
	avatar.merge_body = _merge_bodies
	var key: = avatar.get_instance_id()
	var lod_value: float
	if _view_cache.view_changed or _view_cache.changed(key, cull_inputs(_view_cache.view, avatar)):
		lod_value = _cull_avatar_now(avatar)
		_view_cache.set_result(key, lod_value)
	else:
		lod_value = _view_cache.result(key)







	if not avatar.is_animation_paused():
		_lod_total += CHR_LOD_COUNT - _lod_level(lod_value, 0)
		_lod_pending.append(avatar)
		_lod_pending_values.append(lod_value)




static func cull_inputs(view: int, avatar: KoCharacter) -> Array:
	return [view, avatar.position, avatar.scale.x, avatar.joint_radius, avatar.culled, 
		avatar.corpse_hidden, avatar.is_unseen(), avatar.is_dying()]


func _cull_avatar_now(avatar: KoCharacter) -> float:
	var eye: = _camera.global_position
	var center: = avatar.position





	var joint_radius: = maxf(avatar.joint_radius, 0.1)


	var radius: = maxf(joint_radius * avatar.scale.x, 0.1)
	var distance: = center.distance_to(eye)



	var lod_value: = distance * CHR_LOD_FOV / radius


	var margin: = CULL_HYSTERESIS if Platform.web_policy_active() and not avatar.culled else 1.0
	var out_of_range: = distance > _camera.far + joint_radius * 2.0\
	or lod_value >= _chr_lod_cull * margin and distance > _event_reach
	avatar.culled = out_of_range
	avatar.visible = not out_of_range and not avatar.corpse_hidden and not avatar.is_unseen()





	var paused: = out_of_range
	if not paused:
		var head: = center + Vector3(0.0, 1.8, 0.0)
		var margin_frustum: = frustum_margin(joint_radius, avatar.scale.x)
		paused = _out_of_frustum(center, margin_frustum) and _out_of_frustum(head, margin_frustum)
	avatar.set_animation_paused(paused)

	avatar.set_asleep(paused and _sleep_unseen and not avatar.is_dying())
	if _web_policy and not paused:
		avatar.set_animation_interval(Platform.animation_interval(distance))
		avatar.set_plug_fx_enabled(Platform.draws_plug_fx(distance))
		avatar.set_plug_tails_enabled(Platform.draws_plug_tails(distance))
	return lod_value




func _update_own_lod() -> void :
	if not _player is KoCharacter:
		return
	var character: = _player as KoCharacter
	character.merge_body = _merge_bodies
	var distance: = character.position.distance_to(_camera.global_position)
	var level: = -1
	if distance <= _camera.far + character.joint_radius * 2.0:
		var radius: = maxf(maxf(character.joint_radius, 0.1) * character.scale.x, 0.1)
		level = _lod_level(distance * CHR_LOD_FOV / radius, 0)
	character.set_lod(maxi(level - 1, 0))




func _lod_level(lod_value: float, delta: int) -> int:
	var row: Array = CHR_LOD_LEVELS[clampi(delta, 0, CHR_LOD_LEVELS.size() - 1)]
	for index in row.size():
		if lod_value < float(row[index]):
			return index
	return CHR_LOD_COUNT





var _frustum_planes: Array[Plane] = []

var _sleep_unseen: bool = Platform.sleeps_unseen_characters()


var _web_policy: bool = Platform.web_policy_active()


var _merge_bodies: bool = Platform.merges_character_parts()
var _minimap_mark_interval: float = Platform.minimap_mark_interval()


var _view_cache: = KoViewCache.new()




func _view_inputs() -> Array:
	return [_camera.get_camera_transform(), _camera.global_position, _frustum_planes, _camera.fov, 
		_camera.near, _camera.far, _render_size(), Vector2.ZERO if _ui == null else _ui.design_size(), 
		_chr_lod_cull, _event_reach]




static func frustum_margin(joint_radius: float, scale_x: float) -> float:
	return maxf(joint_radius, joint_radius * scale_x) * 3.0 + 2.0

func _out_of_frustum(point: Vector3, margin: float) -> bool:
	for plane in _frustum_planes:
		if (plane as Plane).distance_to(point) > margin:
			return true
	return false


const USER_MARK_COLOR: = Color(0.9, 0.9, 0.3)
const NPC_MARK_COLOR: = Color(0.9, 0.4, 0.3)









var _avatar_build_limit: int = Platform.avatar_builds_per_frame()
var _pending_bodies: Dictionary = {}

var _avatar_built_total: = 0


func _admit_body(id: int) -> void :
	if _avatar_build_limit <= 0:
		_ensure_avatar(id)
		return
	_pending_bodies[id] = true



func _build_pending_bodies() -> void :
	if _pending_bodies.is_empty():
		return
	var ids: Array[int] = []
	var distances: = PackedFloat32Array()
	for id: int in _pending_bodies.keys():
		var entry: Dictionary = users.get(id, npcs.get(id, {}))
		if not entry.has("position"):
			_pending_bodies.erase(id)
			continue
		ids.append(id)
		distances.append((entry["position"] as Vector3).distance_squared_to(_position))
	if KoPerfMonitor.on: KoPerfMonitor.avatar_pending += ids.size()
	for index in pending_build_order(distances, _avatar_build_limit):
		_build_pending(ids[index])



static func pending_build_order(distances: PackedFloat32Array, limit: int) -> PackedInt32Array:
	var order: = PackedVector2Array()
	for index in distances.size():
		order.append(Vector2(distances[index], index))
	order.sort()
	var picked: = PackedInt32Array()
	for index in mini(maxi(limit, 0), order.size()):
		picked.append(int(order[index].y))
	return picked



func _build_pending(id: int) -> Node3D:
	_pending_bodies.erase(id)
	var avatar: = _ensure_avatar(id)
	if avatar == null:
		return null
	_avatar_built_total += 1
	if KoPerfMonitor.on: KoPerfMonitor.avatar_built += 1
	if merchants.has(id):
		var stall: Dictionary = merchants[id]
		if avatar is KoCharacter and stall.has("face_advert"):
			merchant_face_seller(avatar as KoCharacter, true, stall, stall["face_advert"])
			stall.erase("face_advert")
		_build_merchant_nodes(stall)
	return avatar









func _ensure_avatar(id: int) -> Node3D:
	var is_npc: = npcs.has(id)
	var avatars: Dictionary = _npc_avatars if is_npc else _user_avatars
	if avatars.has(id):
		return avatars[id]

	var entry: Dictionary = npcs.get(id, users.get(id, {}))
	if not entry.has("position"):
		return null

	var avatar: = _make_avatar(entry, NPC_MARK_COLOR if is_npc else USER_MARK_COLOR)
	var spawn: Vector3 = entry["position"]
	spawn.y = maxf(_terrain.height_at(spawn.x, spawn.z), _nearest_shape_height(spawn))
	var module_body: = avatar as KoEventModules.Body
	if module_body != null:
		spawn = module_body.anchor_at
	KoRemoteMotion.place(entry, spawn)
	avatar.position = KoWorld.to_scene(spawn)
	add_child(avatar)
	avatars[id] = avatar
	if module_body != null:
		_show_replaced_objects(module_body, false)
		_add_body_title(id, module_body)





	if avatar is KoCharacter:
		_add_nameplate(id, entry)
	if avatar is KoCharacter:
		var character: = avatar as KoCharacter
		character.strike_frame.connect(_on_avatar_strike_frame.bind(id))
		_apply_spawn_state(id, entry, character)

		if entry.get("regen_fx", false):
			entry.erase("regen_fx")
			var nation: = int(entry.get("nation", 0))
			if _fx != null and nation == Op.NATION_KARUS:
				_fx.trigger(id, -1, KoFx.FXID_REGEN_KARUS, id, -1)
			elif _fx != null and nation == Op.NATION_ELMORAD:
				_fx.trigger(id, -1, KoFx.FXID_REGEN_ELMORAD, id, -1)



		if entry.has("items"):
			_apply_clan_look(character, 
				int(entry.get("knights", 0)), 
				int(entry.get("knights_grade", 0)), 
				int(entry.get("knights_ranking", 0)))

			_apply_event_looks(id, character)

			character.rotate_to(KoWorld.yaw_to_scene(deg_to_rad(float(randi() % 360))), true)
		if is_npc:
			character.npc_race = true
			character.rotate_to(KoWorld.yaw_to_scene(deg_to_rad(float(randi() % 360))))
			character.force_basic()
	return avatar



const BODY_REPLACES_WITHIN: = 4.0

func _show_replaced_objects(body: KoEventModules.Body, shown: bool) -> void :
	if _objects == null:
		return
	for mesh_name: String in body.replaced_meshes:
		_objects.set_instance_shown(mesh_name, KoWorld.to_scene(body.anchor_at), shown, BODY_REPLACES_WITHIN)


func _add_body_title(id: int, body: KoEventModules.Body) -> void :
	if _ui == null:
		return
	var line: = body.title_line()
	if line == null:
		return
	var plate: = KoNameplate.new()
	plate.set_title(line)
	_ui.world_layer.add_child(plate)
	_nameplates[id] = plate


func _nearest_shape_height(point: Vector3) -> float:
	return - INF if _objects == null else _objects.collision.height_nearest(point)


func _sync_avatars(source: Dictionary, avatars: Dictionary, delta: float) -> void :

	var dt: = KoWorld.frame_seconds(delta)
	var dead_ids: Array[int] = []
	for id in source:

		if _pending_bodies.has(id):
			continue
		var avatar: = _ensure_avatar(id)
		if avatar == null:
			continue
		var entry: Dictionary = source[id]


		if not avatar.position.is_finite():
			avatar.position = KoWorld.to_scene(
				KoRemoteMotion.recover(entry, KoWorld.to_world(avatar.position)))
		if avatar is KoCharacter:
			_update_sound_range(avatar as KoCharacter)






		if avatar is KoCharacter and (avatar as KoCharacter).is_dying():
			var dying: = avatar as KoCharacter
			var world: = KoWorld.to_world(avatar.position)
			avatar.position.y = _terrain.height_at(world.x, world.z)
			entry["position"] = KoWorld.to_world(avatar.position)
			_tick_item_box(id, dying, entry)
			_tick_corpse_body(dying, entry)
			_cull_avatar(dying)




			if dying.is_dead() and is_same(source, npcs):
				dead_ids.append(id)
			continue




		if avatar.has_meta("shape_id") or avatar is KoEventModules.Body:
			continue




		var character: = avatar as KoCharacter


		var step_dt: = dt
		if character != null and character.asleep:
			var waited: float = float(entry.get("sleep_dt", 0.0)) + dt
			if waited < Platform.SLEEP_SYNC_INTERVAL:
				entry["sleep_dt"] = waited
				_cull_avatar(character)
				continue
			entry["sleep_dt"] = 0.0
			step_dt = waited
		var body: = KoWorld.to_world(avatar.position)
		var watch_start: = body
		var is_player: bool = entry.has("items")

		if not (is_player and character != null and character.is_sitting())\
		and not KoRemoteMotion.at_target(entry, body):
			body = _walk_remote(entry, character, body, is_player, step_dt)
		body.y = KoRemoteMotion.settle_height(entry, body.y, step_dt)


		var scene_position: = KoWorld.to_scene(body)
		if avatar.position != scene_position:
			avatar.position = scene_position

		if character != null:
			character.tick_yaw(step_dt)
			_cull_avatar(character)
			if _watch_move:
				_watch_step(id, entry, character, is_player, watch_start, body, step_dt)

	for id in dead_ids:
		var body: KoCharacter = avatars[id]
		var record: Dictionary = source[id]
		source.erase(id)
		avatars.erase(id)
		_corpse_add(id, record, body)






func _walk_remote(entry: Dictionary, character: KoCharacter, body: Vector3, is_player: bool, dt: float) -> Vector3:
	var stand_walk: = KoRemoteMotion.stand_walk_speed(is_player, 
		character.radius() if character != null else 0.0)
	var step: = KoRemoteMotion.tick(entry, body, stand_walk, dt, 
		_terrain.height_at, _nearest_shape_height)
	var move: int = step[1]
	if character != null and not KoRemoteMotion.keeps_cast_stance(entry, 
			character.action_state == KoCharacter.ActionState.SPELLMAGIC, move):
		var yaw: float = step[2]
		if not is_nan(yaw):
			character.rotate_to(KoWorld.yaw_to_scene(yaw))
		if move != KoRemoteMotion.Move.NONE:
			character.apply_movement_state(move != KoRemoteMotion.Move.STOP, 
				move == KoRemoteMotion.Move.RUN, 
				move == KoRemoteMotion.Move.WALK_BACKWARD)
	return step[0]






func _drop_orphan_avatars() -> void :
	for id: int in _user_avatars.keys():
		_drop_orphan_body(id, users, _user_avatars)
	for id: int in _npc_avatars.keys():
		_drop_orphan_body(id, npcs, _npc_avatars)


func _drop_orphan_avatar(id: int) -> void :
	_drop_orphan_body(id, users, _user_avatars)
	_drop_orphan_body(id, npcs, _npc_avatars)

func _drop_orphan_body(id: int, source: Dictionary, avatars: Dictionary) -> void :
	if source.has(id) or not avatars.has(id):
		return
	if (avatars[id] as Node3D).has_meta("shape_id") and _objects != null:
		_objects.set_shape_visible(
			int((avatars[id] as Node3D).get_meta("shape_id")), false)
	if avatars[id] is KoEventModules.Body:
		_show_replaced_objects(avatars[id] as KoEventModules.Body, true)
	avatars[id].queue_free()
	avatars.erase(id)
	_fx_owner_gone(id)
	_remove_nameplate(id)





func _fx_owner_gone(id: int) -> void :
	if _fx == null or not Platform.stops_fx_of_gone_characters() or id == my_id\
	or _built_avatar_of(id) != null or _corpses.has(id) or _sleep_magic_ids.has(id):
		return
	_fx.stop_unending(id)




func _on_disconnected() -> void :


	if _name_change != null and _name_change.leaving:
		_write("Ad degisimi: baglanti kapandi, karakter secimine donuluyor.")
		_return_to_character_select()
		return

	if _gender_change_leaving:
		_write("Gender Change: baglanti kapandi, karakter secimine donuluyor.")
		_return_to_character_select()
		return

	if Net.link_lost() and KoRelogin.allow(Session.relogin_times, Time.get_ticks_msec()):
		_write("Baglanti surdurulemedi, otomatik yeniden giris: %s" % Session.selected_character)
		_close_link_notice()
		Session.relogin_started_ms = Time.get_ticks_msec()
		Session.relogin_character = Session.selected_character
		_return_to_character_select()
		return
	in_world = false
	_write("Baglanti kapandi.")
	_ask("exit", GameData.text(IDS_CONNECTION_CLOSED), KoMessageBox.MB_OK)



var _link_notice_shown: = false

func _tick_link_notice() -> void :
	var show: = KoRelogin.shows_notice(Net.link_stall_ms())
	if show == _link_notice_shown or _messages == null:
		return
	_link_notice_shown = show
	if show:
		_messages.post(KoRelogin.RECONNECTING_TEXT)
	else:
		_messages.close(KoRelogin.RECONNECTING_TEXT)

func _close_link_notice() -> void :
	if _link_notice_shown and _messages != null:
		_messages.close(KoRelogin.RECONNECTING_TEXT)
	_link_notice_shown = false

func _on_packet(opcode: int, reader: PacketReader) -> void :
	if _zone_loading:
		_held_packets.append([opcode, reader])
		return

	match opcode:
		Op.WIZ_GAMESTART:
			_recv_game_start(reader)
		Op.WIZ_MYINFO:
			_recv_my_info(reader)
		Op.WIZ_REGIONCHANGE:
			_recv_region_list(reader, Op.WIZ_REQ_USERIN)
		Op.WIZ_NPC_REGION:
			_recv_region_list(reader, Op.WIZ_REQ_NPCIN)
		Op.WIZ_REQ_USERIN:
			_recv_user_in_list(reader)
		Op.WIZ_REQ_NPCIN:
			_recv_npc_in_list(reader)
		Op.WIZ_USER_INOUT:
			_recv_user_in_out(reader)
		Op.WIZ_NPC_INOUT:
			_recv_npc_in_out(reader)
		Op.WIZ_MOVE:
			_recv_move(reader)
		Op.WIZ_NPC_MOVE:
			_recv_npc_move(reader)
		Op.WIZ_ROTATE:
			_recv_rotation(reader)
		Op.WIZ_OBJECT_EVENT:
			_recv_object_event(reader)
		Op.WIZ_CHAT:
			_recv_chat(reader)
		Op.WIZ_CHAT_TARGET:
			_recv_chat_target(reader)
		Op.WIZ_DEAD:
			_recv_dead(reader)
		Op.WIZ_REGENE:
			_recv_regene(reader)
		Op.WIZ_ATTACK:
			_recv_attack(reader)
		Op.WIZ_TARGET_HP:
			_recv_target_hp(reader)
		Op.WIZ_NOTICE:
			_recv_notice(reader)
		Op.WIZ_TIME:
			_recv_time(reader)
		Op.WIZ_PARTY:
			_recv_party(reader)
		Op.WIZ_EXCHANGE:
			_recv_trade(reader)
		Op.WIZ_WAREHOUSE:
			_recv_warehouse(reader)
		Op.WIZ_WARP:
			_recv_warp(reader)
		Op.WIZ_MAGIC_PROCESS:
			_recv_magic(reader)
		Op.WIZ_SKILLDATA:
			_recv_skill_data(reader)
		Op.WIZ_SKILLPT_CHANGE:


			var tree: = reader.u8()
			var tree_value: = reader.u8()
			if tree < skill_points.size():
				skill_points[tree] = tree_value
			if skill_points.size() > 0:
				skill_points[0] += 1
			_update_skill_tree()
		Op.WIZ_ITEM_MOVE:
			_recv_item_move(reader)
		Op.WIZ_ABILITY_TOTALS:
			_recv_ability_totals(reader)
		Op.WIZ_DROP_SEARCH:
			if _drop_search_window != null:
				_drop_search_window.receive(reader)
		Op.WIZ_EVENT_SCHEDULE:

			if KoEventScheduleRules.is_live(reader):
				if _event_countdown_list != null:
					_event_countdown_list.receive(reader)
			elif _event_schedule_window != null:
				_event_schedule_window.receive(reader)
		Op.WIZ_USERLOOK_CHANGE:
			_recv_user_look_change(reader)
		Op.WIZ_EQUIP_VIEW:
			_recv_equip_view(reader)
		Op.WIZ_MERCHANT:
			_recv_merchant(reader)
		Op.WIZ_MERCHANT_INOUT:
			_recv_merchant_in_out(reader)
		Op.WIZ_QUEST:
			_recv_quest(reader)
		Op.WIZ_SELECT_MSG:
			_recv_select_msg(reader)
		Op.WIZ_NPC_SAY:
			_recv_npc_say(reader)
		Op.WIZ_KNIGHTS_PROCESS:
			_recv_knights(reader)
		Op.WIZ_TRADE_NPC:
			_recv_trade_npc(reader)
		Op.WIZ_ITEM_TRADE:
			_recv_item_trade(reader)
		Op.WIZ_GOLD_CHANGE:

			var change_type: = reader.u8()
			var offset: = reader.u32()
			match change_type:
				Op.GOLD_CHANGE_GAIN:
					_system_message(GameData.text(IDS_NOAH_CHANGE_GET) % offset, 
						Color8(101, 101, 255))
				Op.GOLD_CHANGE_LOSE:
					_system_message(GameData.text(IDS_NOAH_CHANGE_LOST) % offset, ERROR_COLOR)
				Op.GOLD_CHANGE_SPEND:
					_system_message(GameData.text(IDS_NOAH_CHANGE_SPEND) % offset, ERROR_COLOR)
				Op.GOLD_CHANGE_SILENT:

					pass
			gold = reader.u32()
			_update_inventory()
			_update_trade_gold()
			_update_shop()
		Op.WIZ_ITEM_COUNT_CHANGE:
			_recv_item_count_change(reader)
		Op.WIZ_ITEM_REMOVE:
			_recv_item_remove(reader)
		Op.WIZ_REPAIR_NPC:


			var repair_trade_id: = reader.u32()
			if not _target_is_live_npc():
				return
			if _npc_event_window != null:
				_npc_event_window.open_repair(repair_trade_id)

			if _pending_repair_slot >= 0:
				_on_repair_open()


			elif not _pending_buy.is_empty():
				_on_shop_open()
		Op.WIZ_STATE_CHANGE:
			_recv_user_state(reader)
		Op.WIZ_STEALTH:
			_recv_stealth(reader)
		Op.WIZ_SIEGE:
			_recv_siege(reader)
		Op.WIZ_CAPE:
			_recv_cape(reader)
		Op.WIZ_ITEM_REPAIR:
			_recv_item_repair(reader)
		Op.WIZ_ITEM_UPGRADE:
			_recv_item_upgrade(reader)
		Op.WIZ_ITEM_LOCK:
			_recv_item_lock(reader)
		Op.WIZ_HARPY_BAN:
			_recv_harpy_ban(reader)
		Op.WIZ_GUIDE:
			_recv_guide(reader)
		Op.WIZ_GM_PM_WATCH:
			_recv_gm_pm_watch(reader)
		Op.WIZ_EVENT_MODULE:
			_recv_event_module(reader)
		Op.WIZ_LEVEL_CHANGE:
			_recv_level_change(reader)
		Op.WIZ_CONCURRENTUSER:

			_system_message(GameData.text(IDS_FMT_CONCURRENT_USER_COUNT)
				%reader.i16(), NOTICE_COLOR)
		Op.WIZ_POINT_CHANGE:
			_recv_point_change(reader)
		Op.WIZ_LOYALTY_CHANGE:
			_recv_loyalty_change(reader)
		Op.WIZ_PARTY_BBS:
			_recv_party_bbs(reader)
		Op.WIZ_MARKET_BBS:
			_recv_market_bbs(reader)
		Op.WIZ_CLASS_CHANGE:
			_recv_class_change(reader)
		Op.WIZ_WEATHER:
			_recv_weather(reader)
		Op.WIZ_ZONEABILITY:
			_recv_zone_ability(reader)
		Op.WIZ_DURATION:
			_recv_durability_change(reader)
		Op.WIZ_CORPSE:


			var corpse_id: = reader.i16()
			if corpse_id != my_id:
				_corpse_add_user(corpse_id)
				if corpse_id == target_id:
					_clear_target()
		Op.WIZ_FRIEND_PROCESS:
			_recv_friend(reader)
		Op.WIZ_SERVER_CHANGE:
			_recv_server_change(reader)
		Op.WIZ_SHOPPING_MALL:
			_recv_shopping_mall(reader)
		Op.WIZ_NAME_CHANGE:
			if _name_change != null:
				_name_change.receive(reader)
		Op.WIZ_GENDER_CHANGE:
			_recv_gender_change(reader)
		Op.WIZ_COMMANDER_MOUNT:
			_recv_commander_mount(reader)
		Op.WIZ_MAGIC_BAG:
			_recv_magic_bag(reader)
		Op.WIZ_SYSTEM_LINE:
			_recv_system_line(reader)
		Op.WIZ_PREMIUM:
			_recv_premium(reader)
		Op.WIZ_AUTHORITY_CHANGE:
			_recv_authority_change(reader)

		Op.WIZ_DEBUG_STRING_PACKET:
			_system_message("DEBUG: " + reader.text2(), Color(1.0, 1.0, 0.0))
		Op.WIZ_SEL_CHAR:
			_recv_character_select(reader)
		Op.WIZ_ZONE_CHANGE:
			_recv_zone_change(reader)
		Op.WIZ_WARP_LIST:
			_recv_warp_list(reader)
		Op.WIZ_ITEM_DROP:
			_recv_item_bundle_drop(reader)
		Op.WIZ_BUNDLE_OPEN_REQ:
			_recv_bundle_open(reader)
		Op.WIZ_ITEM_GET:
			_recv_item_get(reader)
		Op.WIZ_HP_CHANGE:
			_recv_hp_change(reader)
		Op.WIZ_MSP_CHANGE:
			_recv_msp_change(reader)
		Op.WIZ_EXP_CHANGE:
			_recv_exp_change(reader)
		Op.WIZ_EFFECT:
			_recv_effect(reader)





func _recv_effect(reader: PacketReader) -> void :
	var kept: = PacketReader.new(reader.data, reader.pos)
	var known: = func(id: int) -> bool: return id == my_id or _has_record(id)
	var show_now: = func() -> void : play_effect(_fx, kept, known)

	if not _event_modules.defers(PacketReader.new(reader.data, reader.pos).i16(), show_now):
		show_now.call()



static func play_effect(fx: KoFx, reader: PacketReader, is_known: Callable) -> void :
	var id: = reader.i16()
	var skill: = GameData.skill(reader.u32())
	var fx_id: = int(skill.get("target_fx", 0))
	if fx == null or fx_id == 0 or not is_known.call(id):
		return

	fx.trigger(id, 0, fx_id, id, int(skill.get("target_part", 0)))





func _recv_hp_change(reader: PacketReader) -> void :
	var maximum: = reader.i16()
	var current: = reader.i16()
	var hitter: = KoHitLineRules.read_hitter(reader)
	var change: = current - hp

	max_hp = maximum
	hp = current
	_update_state_bar()
	if _debug_skill:
		_write("CAN %d / %d (%+d)" % [current, maximum, change])

	if change < 0:
		var hitter_name: = ""
		if KoHitLineRules.names_player(hitter, my_id):
			hitter_name = str(_record_of(hitter).get("name", ""))
		_system_message(KoHitLineRules.lost_line( - change, hitter, my_id, hitter_name, 
			GameData.text(IDS_MSG_FMT_HP_LOST)), HP_LOST_COLOR)
	elif change > 0:
		_system_message(GameData.text(IDS_MSG_FMT_HP_RECOVER) % change, 
			HP_RECOVER_COLOR)




func _recv_msp_change(reader: PacketReader) -> void :
	var maximum: = reader.i16()
	var current: = reader.i16()
	var change: = current - mp

	max_mp = maximum
	mp = current


	if change < 0:
		_sent_casts.pay_mana( - change)
	_update_state_bar()


	_refresh_skill_usability()

	var represent: = GameData.represent_class(my_class)
	var uses_mp: bool = represent != GameData.REPRESENT_WARRIOR\
	and represent != GameData.REPRESENT_ROGUE

	if change < 0:
		_system_message(GameData.text(
			IDS_MSG_FMT_MP_USE if uses_mp else IDS_MSG_FMT_SP_USE)
			% - change, HP_LOST_COLOR)
	elif change > 0:
		_system_message(GameData.text(
			IDS_MSG_FMT_MP_RECOVER if uses_mp else IDS_MSG_FMT_SP_RECOVER)
			%change, HP_RECOVER_COLOR)




func _recv_exp_change(reader: PacketReader) -> void :
	var current: = reader.u32()
	var previous: = exp

	exp = current
	_update_state_bar()
	if _debug_skill:
		_write("EXP %d -> %d (%+d)" % [previous, current, int(current) - int(previous)])

	if _level_prev == my_level and current != previous:
		if current > previous:
			_system_message(GameData.text(IDS_MSG_FMT_EXP_GET)
				%(current - previous), EXP_COLOR)
		else:
			_system_message(GameData.text(IDS_MSG_FMT_EXP_LOST)
				%(previous - current), EXP_COLOR)

	_level_prev = my_level




func _recv_notice(reader: PacketReader) -> void :
	var count: = reader.u8()
	var lines: = PackedStringArray()
	for _i in count:
		var line: = reader.text1()
		if line != "":
			lines.append(line)

	if _notice_window == null or count == 0:
		return


	var hud: = _hud_rect()
	_notice_window.position = Vector2(
		hud.end.x - _notice_window.size.x - _hud_right_reserve(), hud.position.y + 10.0)
	_notice_window.open(lines)


func _approach_warp_gate() -> void :
	if _objects == null:
		return




	if _warp_gate_id == 0 and _goto_target != Vector3.ZERO:
		if Vector2(_goto_target.x - _position.x, 
				_goto_target.z - _position.z).length() > 15.0:
			return
		_goto_target = Vector3.ZERO

	var goal: = Vector3.ZERO
	var best_distance: = INF
	var best: Dictionary = {}

	for event in _objects.events:
		if int(event["type"]) != Op.OBJECT_TYPE_WARP_GATE:
			continue

		var center: = KoWorld.to_world((event["aabb"] as AABB).get_center())
		var distance: = Vector2(center.x - _position.x, 
			center.z - _position.z).length()
		if distance < best_distance:
			best_distance = distance
			goal = center
			best = event

	if best.is_empty():
		_write("Bolgede warp kapisi yok.")
		_pending_warp = -1
		return

	_warp_gate_id = int(best["id"])
	_goto_target = Vector3(goal.x, 0.0, goal.z)

	var event_id: = int(best["id"])
	if _shape_event_distance(event_id) > _shape_event_limit(event_id):
		return

	_write("Warp kapisi aciliyor (olay %d)." % int(best["id"]))
	_goto_target = Vector3.ZERO
	send_object_event(int(best["id"]))



func _approach_npc(_delta: float) -> void :


	if _goto_target != Vector3.ZERO and target_id < 0:
		var to_goal: = Vector2(_goto_target.x - _position.x, 
			_goto_target.z - _position.z)
		if to_goal.length() > 15.0:
			return

	if target_id < 0 or not npcs.has(target_id):
		var best: = -1
		var best_distance: = INF

		for id in npcs:
			var entry: Dictionary = npcs[id]
			if entry.get("npc_type", -1) != _pending_npc_type\
			or not entry.has("position"):
				continue

			var position: Vector3 = entry["position"]
			var distance: = Vector2(position.x - _position.x, 
				position.z - _position.z).length()
			if distance < best_distance:
				best_distance = distance
				best = id

		if best < 0:
			return

		target_id = best
		target_name = npcs[best].get("name", "")
		_write("NPC bulundu: %s (tur %d, %.1f m)" % [
			target_name, _pending_npc_type, best_distance])

	var goal: Vector3 = npcs[target_id]["position"]
	if (_ground_position(goal) - _position).length()\
	> _npc_event_limit(target_id) - 0.5:
		return

	_write("NPC ile konusuluyor: " + target_name)
	_interact_with_target()
	_pending_npc_type = -1


func _interact_with_target() -> void :


	if _event_modules.claims_npc(target_id):
		if _event_modules.on_npc_action(target_id):
			send_npc_event(target_id)
		return


	if int(npcs.get(target_id, {}).get("bundle", 0)) > 0:
		send_bundle_open(target_id)
		return



	var avatar: = _avatar_of(target_id)
	if avatar != null and avatar.has_meta("shape_id"):
		_request_object_npc_event(target_id)
		return

	send_npc_event(target_id)






func _npc_event_limit(id: int) -> float:
	var reach: = _event_modules.npc_reach(id)
	if reach >= 0.0:
		return reach
	return (_avatar_radius(_player) + _avatar_radius(_avatar_of(id)))\
	* NPC_EVENT_RANGE_FACTOR



func _npc_event_distance(id: int, avatar: Node3D) -> float:
	var offset: = KoWorld.to_world(avatar.position) - _position
	if _event_modules.claims_npc(id):
		offset.y = 0.0
	return offset.length()






func send_npc_event(id: int) -> void :
	if id < 0 or not npcs.has(id):
		return

	if _own_stall_active():
		return

	var avatar: = _avatar_of(id)
	if avatar == null:
		return
	var distance: = _npc_event_distance(id, avatar)

	if distance > _npc_event_limit(id):
		_system_message(GameData.text(IDS_ERR_REQUEST_NPC_EVENT_SO_FAR))
		return





	if _moving:
		_command_move_stop()
	if avatar is KoCharacter:
		_face_avatar(avatar as KoCharacter, my_id)
	_npc_event_id = id
	var writer: = PacketWriter.new(Op.WIZ_NPC_EVENT)
	writer.i16(id)
	Net.send(writer)

	_event_modules.on_npc_event(id)






var _npc_event_id: = -1

var _pending_shop: Dictionary = {}


func _target_is_live_npc() -> bool:
	return npcs.has(target_id) and not _alive_record(target_id).is_empty()



func _recv_trade_npc(reader: PacketReader) -> void :
	var trade_id: = reader.u32()
	if _npc_event_window == null or not _target_is_live_npc():
		return

	_npc_event_window.open_trade(trade_id)
	if _auto_confirm:
		_on_shop_open()


func _on_shop_open() -> void :
	if _npc_event_window == null or _shop_window == null:
		return




	if _per_trading() or _merchant_locked():
		return
	_npc_event_window.close()
	if (_inventory_window != null and _inventory_window.visible)\
	or _shop_window.visible:
		return
	if _skill_tree_window != null and _skill_tree_window.visible:
		_skill_tree_window.close()
	_shop_window.open_shop(_npc_event_window.trade_id, _npc_event_id, inventory, gold)






	if not _pending_buy.is_empty():
		_shop_test_buy(int(_pending_buy.pop_front()))
		return

	if _auto_confirm and not _shop_window.offers.is_empty():
		var choice: int = _shop_window.offers[0]
		if _auto_equip:
			for offer in _shop_window.offers:
				var entry = GameData.item(int(offer))
				if entry != null and int(entry.get("attach", -1)) >= 5\
				and int(entry.get("attach", -1)) <= 9:
					choice = offer
					break
		_shop_test_buy(int(choice))






func _recv_item_trade(reader: PacketReader) -> void :
	var result: = reader.u8()
	match result:
		Op.ITEM_TRADE_MOVE_OK, Op.ITEM_TRADE_MOVE_FAIL:
			_recv_shop_move_result(result == Op.ITEM_TRADE_MOVE_OK)
			return
		Op.ITEM_TRADE_FAIL, Op.ITEM_TRADE_OK:
			pass
		_:
			return

	var fail_type: = 0
	var money: = 0
	if result == Op.ITEM_TRADE_FAIL:
		fail_type = reader.u8()
	else:
		money = reader.u32()
	if _debug_skill:
		_write("DUKKAN sonuc=%d neden=%d kese=%d" % [result, fail_type, money])

	if _shop_window != null:
		_set_server_wait(false)

	var job: = _pending_shop
	_pending_shop = {}
	if job.is_empty():
		return

	if result == Op.ITEM_TRADE_OK:
		gold = money
	elif job["kind"] == "buy":
		_shop_revert_buy(job)


		match fail_type:
			4:
				_system_message(GameData.text(IDS_ITEM_TOOMANY_OR_HEAVY), ERROR_COLOR)
			3:
				_system_message(GameData.text(IDS_COUNTABLE_ITEM_BUY_NOT_ENOUGH_MONEY), ERROR_COLOR)
	else:
		_shop_revert_sell(job)

		if fail_type == KoNpcSaleRules.RESULT_GOLD_OVER_CAP:
			_system_message(KoNpcSaleRules.over_cap_text(), ERROR_COLOR)

	_update_inventory()
	_update_shop()


	if result == Op.ITEM_TRADE_OK and _auto_equip and job["kind"] == "buy" and int(job["slot"]) < inventory.size():
		_inv_ops_something(KoInventory.AREA_BAG, int(job["slot"]), "", -1)


	if result == Op.ITEM_TRADE_OK and not _pending_buy.is_empty()\
	and _shop_window != null and _shop_window.visible:
		_shop_test_buy(int(_pending_buy.pop_front()))



func _shop_revert_buy(job: Dictionary) -> void :
	var slot_index: int = job["slot"]

	if slot_index == KoMagicBagRules.BUY_ANY_SLOT:
		return
	var count: int = job["count"]
	var slot: Dictionary = inventory[slot_index]
	if GameData.is_stackable(int(job["id"])) and int(slot.get("count", 0)) - count > 0:
		slot["count"] = int(slot.get("count", 0)) - count
	else:
		inventory[slot_index] = _empty_item_slot()




func _shop_revert_sell(job: Dictionary) -> void :
	var slot_index: int = job["slot"]
	if job.has("hidden"):
		var restored: Dictionary = job["hidden"]
		if GameData.is_stackable(int(job["id"])):
			restored["count"] = job["count"]
		inventory[slot_index] = restored
	else:
		var slot: Dictionary = inventory[slot_index]
		slot["count"] = int(slot.get("count", 0)) + int(job["count"])

func _update_shop() -> void :
	if _shop_window != null and _shop_window.visible:
		_shop_window.refresh(inventory, gold)








var _shop_job: Dictionary = {}

var _shop_auto_answer: = false

var _shop_move: Dictionary = {}



func _shop_dest_slot(item_id: int, drop_index: int) -> int:
	if drop_index < 0 or drop_index >= inventory.size():
		return -1
	if GameData.is_stackable(item_id):
		for index in inventory.size():
			if int(inventory[index].get("id", 0)) == item_id:
				return index
	if int(inventory[drop_index].get("id", 0)) == 0:
		return drop_index
	for index in inventory.size():
		if int(inventory[index].get("id", 0)) == 0:
			return index
	return -1



func _shop_buy_slot(item_id: int, drop_index: int, count: int) -> int:
	var slot: = _shop_dest_slot(item_id, drop_index)
	if slot < 0 and _magic_bag_takes(item_id, count):
		return KoMagicBagRules.BUY_ANY_SLOT
	return slot


func _magic_bag_takes(item_id: int, count: int) -> bool:
	return KoMagicBagRules.is_open(magic_bag_until, _magic_bag_now())\
	and KoMagicBagRules.overflow_room(_magic_bag_slots(), item_id, GameData.is_stackable(item_id), count)



func _shop_buy_total(item_id: int, count: int) -> int:
	var total: = GameData.item_buy_price(item_id) * count
	return total + total * _shop_tariff_percent() / 100





func _shop_tariff_percent() -> int:
	const SHOP_TARIFF_BASE: = 10
	if KoNpcTariffRules.charges_tariff_in(KoZoneMirror.source_of(Session.zone_id)):
		return maxi(0, zone_tariff - SHOP_TARIFF_BASE)
	return 0





func _shop_sell_paid(item_id: int, count: int) -> int:
	var basic = GameData.item(item_id)
	var full_price: = basic != null and int(basic.get("sale_type", 0)) == GameData.SALE_TYPE_FULL
	return int(KoNpcSaleRules.price_of_item(item_id, GameData.item_buy_price(item_id), 
		count if GameData.is_stackable(item_id) else 1, full_price, 
		KoPremiumRules.sell_percent(premium_effective_type()), _shop_tariff_percent())["paid"])


func _on_shop_buy_dropped(item_id: int, drop_index: int) -> void :
	if _shop_window == null or not _shop_job.is_empty() or not _pending_shop.is_empty():
		return
	var slot: = _shop_buy_slot(item_id, drop_index, 1)
	if slot < 0:
		return

	_shop_job = {"kind": "buy", "id": item_id, "slot": slot, "count": 1}

	if GameData.is_stackable(item_id) and _countable_edit != null:
		_countable_edit.open_for(_shop_window, KoCountableItemEdit.Caller.TRANSACTION, 
			"TRADE_NPC", false)
		if _shop_auto_answer:
			_countable_edit.set_quantity(1)
			_shop_count_answered(true)
		return
	_shop_ask_buy()




func _on_shop_sell_dropped(slot_index: int) -> void :
	if not _shop_begin_sell(slot_index):
		return
	if GameData.is_stackable(int(_shop_job["id"])) and _countable_edit != null:
		_countable_edit.open_for(_shop_window, KoCountableItemEdit.Caller.TRANSACTION, 
			"TRADE_MY", false)
		_countable_edit.prefill_quantity(int(_shop_job["count"]))
		if _debug_skill:
			_write("DUKKAN adet kutusu acildi yazili=%d" % _countable_edit.quantity())
		return
	_shop_ask_sell()



func _on_shop_sell_all(slot_index: int) -> void :
	if _shop_begin_sell(slot_index):
		_shop_ask_sell()



func _shop_begin_sell(slot_index: int) -> bool:
	if _shop_window == null or not _shop_job.is_empty() or not _pending_shop.is_empty():
		return false
	if slot_index < 0 or slot_index >= inventory.size():
		return false
	var item_id: = int(inventory[slot_index].get("id", 0))
	if item_id <= 0:
		return false


	if KoGiftItemRules.is_item_refused(item_id, KoItemLockRules.Action.NPC_SELL):
		_system_message(GameData.text(KoGiftItemRules.refused_text(item_id)), ERROR_COLOR)
		return false


	if KoPremiumCouponRules.is_coupon(item_id) and KoPremiumCouponRules.is_refused(KoItemLockRules.Action.NPC_SELL):
		_system_message(GameData.text(KoPremiumCouponRules.TEXT_REFUSED), ERROR_COLOR)
		return false

	var coupon_notice: = KoMagicBagRules.refusal_notice(item_id, KoItemLockRules.Action.NPC_SELL)
	if coupon_notice != "":
		_system_message(coupon_notice, ERROR_COLOR)
		return false
	_shop_job = {"kind": "sell", "id": item_id, "slot": slot_index, 
		"count": int(inventory[slot_index].get("count", 0))}
	return true



func _shop_ask_sell() -> void :
	if _shop_sale_refused():
		return
	var item_id: int = _shop_job["id"]
	var message: String = KoNpcSaleRules.sell_count_text(GameData.item_trade_name(item_id), 
		int(_shop_job["count"]), _shop_sell_paid(item_id, int(_shop_job["count"])))\
		if GameData.is_stackable(item_id)\
		else GameData.text(IDS_TRANSACTION_OK_CANCEL_MESSAGE) % GameData.item_trade_name(item_id)
	_shop_window.ask_confirm(message)
	_write("DUKKAN satis onayi: " + message)



func _shop_sale_refused() -> bool:
	var paid: = _shop_sell_paid(int(_shop_job["id"]), int(_shop_job["count"]))
	if KoNpcSaleRules.fits_under_cap(gold, paid):
		return false
	_system_message(KoNpcSaleRules.over_cap_text(), ERROR_COLOR)
	_write("DUKKAN satis reddi (tavan): kese=%d tutar=%d" % [gold, paid])
	_shop_job.clear()
	return true



func _on_shop_move_dropped(from_index: int, to_index: int) -> void :
	if not _shop_job.is_empty() or not _pending_shop.is_empty() or not _shop_move.is_empty():
		return
	if from_index == to_index or from_index < 0 or to_index < 0\
	or from_index >= inventory.size() or to_index >= inventory.size():
		return
	var item_id: = int(inventory[from_index].get("id", 0))
	if item_id <= 0:
		return

	var moved: Dictionary = inventory[from_index]
	inventory[from_index] = inventory[to_index]
	inventory[to_index] = moved
	_shop_move = {"from": from_index, "to": to_index}
	if _shop_window != null:
		_set_server_wait(true)
	_update_inventory()
	_update_shop()


	var writer: = PacketWriter.new(Op.WIZ_ITEM_TRADE)
	writer.u8(Op.N3_SP_TRADE_MOVE)
	writer.u32(item_id)
	writer.u8(from_index)
	writer.u8(to_index)
	Net.send(writer)


func _recv_shop_move_result(success: bool) -> void :
	if _shop_window != null:
		_set_server_wait(false)
	if _shop_move.is_empty():
		return
	if not success:
		var from_index: int = _shop_move["from"]
		var to_index: int = _shop_move["to"]
		var moved: Dictionary = inventory[to_index]
		inventory[to_index] = inventory[from_index]
		inventory[from_index] = moved
		_update_inventory()
		_update_shop()
	_shop_move.clear()


func _shop_count_answered(accepted: bool) -> void :
	if _shop_job.is_empty():
		_countable_edit.close_dialog()
		return
	var item_id: int = _shop_job["id"]
	if not accepted:
		SoundMgr.play_item_sound(item_id)
		_shop_job.clear()
		_countable_edit.close_dialog()
		return

	var count: = _countable_edit.quantity()
	if count <= 0:
		return

	if _shop_job["kind"] == "sell":
		if count > int(_shop_job["count"]):
			return
		_shop_job["count"] = count
		_countable_edit.close_dialog()
		if not _shop_sale_refused():
			_shop_send_job()
		return



	var basic = GameData.item(item_id)
	var small: = basic != null\
	and int(basic.get("contable", 0)) == GameData.UIITEM_TYPE_COUNTABLE_SMALL
	var count_max: = GameData.UIITEM_COUNT_FEW if small else GameData.UIITEM_COUNT_MANY
	if count > count_max:
		_system_message(GameData.text(IDS_SMALL_COUNTABLE_ITEM_BUY_FAIL if small
			else IDS_MANY_COUNTABLE_ITEM_BUY_FAIL), ERROR_COLOR)
		return
	var held: = 0

	var job_slot: = int(_shop_job["slot"])
	var stack: Dictionary = inventory[job_slot] if job_slot >= 0 and job_slot < inventory.size() else {}
	if int(stack.get("id", 0)) == item_id:
		held = int(stack.get("count", 0))
	if held + count > count_max:
		_system_message(GameData.text(IDS_SMALL_COUNTABLE_ITEM_GET_MANY if small
			else IDS_MANY_COUNTABLE_ITEM_GET_MANY), ERROR_COLOR)
		return

	_shop_job["count"] = count
	_countable_edit.close_dialog()
	_shop_ask_buy()


func _shop_ask_buy() -> void :
	var item_id: int = _shop_job["id"]
	var count: int = _shop_job["count"]
	var total: = GameData.format_number(_shop_buy_total(item_id, count))
	var message: String = GameData.text(IDS_TRANSACTION_BUY_COUNT_CONFIRM)\
	%[GameData.item_trade_name(item_id), count, total]\
	if GameData.is_stackable(item_id)\
	else GameData.text(IDS_TRANSACTION_BUY_CONFIRM) % [GameData.item_trade_name(item_id), total]
	_shop_window.ask_confirm(message)
	_write("DUKKAN onay: " + message)
	if _shop_auto_answer:
		_shop_window.child_ui.visible = false
		_shop_window.close_child()
		_on_shop_confirm_answered(true)


func _on_shop_confirm_answered(accepted: bool) -> void :
	if _shop_job.is_empty():
		return
	if not accepted:
		if _shop_job["kind"] == "buy" and GameData.is_stackable(int(_shop_job["id"])):
			SoundMgr.play_item_sound(int(_shop_job["id"]))
		_shop_job.clear()
		return

	if _shop_job["kind"] == "buy":

		var item_id: int = _shop_job["id"]
		var count: int = _shop_job["count"]
		var slot: = _shop_buy_slot(item_id, int(_shop_job["slot"]), count)
		if slot < 0:
			_shop_job.clear()
			return
		if _shop_buy_total(item_id, count) > gold:
			_system_message(GameData.text(IDS_COUNTABLE_ITEM_BUY_NOT_ENOUGH_MONEY), ERROR_COLOR)
			_shop_job.clear()
			return
		_shop_job["slot"] = slot
	_shop_send_job()








func _shop_send_job() -> void :
	if _shop_window == null or _shop_job.is_empty() or not _pending_shop.is_empty():
		_shop_job.clear()
		return
	_pending_shop = _shop_job.duplicate()
	_shop_job.clear()
	_set_server_wait(true)

	var writer: = PacketWriter.new(Op.WIZ_ITEM_TRADE)
	if _pending_shop["kind"] == "buy":


		writer.u8(Op.N3_SP_TRADE_BUY)
		writer.u32(_shop_window.trade_id)
		writer.i16(_shop_window.npc_id)
	else:

		writer.u8(Op.N3_SP_TRADE_SELL)
	writer.u32(int(_pending_shop["id"]))
	writer.u8(int(_pending_shop["slot"]))
	writer.i16(int(_pending_shop["count"]))
	Net.send(writer)

	var slot_index: int = _pending_shop["slot"]

	if slot_index == KoMagicBagRules.BUY_ANY_SLOT:
		_update_shop()
		return
	var item_id: int = _pending_shop["id"]
	var count: int = _pending_shop["count"]
	var slot: Dictionary = inventory[slot_index]
	if _pending_shop["kind"] == "buy":
		if int(slot.get("id", 0)) > 0:
			slot["count"] = int(slot.get("count", 0)) + count
		else:
			var created: = _empty_item_slot()
			created.merge({"id": item_id, "count": count, 
				"durability": GameData.item_max_durability(item_id)}, true)
			inventory[slot_index] = created
		if GameData.is_stackable(item_id):
			SoundMgr.play_item_sound(item_id)
	elif GameData.is_stackable(item_id) and int(slot.get("count", 0)) - count > 0:
		slot["count"] = int(slot.get("count", 0)) - count
	else:
		_pending_shop["hidden"] = slot
		inventory[slot_index] = _empty_item_slot()
	_update_shop()


func _shop_cancel_pending() -> void :
	if _countable_edit != null and _countable_edit.locked\
	and _countable_edit.caller == KoCountableItemEdit.Caller.TRANSACTION:
		_shop_count_answered(false)
	if not _shop_job.is_empty():
		_on_shop_confirm_answered(false)


func _shop_test_buy(item_id: int) -> void :
	_shop_auto_answer = true
	_on_shop_buy_dropped(item_id, 0)
	_shop_auto_answer = false







var merchants: Dictionary = {}


var _stall_batch: KoStaticObjects.ShapeBatch = null


var _buy_stall_batch: KoStaticObjects.ShapeBatch = null




const MERCHANT_SELLING_HINT: = "Your stall is open. Clicking your character or stall, or typing /merchant, only shows the stall window. A/D or the stick sideways turns you in place."





enum MerchantState{NONE, WAIT_OPEN, WAIT_INSERT, SETUP, SELLING, BUYING}
var _merchant_state: = MerchantState.NONE

var _merchant_buy_kind: = false

var _merchant_seller_id: = -1


var _merchant_view_action: = 0.0
var _merchant_view_told: = 0.0

var _merchant_view_opened: = 0.0


var _target_before_left_press: = -1


var _merchant_move_after_close: = false
var _merchant_move_point: = Vector2.ZERO


var _merchant_stick_was_down: = false



func _set_merchant_state(state: MerchantState) -> void :
	_merchant_state = state
	if state == MerchantState.NONE:
		_merchant_buy_kind = false
	if _merchant_window != null:
		_merchant_window.setup_in_progress = state == MerchantState.SETUP


func _merchant_busy() -> bool:
	return _merchant_state != MerchantState.NONE




func _own_stall_active() -> bool:
	return own_stall_state(_merchant_state)

static func own_stall_state(state: MerchantState) -> bool:
	return state in [MerchantState.WAIT_OPEN, MerchantState.WAIT_INSERT, MerchantState.SETUP, 
		MerchantState.SELLING]


func _merchant_locked() -> bool:
	return _merchant_state in [MerchantState.SETUP, MerchantState.WAIT_INSERT, 
		MerchantState.SELLING]





func _world_input_locked() -> bool:
	return _per_trading() or (_merchant_locked() and _merchant_state != MerchantState.SELLING)



static func merchant_key_asks_close(keycode: Key) -> bool:
	return MOVE_KEYS.has(keycode)



static func merchant_stick_asks_close(stick: Vector2) -> bool:
	return absf(stick.y) > absf(stick.x)







func _merchant_locked_input(event: InputEvent) -> void :
	if _merchant_state != MerchantState.SELLING:
		return

	if event is InputEventMouseMotion:
		var motion: = event as InputEventMouseMotion
		if motion.button_mask & MOUSE_BUTTON_MASK_RIGHT:
			_apply_look_drag(motion.relative)
		return

	if event is InputEventMouseButton:
		var button: = event as InputEventMouseButton
		if button.button_index != MOUSE_BUTTON_LEFT or not button.pressed:
			return


		if not _merchant_stall_clicked(button.position) and not button.double_click:
			_merchant_request_close_and_move(button.position)
		return

	if event is InputEventKey and event.pressed and not event.echo\
	and not _is_typing() and not _keyboard_muted():
		var keycode: = (event as InputEventKey).physical_keycode
		if merchant_key_asks_close(keycode):
			_merchant_request_close()

		elif keycode == KEY_I:
			_toggle_window("inventory")



func _merchant_secure_code_begin() -> void :

	if _moving:
		_toggle_move_continuous()

	if _inventory_window != null and _inventory_window.visible:
		_inventory_window.close()
	if _dropped_item_window != null and _dropped_item_window.visible:
		_dropped_item_window.close()
	if _skill_tree_window != null and _skill_tree_window.visible:
		_skill_tree_window.close()


	for window: KoWindow in [_npc_event_window, _quest_menu_window, _quest_talk_window]:
		if window != null and window.visible:
			window.close()




func _merchant_finalize() -> void :
	_set_merchant_state(MerchantState.NONE)
	_merchant_seller_id = -1
	_merchant_move_after_close = false

	_remove_merchant(my_id)

	if _merchant_window != null and _merchant_window.visible:
		_merchant_window.close()
	if _merchant_buy_window != null and _merchant_buy_window.visible:
		_merchant_buy_window.close()


func _on_merchant_buy_window_hidden() -> void :
	if _merchant_state != MerchantState.BUYING:
		return

	send_merchant_trade_cancel()
	_set_merchant_state(MerchantState.NONE)
	_merchant_seller_id = -1



func _on_merchant_sell_window_hidden() -> void :
	if _merchant_state != MerchantState.SETUP\
	and _merchant_state != MerchantState.WAIT_INSERT:
		return

	send_merchant_close()
	_set_merchant_state(MerchantState.NONE)
	_merchant_seller_id = -1





func _merchant_stall_clicked(point: Vector2) -> bool:
	if _merchant_state != MerchantState.SELLING or _merchant_window == null:
		return false

	var on_me: = _is_merchant_stall_at(my_id, point)
	if not on_me:
		var sign: KoMerchantSign = merchants.get(my_id, {}).get("sign")
		on_me = sign != null and sign.visible and not sign.slot_at(_ui.to_layer(point)).is_empty()
	if not on_me and _player != null and _viewpoint != ViewPoint.FIRST_PERSON:
		var ray: = _viewport_to_ray(point)
		on_me = _ray_hits_body(ray[0], ray[1], _player)
	if not on_me:
		return false

	_merchant_show_sell_window()
	return true


func _merchant_show_sell_window() -> void :
	if _merchant_state == MerchantState.SELLING and _merchant_window != null\
	and not _merchant_window.visible:
		_merchant_window.set_ui_visible(true)






func _merchant_request_open() -> void :
	if _merchant_state == MerchantState.SELLING:
		_merchant_show_sell_window()
		return
	if _merchant_kind_window == null or _pending_stall.size() == 2:
		_merchant_request_sell_open()
		return
	if _merchant_busy():
		_system_message(GameData.text(IDS_MERCHANT_OPEN_FAILED), ERROR_COLOR)
		return
	_merchant_kind_window.set_ui_visible(true)


func _on_merchant_kind_chosen(kind: int) -> void :
	if kind == KoMerchantKindWindow.Kind.BUY:
		_merchant_request_buy_open()
	else:
		_merchant_request_sell_open()


func _merchant_request_sell_open() -> void :
	var blocked: = _merchant_busy() or dead or _per_trading()\
	or (_shop_window != null and _shop_window.visible)\
	or (_warehouse_window != null and _warehouse_window.visible)
	if blocked:
		_system_message(GameData.text(IDS_MERCHANT_OPEN_FAILED), ERROR_COLOR)
		return

	if _my_stealth_state != 0:
		_system_message(GameData.text(IDS_MERCHANT_HIDDEN), ERROR_COLOR)
		return

	_set_merchant_state(MerchantState.WAIT_OPEN)
	send_merchant_open()



func _merchant_request_buy_open() -> void :
	var shop_open: = ((_shop_window != null and _shop_window.visible)
		or (_warehouse_window != null and _warehouse_window.visible))
	var refusal: = buy_open_refusal(dead, _per_trading(), shop_open, _merchant_state, _my_stealth_state != 0)
	if refusal != 0:
		_system_message(GameData.text(refusal), ERROR_COLOR)
		return
	_set_merchant_state(MerchantState.WAIT_OPEN)
	_merchant_buy_kind = true
	send_merchant_buy_open()



static func buy_open_refusal(is_dead: bool, trading: bool, shop_open: bool, state: MerchantState, 
		hidden: bool) -> int:
	if is_dead:
		return KoBuyStallRules.TEXT_DEAD
	if trading:
		return KoBuyStallRules.TEXT_TRADING
	if shop_open:
		return KoBuyStallRules.TEXT_CLOSE_SHOP
	if state == MerchantState.SELLING:
		return KoBuyStallRules.TEXT_ALREADY_OPEN
	if state in [MerchantState.WAIT_OPEN, MerchantState.WAIT_INSERT, MerchantState.SETUP]:
		return KoBuyStallRules.TEXT_SETTING_UP
	if state != MerchantState.NONE:
		return KoBuyStallRules.TEXT_OPEN_FAILED
	if hidden:
		return IDS_MERCHANT_HIDDEN
	return 0



func _merchant_request_item_list(seller_id: int) -> void :
	if not users.has(seller_id):
		return

	if not merchants.has(seller_id):
		_system_message(GameData.text(IDS_MERCHANT_NOT_MERCHANT), ERROR_COLOR)
		return

	if _merchant_busy() or _per_trading():
		return

	_merchant_seller_id = seller_id

	if bool(merchants[seller_id].get("buying", false)):
		_merchant_buy_kind = true
		send_merchant_buy_list(seller_id)
		return
	send_merchant_item_list(seller_id)







func _on_merchant_sign_button(button: int, sign: KoMerchantSign) -> void :
	var seller: = merchant_of_sign(merchants, sign)
	if seller < 0 or seller == my_id:
		return
	_write("Tabela dugmesi: %s -> satici %d" % [KoMobileHud.SIGN_BUTTON_TEXT[button], seller])
	match button:
		KoMobileHud.SignButton.OPEN:
			_merchant_request_item_list(seller)
		KoMobileHud.SignButton.WHISPER:
			var seller_name: = str(users.get(seller, {}).get("name", ""))
			if seller_name != "":
				send_chat_target(seller_name)


static func merchant_of_sign(stalls: Dictionary, sign: Object) -> int:
	for id: int in stalls:
		if (stalls[id] as Dictionary).get("sign") == sign:
			return id
	return -1


func _merchant_close_buy_window() -> void :
	if _merchant_state != MerchantState.BUYING:
		return

	send_merchant_trade_cancel()
	_merchant_finalize()



func _note_merchant_view_action() -> void :
	if _merchant_state != MerchantState.BUYING:
		return
	_merchant_view_action = _now()
	if KoStallViewRules.tells_action(_merchant_view_action, _merchant_view_told):
		_merchant_view_told = _merchant_view_action
		send_merchant_view_alive()




func _tick_merchant_view() -> void :
	if _merchant_state != MerchantState.BUYING:
		return
	var now: = _now()
	var notice: = ""
	if KoStallViewRules.too_long(now, _merchant_view_opened, KoStallViewRules.MAX_VIEW_SECONDS):
		notice = KoStallViewRules.MAX_VIEW_NOTICE
	elif KoStallViewRules.idle_out(now, _merchant_view_action, KoStallViewRules.IDLE_SECONDS):
		notice = KoStallViewRules.IDLE_NOTICE
	else:
		return
	_merchant_close_buy_window()
	_system_message(notice, NOTICE_COLOR)


func _merchant_request_close_and_move(point: Vector2) -> void :
	if _merchant_state != MerchantState.SELLING:
		return

	_merchant_request_close()
	_merchant_move_after_close = true
	_merchant_move_point = point



func _merchant_request_close() -> void :
	_merchant_move_after_close = false

	if _merchant_state == MerchantState.SELLING:
		var box: KoMessageBox = _messages.focus_box() if _messages != null else null
		if box != null and box.visible:
			return
		_ask("merchant_close", GameData.text(IDS_MERCHANT_CLOSE_CONFIRM), 
			KoMessageBox.MB_YESNO)
		return

	send_merchant_close()


func _on_merchant_ok() -> void :
	if _merchant_state != MerchantState.SETUP or _merchant_window == null:
		return
	if _merchant_buy_kind:

		if _merchant_window.stall_item_count() <= 0:
			_system_message(GameData.text(KoBuyStallRules.TEXT_NO_ITEMS), ERROR_COLOR)
			return
		if not _merchant_window.buy_list_fits():
			_system_message(KoBuyStallRules.not_enough_gold_text(_merchant_window.listed_total()), ERROR_COLOR)
			return
		send_merchant_buy_insert()
		return
	if _merchant_window.stall_item_count() <= 0:
		_system_message(GameData.text(IDS_MERCHANT_NO_ITEMS), ERROR_COLOR)
		return

	if not KoStallValueRules.fits(gold, _merchant_window.listed_total()):
		_system_message(KoStallValueRules.over_cap_text(KoStallValueRules.allowed_total(gold)), ERROR_COLOR)
		return
	send_merchant_insert()



func _on_merchant_escape() -> void :
	if _merchant_state == MerchantState.SELLING:
		_merchant_window.close()
	else:
		_merchant_request_close()


func _merchant_on_seller_gone(seller_id: int) -> void :
	if _merchant_state != MerchantState.BUYING or _merchant_seller_id != seller_id:
		return

	_system_message(GameData.text(IDS_MERCHANT_STALL_GONE), NOTICE_COLOR)
	_merchant_finalize()


func _recv_merchant(reader: PacketReader) -> void :
	match reader.u8():
		Op.MERCHANT_OPEN:
			_recv_merchant_open(reader)
		Op.MERCHANT_INSERT:
			_recv_merchant_insert(reader)
		Op.MERCHANT_CLOSE:
			_recv_merchant_close(reader)
		Op.MERCHANT_ITEM_LIST:
			_recv_merchant_item_list(reader)
		Op.MERCHANT_ITEM_BUY:
			_recv_merchant_item_buy(reader)
		Op.MERCHANT_ITEM_PURCHASED:
			_recv_merchant_item_purchased(reader)
		Op.MERCHANT_TRADE_CANCEL:
			_recv_merchant_trade_cancel()
		Op.MERCHANT_BUY_OPEN:
			_recv_merchant_buy_open(reader)
		Op.MERCHANT_BUY_INSERT:
			_recv_merchant_buy_insert(reader)
		Op.MERCHANT_BUY_LIST:
			_recv_merchant_buy_list(reader)
		Op.MERCHANT_BUY_SELL:
			_recv_merchant_buy_sell(reader)
		Op.MERCHANT_BUY_SOLD:
			_recv_merchant_buy_sold(reader)


func _recv_merchant_open(reader: PacketReader) -> void :
	var result: = reader.u8()
	if result != Op.MERCHANT_RESULT_SUCCESS or _merchant_window == null:
		_merchant_message(result)
		_merchant_finalize()
		return

	_merchant_secure_code_begin()

	_set_merchant_state(MerchantState.SETUP)
	_merchant_window.open_setup(inventory, gold)


	if _pending_stall.size() == 2:
		var slot_index: = _pending_stall[0]
		var price: = _pending_stall[1]
		_pending_stall.clear()


		if slot_index < 0:
			for index in inventory.size():
				if int(inventory[index].get("id", 0)) > 0:
					slot_index = index
					break

		if slot_index >= 0 and slot_index < inventory.size():
			var slot: Dictionary = inventory[slot_index]
			_merchant_window.offer_for_test(slot_index, 0, 
				maxi(int(slot.get("count", 1)), 1), price)
			_on_merchant_ok()


func _recv_merchant_insert(reader: PacketReader) -> void :
	var result: = reader.u8()
	if result != Op.MERCHANT_RESULT_SUCCESS:


		var failure: = KoStallValueRules.read_insert_failure(reader, result)
		if _merchant_window != null:
			_merchant_window.flag_slot(int(failure["slot"]))
		_merchant_message(result, int(failure["allowed"]))
		if _merchant_state == MerchantState.WAIT_INSERT:
			_set_merchant_state(MerchantState.SETUP)
		return





	_set_merchant_state(MerchantState.SELLING)
	if _merchant_window != null:
		_merchant_window.enter_selling()
		_merchant_window.close()

	_system_message(GameData.text(IDS_MERCHANT_STALL_OPENED), NOTICE_COLOR)
	_system_message(MERCHANT_SELLING_HINT, NOTICE_COLOR)


func _recv_merchant_close(reader: PacketReader) -> void :

	var result: = reader.u8()
	if result != Op.MERCHANT_RESULT_SUCCESS and result != Op.MERCHANT_RESULT_INVALID_STATE:
		return

	var move: = _merchant_move_after_close
	var point: = _merchant_move_point

	var list_done: = (_merchant_buy_kind and _merchant_state == MerchantState.SELLING
		and _merchant_window != null and _merchant_window.stall_item_count() == 0)
	_merchant_finalize()

	_system_message(GameData.text(KoBuyStallRules.TEXT_LIST_DONE if list_done else IDS_MERCHANT_STALL_CLOSED), 
		NOTICE_COLOR)


	if move:
		_on_left_press(point, false)



func _recv_merchant_item_list(reader: PacketReader) -> void :
	var result: = reader.u8()
	if result != Op.MERCHANT_RESULT_SUCCESS or _merchant_buy_window == null:
		_merchant_message(result)
		_merchant_seller_id = -1
		return

	var seller: = reader.i16()
	_merchant_seller_id = seller

	reader.text1()

	var stall: Array = []
	for _i in Op.MAX_MERCH_ITEMS:
		stall.append({
			"id": reader.u32(), 
			"durability": reader.i16(), 
			"count": reader.i16(), 
			"price": reader.i32(), 
		})

	_set_merchant_state(MerchantState.BUYING)

	_merchant_view_action = _now()
	_merchant_view_told = _merchant_view_action
	_merchant_view_opened = _merchant_view_action
	_merchant_buy_window.open_stall(stall, inventory, gold)


	if _pending_merchant_buy >= 0:
		var stall_slot: = _pending_merchant_buy
		_pending_merchant_buy = -1
		var listing: = _merchant_buy_window.listing_at(stall_slot)
		if int(listing.get("id", 0)) > 0:
			send_merchant_item_buy(stall_slot, int(listing["id"]), 
				int(listing.get("count", 1)))


func _recv_merchant_item_buy(reader: PacketReader) -> void :
	var result: = reader.u8()
	if _merchant_buy_window != null:
		_merchant_buy_window.clear_wait()
	if result != Op.MERCHANT_RESULT_SUCCESS:
		_merchant_message(result)
		return

	var stall_slot: = reader.u8()
	var remaining: = reader.i16()

	if _merchant_buy_window != null:
		_merchant_buy_window.apply_purchase(stall_slot, remaining)
		_merchant_buy_window.gold_update(gold)





	_system_message(GameData.text(IDS_MERCHANT_BOUGHT), NOTICE_COLOR)



func _recv_merchant_item_purchased(reader: PacketReader) -> void :
	var stall_slot: = reader.u8()
	var count: = reader.i16()
	var remaining: = reader.i16()
	var buyer: = reader.text1()

	if _merchant_window != null:
		_merchant_window.apply_sale(stall_slot, remaining)

	_system_message(GameData.text(IDS_MERCHANT_ITEM_SOLD)
		%["", count, buyer], NOTICE_COLOR)



func _recv_merchant_in_out(reader: PacketReader) -> void :
	var type: = reader.u8()
	var id: = reader.i16()



	var known: = id == my_id or users.has(id)

	if type == Op.MERCHANT_INOUT_OUT:
		_remove_merchant(id)
		_merchant_on_seller_gone(id)
		return

	var stall: = EntityReader.read_merchant_in(reader)

	stall["merchant_buying"] = type == Op.MERCHANT_INOUT_BUY_IN
	if not known:
		return
	_set_merchant(id, stall)


	if _merchant_auto and not _merchant_requested and id != my_id:
		_merchant_requested = true
		_merchant_request_item_list(id)





func _set_merchant(id: int, advert: Dictionary) -> void :
	var first_sight: = not merchants.has(id)
	var entry: Dictionary = merchants.get(id, {})
	entry["message"] = str(advert["merchant_message"])

	entry["buying"] = bool(advert.get("merchant_buying", false))
	merchant_stall_take_direction(entry, advert)
	if id != my_id:
		var seller: = _built_avatar_of(id) as KoCharacter
		merchant_face_seller(seller, first_sight, entry, advert)

		if seller == null and first_sight and _pending_bodies.has(id):
			entry["face_advert"] = advert
	var items: Array = []
	var prices: Array = []
	for listing in advert["merchant_items"]:
		items.append(int(listing["id"]))
		prices.append(int(listing["price"]))
	entry["sign_items"] = items
	entry["sign_prices"] = prices

	merchants[id] = entry


	if not _pending_bodies.has(id):
		_build_merchant_nodes(entry)
	_refresh_info_line(id)




func _build_merchant_nodes(entry: Dictionary) -> void :


	var shape_name: = merchant_stall_shape(bool(entry.get("buying", false)))
	if entry.has("stall") and str(entry.get("stall_shape", "")) != shape_name:
		_drop_merchant_stall(entry)
	if not entry.has("stall"):
		var stall: = KoStaticObjects.build_shape(shape_name)
		if stall != null:
			add_child(stall)
			entry["stall"] = stall
			entry["stall_shape"] = shape_name
			if _merchant_stalls_batched():
				_merchant_stall_batch(shape_name, true).add(stall)

	if not entry.has("sign"):
		var sign: = KoMerchantSign.create(Session.nation)
		if sign != null:

			sign.visible = false
			_ui.world_layer.add_child(sign)
			entry["sign"] = sign

			sign.button_pressed.connect(_on_merchant_sign_button.bind(sign))

	if entry.has("sign"):
		var sign: KoMerchantSign = entry["sign"]
		sign.set_items(entry["sign_items"], entry["sign_prices"])
		sign.set_buying(bool(entry.get("buying", false)))


func _remove_merchant(id: int) -> void :
	var entry: Dictionary = merchants.get(id, {})
	_drop_merchant_stall(entry)
	if entry.has("sign"):
		(entry["sign"] as Node).queue_free()

	merchants.erase(id)
	_refresh_info_line(id)


static func merchant_stall_shape(buying: bool) -> String:
	return MERCHANT_BUY_STALL_SHAPE if buying else MERCHANT_STALL_SHAPE


func _merchant_stalls_batched() -> bool:
	return Platform.batches_merchant_stalls()



func _merchant_stall_batch(shape_name: String, create: bool = false) -> KoStaticObjects.ShapeBatch:
	if shape_name == MERCHANT_BUY_STALL_SHAPE:
		if _buy_stall_batch == null and create:
			_buy_stall_batch = KoStaticObjects.ShapeBatch.new()
			_buy_stall_batch.name = "BuyShapeBatch"
			add_child(_buy_stall_batch)
		return _buy_stall_batch
	if _stall_batch == null and create:
		_stall_batch = KoStaticObjects.ShapeBatch.new()
		add_child(_stall_batch)
	return _stall_batch


func _drop_merchant_stall(entry: Dictionary) -> void :
	if not entry.has("stall"):
		return
	var batch: = _merchant_stall_batch(str(entry.get("stall_shape", MERCHANT_STALL_SHAPE)))
	if batch != null:
		batch.remove(entry["stall"])
	(entry["stall"] as Node).queue_free()
	entry.erase("stall")
	entry.erase("stall_shape")





func _update_merchants() -> void :


	var button_unit: = 0.0 if _mobile_hud == null else _mobile_hud.sign_button_unit(_ui.design_size())
	for id in merchants:
		var entry: Dictionary = merchants[id]
		var avatar: Node3D = _player if id == my_id else _built_avatar_of(id)


		var sign: KoMerchantSign = entry.get("sign")
		var sign_shown: = sign != null and merchant_sign_follows_name(sign, _nameplates.get(id))

		var unit: = 0.0 if id == my_id else button_unit
		if sign != null and sign.buttons_unit != unit:
			var faces: Array = []
			if unit > 0.0:
				faces = _mobile_hud.sign_button_faces()
			sign.set_buttons(unit, faces)
		if avatar == null:
			continue

		if entry.has("stall"):

			var facing: float = (avatar as KoCharacter).yaw_target()\
			if id != my_id and avatar is KoCharacter else avatar.rotation.y
			merchant_stall_place(entry["stall"], avatar.position, merchant_stall_yaw(entry, facing), 
				_merchant_stall_batch(str(entry.get("stall_shape", MERCHANT_STALL_SHAPE))))

		if sign_shown:


			var height: = _avatar_height(avatar)
			var head: = avatar.position + Vector3(
				0.0, height + height / 10.0, 0.0)


			var key: = sign.get_instance_id()
			var at: Vector2
			if _view_cache.view_changed or _view_cache.changed(key, merchant_sign_inputs(_view_cache.view, head)):
				at = _world_to_design(head)
				_view_cache.set_result(key, at)
			else:
				at = _view_cache.result(key)
			sign.visible = at.x >= 0.0
			if sign.visible:
				sign.place_above(at)









static func merchant_sign_follows_name(sign: CanvasItem, plate: CanvasItem) -> bool:
	sign.visible = plate != null and plate.visible
	return sign.visible



static func merchant_sign_inputs(view: int, head: Vector3) -> Array:
	return [view, head]





static func merchant_stall_yaw(entry: Dictionary, facing: float) -> float:
	if not entry.has("yaw"):
		entry["yaw"] = facing
	return entry["yaw"]


static func merchant_stall_take_direction(entry: Dictionary, advert: Dictionary) -> void :
	if advert.has("merchant_direction"):
		entry["yaw"] = KoWorld.yaw_to_scene(int(advert["merchant_direction"]) / 100.0)







static func merchant_face_seller(seller: KoCharacter, first_sight: bool, entry: Dictionary, 
		advert: Dictionary) -> void :
	if seller != null and first_sight and advert.has("merchant_direction"):
		seller.rotate_to(KoWorld.yaw_to_scene(int(advert["direction"]) / 100.0)
			if advert.has("direction") else entry["yaw"], true)





static func merchant_stall_place(stall: Node3D, seller_position: Vector3, yaw: float, 
		batch: KoStaticObjects.ShapeBatch = null) -> void :
	var world: = KoWorld.to_world(seller_position)\
	+ KoWorld.direction_from_yaw(KoWorld.yaw_to_world(yaw)) * MERCHANT_STALL_DISTANCE
	var at: = KoWorld.to_scene(world)

	var turned: = stall.rotation
	turned.y = yaw
	if stall.position == at and stall.rotation == turned:
		return
	stall.position = at
	stall.rotation.y = yaw
	if batch != null:
		batch.refresh(stall)



func _merchant_message(result: int, allowed: int = -1) -> void :

	if result == Op.MERCHANT_RESULT_VIEWED:
		return
	var resource: int = MERCHANT_RESULT_TEXTS.get(result, 
		IDS_MERCHANT_OPEN_FAILED)
	var message: = GameData.text(resource)

	if resource == IDS_MERCHANT_INVALID_PRICE:
		message = message % GameData.MAX_CURRENCY
	elif resource == KoStallValueRules.TEXT_TOTAL_OVER_CAP:
		message = KoStallValueRules.over_cap_text(allowed if allowed >= 0
			else KoStallValueRules.allowed_total(gold))

	_system_message(message, ERROR_COLOR)


func _recv_merchant_trade_cancel() -> void :
	if _merchant_state != MerchantState.BUYING:
		return

	_merchant_finalize()
	_system_message(GameData.text(IDS_MERCHANT_STALL_GONE), NOTICE_COLOR)




func _buy_merchant_message(sub: int, result: int, slot: int = KoBuyStallRules.NO_SLOT) -> void :
	var total: = _merchant_window.listed_total() if _merchant_window != null else 0
	var text: = KoBuyStallRules.result_text(sub, result, slot, total)
	if text != "":
		_system_message(text, ERROR_COLOR)


func _recv_merchant_buy_open(reader: PacketReader) -> void :
	var result: = reader.u8()
	if result != Op.MERCHANT_RESULT_SUCCESS or _merchant_window == null:
		_buy_merchant_message(Op.MERCHANT_BUY_OPEN, result)
		_merchant_finalize()
		return
	_merchant_secure_code_begin()
	_set_merchant_state(MerchantState.SETUP)
	_merchant_buy_kind = true
	_merchant_window.open_setup(inventory, gold, true)



func _recv_merchant_buy_insert(reader: PacketReader) -> void :
	var result: = reader.u8()
	var slot: = reader.u8() if reader.data.size() > reader.pos else KoBuyStallRules.NO_SLOT
	if result != Op.MERCHANT_RESULT_SUCCESS:
		if _merchant_window != null:
			_merchant_window.flag_slot(slot)
		_buy_merchant_message(Op.MERCHANT_BUY_INSERT, result, slot)
		if _merchant_state == MerchantState.WAIT_INSERT:
			_set_merchant_state(MerchantState.SETUP)
		return
	_set_merchant_state(MerchantState.SELLING)
	if _merchant_window != null:
		_merchant_window.enter_selling()
		_merchant_window.close()
	_system_message(GameData.text(KoBuyStallRules.TEXT_OPENED), NOTICE_COLOR)
	_system_message(MERCHANT_SELLING_HINT, NOTICE_COLOR)


func _recv_merchant_buy_list(reader: PacketReader) -> void :
	var result: = reader.u8()
	if result != Op.MERCHANT_RESULT_SUCCESS or _merchant_buy_window == null:
		_buy_merchant_message(Op.MERCHANT_BUY_LIST, result)
		_merchant_seller_id = -1
		if _merchant_state == MerchantState.NONE:
			_merchant_buy_kind = false
		return
	var owner_id: = reader.i16()
	_merchant_seller_id = owner_id
	var wanted: Array = []
	for _i in Op.MAX_MERCH_ITEMS:
		var item_id: = reader.u32()
		var count: = reader.u16()
		var price: = reader.u32()
		wanted.append({} if item_id <= 0 or count <= 0 else {"id": item_id, "count": count, "price": price})
	_set_merchant_state(MerchantState.BUYING)
	_merchant_buy_kind = true

	_merchant_view_action = _now()
	_merchant_view_told = _merchant_view_action
	_merchant_view_opened = _merchant_view_action
	_merchant_buy_window.open_stall(wanted, inventory, gold, true)



func _recv_merchant_buy_sell(reader: PacketReader) -> void :
	var result: = reader.u8()
	if result != Op.MERCHANT_RESULT_SUCCESS:
		if _merchant_buy_window != null:
			_merchant_buy_window.clear_wait()
		_buy_merchant_message(Op.MERCHANT_BUY_SELL, result)
		return
	var slot: = reader.u8()
	var remaining: = reader.u16()
	if _merchant_buy_window != null:
		_merchant_buy_window.apply_sale_to_buyer(slot, remaining)
		_merchant_buy_window.gold_update(gold)


func _recv_merchant_buy_sold(reader: PacketReader) -> void :
	var slot: = reader.u8()
	var item_id: = reader.u32()
	var count: = reader.u16()
	var remaining: = reader.u16()
	var paid: = reader.u32()
	var seller: = reader.text1()
	if _merchant_window != null:
		_merchant_window.apply_sale(slot, remaining)
	_system_message(GameData.text(KoBuyStallRules.TEXT_SOLD_TO_ME) % [seller, GameData.item_trade_name(item_id), count, 
		GameData.format_number(paid)], NOTICE_COLOR)


func send_merchant_buy_open() -> void :
	var writer: = PacketWriter.new(Op.WIZ_MERCHANT)
	writer.u8(Op.MERCHANT_BUY_OPEN)
	Net.send(writer)



func send_merchant_buy_insert() -> void :
	if _merchant_window == null:
		return
	var rows: Array = []
	for index in Op.MAX_MERCH_ITEMS:
		var row = _merchant_window.listings[index]
		if row != null and int(row.get("id", 0)) > 0:
			rows.append([index, row])
	if rows.is_empty():
		return
	_set_merchant_state(MerchantState.WAIT_INSERT)
	_send_rotate()
	Net.send(buy_insert_packet(rows))


static func buy_insert_packet(rows: Array) -> PacketWriter:
	var writer: = PacketWriter.new(Op.WIZ_MERCHANT)
	writer.u8(Op.MERCHANT_BUY_INSERT)
	writer.u8(rows.size())
	for entry: Array in rows:
		var row: Dictionary = entry[1]
		writer.u8(int(entry[0]))
		writer.u32(int(row.get("id", 0)))
		writer.u16(int(row.get("count", 1)))
		writer.u32(int(row.get("price", 0)))
	return writer


func send_merchant_buy_list(owner_id: int) -> void :
	var writer: = PacketWriter.new(Op.WIZ_MERCHANT)
	writer.u8(Op.MERCHANT_BUY_LIST)
	writer.i16(owner_id)
	Net.send(writer)


func send_merchant_buy_sell(stall_slot: int, item_id: int, inv_pos: int, count: int) -> void :
	Net.send(buy_sell_packet(_merchant_seller_id, stall_slot, item_id, inv_pos, count))
	_merchant_view_told = _now()


static func buy_sell_packet(owner_id: int, stall_slot: int, item_id: int, inv_pos: int, count: int) -> PacketWriter:
	var writer: = PacketWriter.new(Op.WIZ_MERCHANT)
	writer.u8(Op.MERCHANT_BUY_SELL)
	writer.i16(owner_id)
	writer.u8(stall_slot)
	writer.u32(item_id)
	writer.u8(inv_pos)
	writer.u16(count)
	return writer


func send_merchant_open() -> void :
	var writer: = PacketWriter.new(Op.WIZ_MERCHANT)
	writer.u8(Op.MERCHANT_OPEN)
	Net.send(writer)


func send_merchant_close() -> void :
	var writer: = PacketWriter.new(Op.WIZ_MERCHANT)
	writer.u8(Op.MERCHANT_CLOSE)
	Net.send(writer)




func send_merchant_insert() -> void :
	if _merchant_window == null:
		return

	var listed: Array = []
	for index in Op.MAX_MERCH_ITEMS:
		var listing = _merchant_window.listings[index]
		if listing != null and int(listing.get("id", 0)) > 0:
			listed.append([index, listing])

	if listed.is_empty():
		return


	_set_merchant_state(MerchantState.WAIT_INSERT)



	_send_rotate()

	var writer: = PacketWriter.new(Op.WIZ_MERCHANT)
	writer.u8(Op.MERCHANT_INSERT)
	writer.text1(_merchant_window.message())
	writer.u8(listed.size())

	for entry in listed:
		var listing: Dictionary = entry[1]
		writer.u8(entry[0])
		writer.u8(int(listing.get("slot", 0)))
		writer.u32(int(listing.get("id", 0)))
		writer.i16(int(listing.get("count", 1)))
		writer.u32(int(listing.get("price", 0)))

	Net.send(writer)


func send_merchant_item_list(seller_id: int) -> void :
	var writer: = PacketWriter.new(Op.WIZ_MERCHANT)
	writer.u8(Op.MERCHANT_ITEM_LIST)
	writer.i16(seller_id)
	Net.send(writer)




func _update_trade_gold() -> void :
	if _merchant_buy_window != null and _merchant_buy_window.visible:
		_merchant_buy_window.gold_update(gold)
	if _merchant_window != null:
		_merchant_window.gold_update(gold)
	if _trade_window != null and _trade_window.visible:
		_trade_window.gold_update(gold)



func send_merchant_item_buy(stall_slot: int, item_id: int, count: int) -> void :
	if _merchant_buy_window == null:
		return

	var writer: = PacketWriter.new(Op.WIZ_MERCHANT)
	writer.u8(Op.MERCHANT_ITEM_BUY)
	writer.i16(_merchant_seller_id)
	writer.u8(stall_slot)
	writer.u32(item_id)
	writer.i16(count)
	Net.send(writer)

	_merchant_view_told = _now()


func send_merchant_view_alive() -> void :
	var writer: = PacketWriter.new(Op.WIZ_MERCHANT)
	writer.u8(Op.MERCHANT_VIEW_ALIVE)
	writer.i16(_merchant_seller_id)
	Net.send(writer)


func send_merchant_trade_cancel() -> void :
	var writer: = PacketWriter.new(Op.WIZ_MERCHANT)
	writer.u8(Op.MERCHANT_TRADE_CANCEL)
	Net.send(writer)







func _recv_quest(reader: PacketReader) -> void :
	match reader.u8():
		Op.QUEST_LIST:
			_recv_quest_list(reader)
		Op.QUEST_UPDATE:
			_recv_quest_update(reader)


func _recv_quest_list(reader: PacketReader) -> void :
	var count: = reader.u8()
	var list: Dictionary = {}

	for _i in count:
		var quest_id: = reader.u16()
		list[quest_id] = reader.u8()

	if _various_frame == null or _various_frame.quest_page == null:
		return

	_various_frame.quest_page.set_quests(list)


	if _auto_confirm and not list.is_empty():
		var first: int = list.keys().min()
		_on_quest_opened(first, int(list[first]))



func _recv_quest_update(reader: PacketReader) -> void :
	var quest_id: = reader.u16()
	var state: = reader.u8()

	if _various_frame != null and _various_frame.quest_page != null:
		_various_frame.quest_page.update_quest(quest_id, state)

	var quest: = GameData.quest_content(quest_id)
	var quest_name: String = str(quest.get("name", quest_id))

	if state == Op.QUEST_STATE_IN_PROGRESS:
		_system_message("You have started quest: " + quest_name)
	elif state == Op.QUEST_STATE_COMPLETE:
		_system_message("You have completed quest: " + quest_name)



func _recv_select_msg(reader: PacketReader) -> void :

	if _own_stall_active():
		return
	var npc_id: = reader.i16()
	var entry: Dictionary = npcs.get(npc_id, {})
	if entry.is_empty():
		return

	var title_id: = reader.u32()
	if not GameData.quests.get("talk", {}).has(str(title_id)):
		return


	var menu_ids: Array = []
	for _i in Op.MAX_STRING_MENU:
		var menu_id: = reader.u32()
		menu_ids.append(menu_id - 4294967296 if menu_id >= 2147483648 else menu_id)

	if _quest_menu_window == null:
		return

	_quest_menu_window.open_menu(str(entry.get("name", "")), title_id, menu_ids)


	if _pending_menu_choices.is_empty():
		return

	var choice: int = _pending_menu_choices.pop_front()
	if choice < menu_ids.size():
		_quest_menu_window.close()
		send_select_menu(choice)



func _recv_npc_say(reader: PacketReader) -> void :
	if _own_stall_active():
		return
	reader.u32()
	reader.u32()

	var talk_ids: Array = []
	for _i in Op.MAX_STRING_TALK:
		talk_ids.append(reader.u32())

	if _quest_talk_window != null:
		_quest_talk_window.open_talk(talk_ids)


func _on_quest_page_shown(page: KoQuestPage) -> void :
	if page.visible and page.is_visible_in_tree():
		send_quest_list()


func _on_quest_opened(quest_id: int, state: int) -> void :
	if _quest_content_window != null:
		_quest_content_window.open_quest(quest_id, state)



func send_quest_list() -> void :
	if _quest_list_timer > 0.0:
		return

	_quest_list_timer = QUEST_LIST_INTERVAL
	var writer: = PacketWriter.new(Op.WIZ_QUEST)
	writer.u8(Op.QUEST_LIST)
	Net.send(writer)



func send_select_menu(index: int) -> void :
	if _own_stall_active():
		if _quest_menu_window != null and _quest_menu_window.visible:
			_quest_menu_window.close()
		return
	var writer: = PacketWriter.new(Op.WIZ_SELECT_MSG)
	writer.u8(index)
	Net.send(writer)






func _recv_knights(reader: PacketReader) -> void :
	var sub: = reader.u8()
	match sub:
		Op.N3_SP_KNIGHTS_CREATE:
			_recv_knights_create(reader)
		Op.N3_SP_KNIGHTS_JOIN:
			_recv_knights_join(reader)
		Op.N3_SP_KNIGHTS_WITHDRAW:
			_recv_knights_withdraw(reader)
		Op.N3_SP_KNIGHTS_MEMBER_REMOVE:
			_recv_knights_leave(reader)
		Op.N3_SP_KNIGHTS_DESTROY:
			_recv_knights_destroy(reader)
		Op.N3_SP_KNIGHTS_MEMBER_INFO_ALL:
			_recv_knights_members(reader)
		Op.N3_SP_KNIGHTS_APPOINT_VICECHIEF:
			_recv_knights_appoint(reader)
		Op.N3_SP_KNIGHTS_HANDOVER_LIST:
			_recv_knights_handover_list(reader)
		Op.N3_SP_KNIGHTS_APPOINT_CHIEF:
			_recv_knights_handover(reader)
		Op.N3_SP_KNIGHTS_GRADE_CHANGE_ALL:
			_recv_knights_grade_all(reader)
		Op.N3_SP_KNIGHTS_DUTY_CHANGE:
			_recv_knights_duty(reader)
		Op.N3_SP_KNIGHTS_JOIN_REQ:
			_recv_knights_join_req(reader)
		Op.N3_SP_KNIGHTS_UPDATE:
			_recv_knights_cape(reader)
		Op.N3_SP_KNIGHTS_MARK_VERSION_REQ:
			_recv_knights_mark_version_req(reader)
		Op.N3_SP_KNIGHTS_MARK_REGISTER:
			_recv_knights_mark_register(reader)
		Op.N3_SP_KNIGHTS_MARK_REQ:
			_recv_knights_mark(reader)
		Op.N3_SP_KNIGHTS_MARK_VERSION_NOTIFY:
			_recv_knights_mark_version_notify(reader)
		Op.N3_SP_KNIGHTS_ALLY_CREATE, Op.N3_SP_KNIGHTS_ALLY_REQ, \
		Op.N3_SP_KNIGHTS_ALLY_INSERT, Op.N3_SP_KNIGHTS_ALLY_REMOVE, \
		Op.N3_SP_KNIGHTS_ALLY_PUNISH, Op.N3_SP_KNIGHTS_ALLY_DESTROY:
			_recv_knights_ally(sub, reader)








const IDS_CLAN_SYMBOL_CONFIRM: = 7617


func _clan_symbol_result_message(result: int) -> String:
	var message: = GameData.text(KoClanSymbolRules.result_text(result))
	if result == KoClanSymbolRules.Result.NO_GOLD:
		message = message % KoClanSymbolRules.COST
	return message


func send_knights_mark_version_req() -> void :
	var writer: = PacketWriter.new(Op.WIZ_KNIGHTS_PROCESS)
	writer.u8(Op.N3_SP_KNIGHTS_MARK_VERSION_REQ)
	Net.send(writer)


func _recv_knights_mark_version_req(reader: PacketReader) -> void :
	if reader.data.size() - reader.pos < 2:
		return

	var result: = reader.i16()
	if result != KoClanSymbolRules.Result.OK:
		_ask("", _clan_symbol_result_message(result), KoMessageBox.MB_OK)
		return

	if _clan_symbol_register != null:
		_clan_symbol_register.set_ui_visible(true)



func _on_clan_symbol_preview_requested() -> void :
	if _pending_clan_symbol_file == "":
		Platform.pick_clan_symbol_file()
		return

	var file: = FileAccess.open(_pending_clan_symbol_file, FileAccess.READ)
	if file == null:
		_on_clan_symbol_file_picked(PackedByteArray(), KoClanSymbolRules.FileError.NOT_IMAGE)
	elif file.get_length() > KoClanSymbolRules.MAX_FILE_BYTES:
		_on_clan_symbol_file_picked(PackedByteArray(), KoClanSymbolRules.FileError.TOO_BIG)
	else:
		_on_clan_symbol_file_picked(file.get_buffer(file.get_length()), KoClanSymbolRules.FileError.NONE)




func _on_clan_symbol_file_picked(bytes: PackedByteArray, error: int) -> void :
	if _clan_symbol_register == null or not _clan_symbol_register.visible:
		return

	var file_error: = error as KoClanSymbolRules.FileError
	var image: = PackedByteArray()
	if file_error == KoClanSymbolRules.FileError.NONE:
		file_error = KoClanSymbolRules.check_file(bytes)
	if file_error == KoClanSymbolRules.FileError.NONE:
		image = KoClanSymbolRegister.symbol_from_file(bytes)
		if image.is_empty():
			file_error = KoClanSymbolRules.FileError.NOT_IMAGE
	if file_error != KoClanSymbolRules.FileError.NONE:
		_ask("", GameData.text(KoClanSymbolRules.file_error_text(file_error)), KoMessageBox.MB_OK)
		return

	_clan_symbol_register.close()
	if _clan_symbol_preview != null:
		_clan_symbol_preview.open_with(image)


func _on_clan_symbol_apply(image: PackedByteArray) -> void :
	_pending_clan_symbol = image
	_ask("clan_symbol_register", GameData.text(IDS_CLAN_SYMBOL_CONFIRM), KoMessageBox.MB_YESNO)


func _clan_symbol_register_confirmed() -> void :
	var image: = _pending_clan_symbol
	_pending_clan_symbol = PackedByteArray()
	if _clan_symbol_preview != null and _clan_symbol_preview.visible:
		_clan_symbol_preview.close()

	if gold < KoClanSymbolRules.COST:
		_ask("", _clan_symbol_result_message(KoClanSymbolRules.Result.NO_GOLD), KoMessageBox.MB_OK)
		return
	send_knights_mark_register(image)


func send_knights_mark_register(image: PackedByteArray) -> void :
	if image.size() != KoClanSymbolRules.IMAGE_BYTES:
		return

	var writer: = PacketWriter.new(Op.WIZ_KNIGHTS_PROCESS)
	writer.u8(Op.N3_SP_KNIGHTS_MARK_REGISTER)
	writer.u16(image.size())
	writer.raw(image)
	Net.send(writer)


func _recv_knights_mark_register(reader: PacketReader) -> void :
	if reader.data.size() - reader.pos < 2:
		return
	_ask("", _clan_symbol_result_message(reader.u16()), KoMessageBox.MB_OK)


func _send_knights_mark_req(clan_id: int) -> void :
	var writer: = PacketWriter.new(Op.WIZ_KNIGHTS_PROCESS)
	writer.u8(Op.N3_SP_KNIGHTS_MARK_REQ)
	writer.u16(clan_id)
	Net.send(writer)




func _recv_knights_mark(reader: PacketReader) -> void :
	if reader.data.size() - reader.pos < 10 + KoClanSymbolRules.IMAGE_BYTES:
		return

	var ok: = reader.u16()
	reader.u16()
	var clan_id: = reader.u16()
	var version: = reader.u16()
	var length: = reader.u16()
	if ok != 1 or length != KoClanSymbolRules.IMAGE_BYTES:
		return
	_clan_symbols.answer(clan_id, version, reader.bytes(length))


func _recv_knights_mark_version_notify(reader: PacketReader) -> void :
	if reader.data.size() - reader.pos < 4:
		return

	var clan_id: = reader.i16()
	_clan_symbols.told(clan_id, reader.u16())



func _tick_clan_symbols() -> void :
	if not in_world:
		return

	var wanted: Dictionary = {}
	if _player != null:
		wanted[knights_id] = true
	if _various_frame != null and _various_frame.knights_page != null\
	and _various_frame.knights_page.is_visible_in_tree():
		wanted[knights_id] = true
	for id: int in users:
		wanted[int(users[id].get("knights", 0))] = true
	_clan_symbols.tick(_now(), wanted.keys())


func _on_clan_symbol_changed(clan_id: int) -> void :
	for id: int in users:
		if int(users[id].get("knights", 0)) == clan_id:
			_apply_cape_symbol(_built_avatar_of(id), clan_id)
	if clan_id == knights_id:
		_apply_own_clan_symbol()


func _apply_own_clan_symbol() -> void :
	var texture: = _clan_symbols.texture_of(knights_id)
	_apply_cape_symbol(_player, knights_id)
	if _inventory_model != null:
		_inventory_model.set_cape_symbol(texture)
	if _various_frame != null and _various_frame.knights_page != null:
		_various_frame.knights_page.update_symbol(texture)




func _apply_cape_symbol(avatar: Node3D, clan_id: int) -> void :
	if avatar is KoCharacter:
		(avatar as KoCharacter).set_cape_symbol(_clan_symbols.texture_of(clan_id))


func _on_clan_requested() -> void :
	if my_level < CLAN_LEVEL_LIMIT:
		_ask("", GameData.text(IDS_CLAN_DENY_LOWLEVEL), KoMessageBox.MB_OK)
		return

	if gold < CLAN_COST:
		_ask("", GameData.text(IDS_CLAN_DENY_LOWGOLD) % CLAN_COST, 
			KoMessageBox.MB_OK)
		return

	if knights_id != 0:
		_ask("", GameData.text(IDS_CLAN_DENY_ALREADYJOINED), KoMessageBox.MB_OK)
		return

	if _clan_name_window != null:
		_clan_name_window.open(GameData.text(IDS_CLAN_INPUT_NAME))


func _on_clan_name_entered(clan_name: String) -> void :
	if _debug_skill:
		_write("KLAN adi girildi: %s" % clan_name)



	if not KoNameRules.is_new_name(clan_name):
		_knights_create_failed(Op.N3_SP_KNIGHTS_CREATE_FAIL_DUPLICATEDNAME)
		return
	_pending_clan_name = clan_name
	_ask("clan_create", GameData.text(IDS_CLAN_WARNING_COST) % CLAN_COST, 
		KoMessageBox.MB_YESNO)


func send_knights_create(clan_name: String) -> void :
	if clan_name.is_empty():
		return

	var writer: = PacketWriter.new(Op.WIZ_KNIGHTS_PROCESS)
	writer.u8(Op.N3_SP_KNIGHTS_CREATE)
	writer.text2(clan_name)
	Net.send(writer)


func _knights_create_failed(reason: int) -> void :

	if reason == Op.N3_SP_KNIGHTS_CREATE_FAIL_DUPLICATEDNAME:
		if _clan_name_window != null:
			_clan_name_window.open(GameData.text(IDS_CLAN_REINPUT_NAME))
		return


	if not CLAN_CREATE_FAIL_TEXTS.has(reason):
		return
	_inn_message(int(CLAN_CREATE_FAIL_TEXTS[reason]))



func _inn_message(text_id: int) -> void :
	var message: = GameData.text(text_id)
	if text_id == IDS_CLAN_DENY_LOWGOLD:
		message = message % CLAN_COST
	_ask("", message, KoMessageBox.MB_OK)



func _recv_knights_create(reader: PacketReader) -> void :
	var result: = reader.u8()
	if result != Op.N3_SP_KNIGHTS_CREATE_SUCCESS:
		_knights_create_failed(result)
		return

	var owner: = reader.i16()
	var id: = reader.i16()
	var clan_name: = reader.text2()
	var grade: = reader.u8()
	var ranking: = reader.u8()
	var clan_gold: = reader.u32()



	if owner != my_id:
		_set_user_knights(owner, id, clan_name, grade, ranking, Op.KNIGHTS_DUTY_CHIEF)
		return


	_inn_message(IDS_CLAN_MAKE_SUCCESS)
	gold = clan_gold
	_update_trade_gold()
	_update_inventory()
	knights_duty = Op.KNIGHTS_DUTY_CHIEF
	_knights_info_set(id, clan_name, grade, ranking)
	_update_knights_info()
	_knights_page_refresh()




func _recv_knights_join(reader: PacketReader) -> void :
	var result: = reader.u8()
	if result != Op.N3_SP_KNIGHTS_COMMON_SUCCESS:
		if result == Op.N3_SP_KNIGHTS_COMMON_FAIL_REJECT:
			_system_message(GameData.text(IDS_CLAN_JOIN_REJECT), NOTICE_COLOR)
		else:
			_output_knights_failure(result, reader)
		return

	var member: = reader.i16()
	var id: = reader.i16()
	var duty: = reader.u8()
	var clan_name: = reader.text2()
	var grade: = reader.u8()
	var ranking: = reader.u8()


	if member != my_id:
		_set_user_knights(member, id, clan_name, grade, ranking, duty)
		return

	knights_duty = duty
	_knights_info_set(id, clan_name, grade, ranking)
	_update_knights_info()
	_system_message(GameData.text(IDS_CLAN_JOIN_SUCCESS), NOTICE_COLOR)
	_knights_page_refresh()




func _recv_knights_withdraw(reader: PacketReader) -> void :
	var result: = reader.u8()
	match result:
		Op.N3_SP_KNIGHTS_COMMON_SUCCESS:
			pass
		Op.N3_SP_KNIGHTS_COMMON_FAIL_NONE_USER, Op.N3_SP_KNIGHTS_COMMON_FAIL_DEAD_USER, \
		Op.N3_SP_KNIGHTS_COMMON_FAIL_ENEMY_USER, Op.N3_SP_KNIGHTS_COMMON_FAIL_OTHER_CLAN_USER, \
		Op.N3_SP_KNIGHTS_COMMON_FAIL_INVALIDRIGHT, Op.N3_SP_KNIGHTS_COMMON_FAIL_NONE_CLAN, \
		Op.N3_SP_KNIGHTS_COMMON_FAIL_FULL, Op.N3_SP_KNIGHTS_COMMON_FAIL_ME, \
		Op.N3_SP_KNIGHTS_COMMON_FAIL_NOT_JOINED:
			_system_message(GameData.text(IDS_CLAN_WITHDRAW_FAIL), NOTICE_COLOR)
			return
		Op.N3_SP_KNIGHTS_COMMON_FAIL_BATTLEZONE:
			_system_message(GameData.text(IDS_CLAN_COMMON_FAIL_BATTLEZONE), NOTICE_COLOR)
			return
		_:
			return

	var member: = reader.i16()
	var id: = reader.i16()
	var duty: = reader.u8()


	if member != my_id:
		_set_user_knights(member, id, "", 0, 0, duty)
		return

	knights_id = id
	knights_duty = duty
	_update_knights_info()
	_knights_info_set(id, "", 0, 0)
	_system_message(GameData.text(IDS_CLAN_WITHDRAW_SUCCESS), NOTICE_COLOR)
	_knights_page_refresh()




func _recv_knights_leave(reader: PacketReader) -> void :
	var result: = reader.u8()
	if result != Op.N3_SP_KNIGHTS_COMMON_SUCCESS:
		_output_knights_failure(result, reader)
		return

	var member: = reader.i16()
	var id: = reader.i16()
	var duty: = reader.u8()
	var clan_name: = reader.text2()
	var grade: = reader.u8()
	var ranking: = reader.u8()

	if member != my_id:
		_set_user_knights(member, id, "", 0, 0, duty)
		return

	knights_duty = duty
	_knights_info_set(id, clan_name, grade, ranking)
	_update_knights_info()
	_system_message(GameData.text(IDS_CLAN_JOIN_SUCCESS), NOTICE_COLOR)
	_knights_page_refresh()



func _recv_knights_destroy(reader: PacketReader) -> void :
	if reader.u8() == Op.N3_SP_KNIGHTS_COMMON_SUCCESS:
		_system_message(GameData.text(IDS_CLAN_WITHDRAW_SUCCESS), NOTICE_COLOR)

	knights_duty = Op.KNIGHTS_DUTY_UNKNOWN
	_knights_info_set(0, "", 0, 0)
	_update_knights_info()




func _recv_knights_members(reader: PacketReader) -> void :
	if reader.u8() != Op.N3_SP_KNIGHTS_COMMON_SUCCESS:
		return

	reader.i16()
	var online: = reader.i16()
	var total: = reader.i16()
	var count: = reader.i16()

	var list: Array = []
	for _i in count:
		list.append({
			"name": reader.text2(), 
			"duty": reader.u8(), 
			"level": reader.u8(), 
			"class": reader.i16(), 
			"connected": reader.u8(), 
		})

	if _various_frame != null and _various_frame.knights_page != null:
		_various_frame.knights_page.update_members(list, online, total)


func _recv_knights_duty(reader: PacketReader) -> void :
	if reader.u8() != Op.N3_SP_KNIGHTS_COMMON_SUCCESS:
		return

	var member: = reader.i16()
	var id: = reader.i16()
	var duty: = reader.u8()
	if member == my_id:
		knights_id = id
		knights_duty = duty
		_clan_symbols.seen(knights_id)
		_update_knights_info()
		if knights_id == 0:
			_knights_info_set(0, "", 0, 0)
	elif id == 0:


		_set_user_knights(member, 0, "", 0, 0, duty)
	elif users.has(member):

		users[member]["fame"] = duty
		_refresh_chief_mark(member)





func _recv_knights_appoint(reader: PacketReader) -> void :
	var result: = reader.u8()
	if result != Op.N3_SP_KNIGHTS_COMMON_SUCCESS:
		_output_knights_failure(result, reader)
		return

	knights_id = reader.i16()
	knights_duty = reader.u8()
	_clan_symbols.seen(knights_id)
	_update_knights_info()
	_system_message(GameData.text(IDS_CLAN_JOIN_SUCCESS), NOTICE_COLOR)
	_knights_page_refresh()






func _recv_knights_grade_all(reader: PacketReader) -> void :
	var count: = reader.i16()
	if count <= 0:
		return

	var grades: Dictionary = {}
	for _index in count:
		var clan: = reader.i16()
		var grade: = reader.u8()
		var ranking: = reader.u8()
		grades[clan] = [grade, ranking]

	for id: int in users:
		var clan: = int(users[id].get("knights", 0))
		if clan <= 0 or not grades.has(clan):
			continue

		users[id]["knights_grade"] = grades[clan][0]
		users[id]["knights_ranking"] = grades[clan][1]
		_clan_symbols.seen(clan)


		var avatar: Node3D = _user_avatars.get(id)
		if avatar is KoCharacter:
			_apply_clan_look(avatar as KoCharacter, clan, 
				grades[clan][0], grades[clan][1])



	if knights_id > 0 and grades.has(knights_id):
		_knights_info_set(knights_id, knights_name, 
			grades[knights_id][0], grades[knights_id][1])
		_update_knights_info()



func _recv_knights_join_req(reader: PacketReader) -> void :
	if reader.u8() != Op.N3_SP_KNIGHTS_COMMON_SUCCESS:
		return

	_knights_invite_from = reader.i16()
	_knights_invite_clan = reader.i16()
	var clan_name: = reader.text2()

	_ask("clan", GameData.text(IDS_CLAN_JOIN_REQ) % clan_name, 
		KoMessageBox.MB_YESNO)







func _set_user_knights(id: int, clan_id: int, clan_name: String, 
		grade: int, ranking: int, duty: int) -> void :
	if id == my_id or not users.has(id):
		return

	var entry: Dictionary = users[id]
	entry["knights"] = clan_id

	entry["fame"] = duty
	entry["knights_name"] = clan_name
	entry["knights_grade"] = grade
	entry["knights_ranking"] = ranking


	if clan_id <= 0:
		entry["alliance"] = 0
		entry["cape"] = -1
		var cape_owner: = _avatar_of(id)
		if cape_owner is KoCharacter:
			_reapply_cape(cape_owner as KoCharacter, int(entry.get("race", 0)), -1)


	_clan_symbols.seen(clan_id)
	if _nameplates.has(id):
		var plate: = _nameplates[id] as KoNameplate
		plate.set_clan(clan_name, id == my_id)
		plate.set_chief(_is_clan_chief(id))

	var avatar: Node3D = _user_avatars.get(id)
	_apply_cape_symbol(avatar, clan_id)
	if avatar is KoCharacter:
		_apply_clan_look(avatar as KoCharacter, clan_id, grade, ranking)




func _knights_info_set(id: int, clan_name: String, grade: int, rank: int) -> void :
	knights_id = id
	knights_name = clan_name
	knights_grade = grade
	knights_rank = rank
	_clan_symbols.seen(id)
	if id <= 0:
		alliance_id = 0
		my_cape = -1
		if _player is KoCharacter:
			_reapply_cape(_player as KoCharacter, my_race, -1)
	_refresh_own_nameplate()
	_apply_own_clan_symbol()
	if _player is KoCharacter:
		_apply_clan_look(_player as KoCharacter, knights_id, knights_grade, knights_rank)

	if _inventory_model != null:
		_inventory_model.edit( func(character: KoCharacter) -> void :
			character.attach_clan_addon(my_race, 0 if knights_id <= 0 else knights_grade))
	_my_plug_set(0)



func _update_knights_info() -> void :
	if _various_frame == null or _various_frame.knights_page == null:
		return
	var page: = _various_frame.knights_page
	page.update_name(knights_name)
	page.update_duty(knights_duty)
	page.update_grade(knights_grade)
	_apply_own_clan_symbol()



func _knights_page_refresh() -> void :
	if _various_frame == null or _various_frame.knights_page == null:
		return
	var page: = _various_frame.knights_page
	if page.visible:
		send_knights_member_info()
		page.update_duty(knights_duty)


func send_knights_member_info() -> void :
	var writer: = PacketWriter.new(Op.WIZ_KNIGHTS_PROCESS)
	writer.u8(Op.N3_SP_KNIGHTS_MEMBER_INFO_ALL)
	Net.send(writer)



func send_knights_admit(id: int) -> void :
	var writer: = PacketWriter.new(Op.WIZ_KNIGHTS_PROCESS)
	writer.u8(Op.N3_SP_KNIGHTS_JOIN)
	writer.i16(id)
	Net.send(writer)



func send_knights_join_reply(accepted: bool) -> void :
	var writer: = PacketWriter.new(Op.WIZ_KNIGHTS_PROCESS)
	writer.u8(Op.N3_SP_KNIGHTS_JOIN_REQ)
	writer.u8(1 if accepted else 0)
	writer.i16(_knights_invite_from)
	writer.i16(_knights_invite_clan)
	Net.send(writer)


func send_knights_withdraw() -> void :
	var writer: = PacketWriter.new(Op.WIZ_KNIGHTS_PROCESS)
	writer.u8(Op.N3_SP_KNIGHTS_WITHDRAW)
	Net.send(writer)


func _send_knights_member(sub: int, member_name: String) -> void :
	if member_name == "":
		return

	var writer: = PacketWriter.new(Op.WIZ_KNIGHTS_PROCESS)
	writer.u8(sub)
	writer.text2(member_name)
	Net.send(writer)


func _on_knights_action(action: String, member_name: String) -> void :
	match action:
		"party":

			if member_name.to_lower() == my_name.to_lower():
				_system_message(member_name + GameData.text(IDS_PARTY_INVITE_FAILED), 
					NOTICE_COLOR)
			else:
				_party_invite_and_report(member_name)
		"whisper":
			send_chat_target(member_name)
		"admit":
			send_knights_admit(target_id)
		"appoint":
			_send_knights_member(Op.N3_SP_KNIGHTS_APPOINT_VICECHIEF, member_name)
		"remove":
			_send_knights_member(Op.N3_SP_KNIGHTS_MEMBER_REMOVE, member_name)
		"handover":
			send_knights_handover_list()










func _recv_level_change(reader: PacketReader) -> void :
	var id: = reader.i16()
	var new_level: = reader.u8()

	if id != my_id:
		var entry: Dictionary = users.get(id, {})
		if entry.is_empty():
			return


		if new_level > int(entry.get("level", 0)):
			_play_levelup_fx(id, int(entry.get("nation", 0)))

		entry["level"] = new_level
		users[id] = entry
		return

	var previous: = my_level
	my_level = new_level


	bonus_points = reader.u16()
	if skill_points.size() > 0:
		skill_points[0] = reader.u8()
	else:
		reader.u8()

	max_exp = reader.i32()
	exp = reader.i32()
	max_hp = reader.i16()
	hp = reader.i16()
	max_mp = reader.i16()
	mp = reader.i16()



	_update_state_bar(false, true)
	_update_inventory()
	_update_skill_tree()
	if new_level > previous:
		_write("Seviye atlandi: %d" % new_level)
		_play_levelup_fx(my_id, Session.nation)



func _play_levelup_fx(id: int, nation: int) -> void :
	if _fx == null:
		return

	var fx_id: = 0
	match nation:
		Op.NATION_KARUS:
			fx_id = KoFx.FXID_LEVELUP_KARUS
		Op.NATION_ELMORAD:
			fx_id = KoFx.FXID_LEVELUP_ELMORAD
		_:
			return


	_fx.trigger(id, -1, fx_id, id, -1)








func send_point_change(stat_type: int) -> bool:
	if bonus_points < 1:
		return false

	var writer: = PacketWriter.new(Op.WIZ_POINT_CHANGE)
	writer.u8(stat_type)
	writer.i16(1)
	Net.send(writer)
	return true



func _point_hold_allowed() -> bool:
	return in_world and not dead and not _zone_loading



func _recv_point_change(reader: PacketReader) -> void :
	var stat_type: = reader.u8()
	var value: = reader.i16()

	max_hp = reader.i16()
	max_mp = reader.i16()
	attack = reader.i16()


	if stat_type >= 1 and stat_type <= STAT_ORDER.size():
		stats[STAT_ORDER[stat_type - 1]] = value
		bonus_points -= 1

	_update_state_bar()
	_update_inventory()








func _recv_party_bbs(reader: PacketReader) -> void :
	_party_bbs_processing = false

	var sub: = reader.u8()
	if reader.u8() != 1 or _party_bbs_window == null:
		return

	match sub:
		Op.PARTY_BBS_REGISTER:
			if not _party_bbs_window.visible:
				_party_bbs_window.set_ui_visible(true)
			_party_string_set(true)
			if not _party_bbs_window.visible:
				return
		Op.PARTY_BBS_DELETE:
			_party_string_set(false)
			if not _party_bbs_window.visible:
				return
		Op.PARTY_BBS_NEEDED:
			if not _party_bbs_window.visible:
				_party_bbs_window.set_ui_visible(true)

	var list: Array = []
	for _index in KoPartyBbsWindow.ROWS:
		var length: = reader.i16()
		var member_name: = KoText.decode(reader.bytes(length)) if length > 0 else ""
		var level: = reader.u8()
		var member_class: = reader.i16()
		if length > 0:
			list.append({"name": member_name, "level": level, 
				"class": member_class})

	var page_index: = reader.i16()
	var total: = reader.i16()
	_party_bbs_window.set_entries(list, page_index, total)



func _party_string_set(seeking: bool) -> void :
	need_party = seeking
	_refresh_own_nameplate()
	_send_recruit_party_state()



func send_party_bbs_page(page_index: int) -> void :
	if _party_bbs_processing:
		return
	var now: = Time.get_ticks_msec()
	if now - _party_bbs_time < KoPartyBbsWindow.REQUEST_INTERVAL:
		return

	_party_bbs_time = now

	var writer: = PacketWriter.new(Op.WIZ_PARTY_BBS)
	writer.u8(Op.PARTY_BBS_NEEDED)
	writer.i16(page_index)
	Net.send(writer)
	_party_bbs_processing = true




func _open_party_bbs() -> void :
	if _party_bbs_window == null:
		return

	if not _party_bbs_window.visible:
		_party_bbs_window.set_ui_visible(true)

	send_party_bbs_page(0)



func send_party_bbs_register(register: bool) -> void :
	if _party_bbs_processing:
		return
	var writer: = PacketWriter.new(Op.WIZ_PARTY_BBS)
	writer.u8(Op.PARTY_BBS_REGISTER if register else Op.PARTY_BBS_DELETE)
	Net.send(writer)
	_party_bbs_processing = true

func _on_party_bbs_action(action: String, member_name: String) -> void :
	match action:
		"party":

			if member_name.to_lower() != my_name.to_lower():
				_party_invite_and_report(member_name)
		"whisper":

			if member_name.to_lower() != my_name.to_lower():
				send_chat_target(member_name)



func _recv_weather(reader: PacketReader) -> void :
	var kind: = reader.u8()
	var percent: = clampi(reader.i16(), 20, 100)

	if _sky != null:
		_sky.set_weather(kind, percent)

	if _weather != null:
		_weather.set_weather(kind, percent)






func _recv_class_change(reader: PacketReader) -> void :
	match reader.u8():
		Op.CLASS_CHANGE_STATUS_REQ:
			if _class_reset_window != null:
				_class_reset_window.set_ui_visible(true)
		Op.CLASS_RESET_COST_REQ:




			if _point_reset_dialog != null and _class_reset_window != null:
				_class_reset_window.show_child(_point_reset_dialog, 
					_centered(_ui.design_size(), _point_reset_dialog))
				_point_reset_dialog.open(reader.i32(), _reset_all_points)
		Op.CLASS_CHANGE_RESULT:
			_recv_class_change_result(reader)
		Op.CLASS_RESET_STAT_REQ:
			_recv_point_reset(reader)
		Op.CLASS_RESET_SKILL_REQ:
			_recv_skill_reset(reader)
		Op.CLASS_PROMOTION_REQ:
			_recv_class_promotion(reader)




func _recv_class_promotion(reader: PacketReader) -> void :
	var class_id: = reader.u16()
	var id: = reader.u16()
	if id == my_id:
		my_class = class_id
		_update_state_page()
		_class_change_hotkey_flush()
		_update_skill_tree()
		_genie_fit_slots_to_class()
	elif users.has(id):
		users[id]["class"] = class_id
	if _fx != null:
		_fx.trigger(id, -1, KoFx.FXID_CLASS_CHANGE, id, -1)



func _class_change_hotkey_flush() -> void :
	skill_bar.clear()
	skill_bar.resize(Op.MAX_SKILL_SHORTCUTS)
	if _hotkey_bar != null:
		_hotkey_bar.set_slots(skill_bar)
	send_skill_data_save()



func _on_class_reset_requested(all_points: bool) -> void :
	if all_points and _has_equipped_item():
		if _class_reset_window != null:
			_class_reset_window.close()
		_system_message(GameData.text(IDS_MSG_HASITEMINSLOT), ERROR_COLOR)
		return

	_reset_all_points = all_points


	var writer: = PacketWriter.new(Op.WIZ_CLASS_CHANGE)
	writer.u8(Op.CLASS_RESET_COST_REQ)
	writer.u8(1 if all_points else 2)
	Net.send(writer)

func _has_equipped_item() -> bool:
	for slot in equipped:
		if int(slot.get("id", 0)) > 0:
			return true
	return false


func send_point_reset(all_points: bool) -> void :
	var writer: = PacketWriter.new(Op.WIZ_CLASS_CHANGE)
	writer.u8(Op.CLASS_RESET_STAT_REQ if all_points
		else Op.CLASS_RESET_SKILL_REQ)
	Net.send(writer)




func _recv_point_reset(reader: PacketReader) -> void :
	var result: = reader.u8()
	var new_gold: = reader.u32()

	match result:
		0:
			_system_message(GameData.text(IDS_POINTINIT_NOT_ENOUGH_NOAH)
				%new_gold, ERROR_COLOR)
		1:
			for stat_name in STAT_ORDER:
				stats[stat_name] = reader.i16()
			max_hp = reader.i16()
			max_mp = reader.i16()
			attack = reader.i16()
			bonus_points = reader.i16()
			_update_state_bar()
			gold = new_gold
			_update_inventory()
			_update_shop()
			_update_trade_gold()
		2:
			_system_message(GameData.text(IDS_POINTINIT_ALREADY), ERROR_COLOR)
		4:


			_system_message(GameData.text(IDS_MSG_HASITEMINSLOT), ERROR_COLOR)




func _recv_skill_reset(reader: PacketReader) -> void :
	var result: = reader.u8()
	var new_gold: = reader.u32()

	match result:
		0:
			_system_message(GameData.text(IDS_POINTINIT_NOT_ENOUGH_NOAH)
				%new_gold, ERROR_COLOR)
		1:
			skill_points[0] = reader.u8()
			for index in range(1, skill_points.size()):
				skill_points[index] = 0
			_update_skill_tree()
			gold = new_gold
			_update_inventory()
			_update_shop()
			_update_trade_gold()
			skill_bar.clear()
			skill_bar.resize(Op.MAX_SKILL_SHORTCUTS)
			if _hotkey_bar != null:
				_hotkey_bar.set_slots(skill_bar)
				_hotkey_bar.set_page(0)
		2:
			_system_message(GameData.text(IDS_POINTINIT_ALREADY), ERROR_COLOR)









func _recv_market_bbs(reader: PacketReader) -> void :
	_market_bbs_processing = false

	var sub: = reader.u8()
	var kind: = reader.u8()
	var result: = reader.u8()

	if result != 1:
		_market_bbs_failed(sub, reader.u8())
		return

	if _market_bbs_window == null:
		return

	if sub == Op.MARKET_BBS_OPEN:
		if not _market_bbs_window.visible:
			_market_bbs_window.set_ui_visible(true)
		_market_bbs_kind = Op.MARKET_BBS_BUY if kind == Op.MARKET_BBS_BUY\
		else Op.MARKET_BBS_SELL
		_market_bbs_window.set_kind(_market_bbs_kind)


		if _pending_bbs_post != "":
			var title: = _pending_bbs_post
			_pending_bbs_post = ""
			_write("Ilan veriliyor: " + title)
			send_market_bbs_register(title, "test", 1234)
	elif sub == Op.MARKET_BBS_TRADE:
		_per_trade_bbs_request(str(_market_bbs_partner.get("name", "")), 
			int(_market_bbs_partner.get("id", -1)))
		_market_bbs_window.close()
		return


	var list: Array = []
	for _index in KoMarketBbsWindow.ROWS:
		var owner_id: = reader.i16()
		var owner_name: = _read_text_i16(reader)
		var title: = _read_text_i16(reader)
		var message: = _read_text_i16(reader)
		var price: = reader.i32()
		var post_index: = reader.i16()
		if owner_id != -1:
			list.append({"id": owner_id, "name": owner_name, "title": title, 
				"message": message, "price": price, "index": post_index})

	var page_index: = reader.i16()
	var total: = reader.i16()
	_market_bbs_window.set_entries(list, page_index, total)


func _read_text_i16(reader: PacketReader) -> String:
	var length: = reader.i16()
	return KoText.decode(reader.bytes(length)) if length > 0 else ""



func _market_bbs_failed(sub: int, reason: int) -> void :
	var resource: = 0
	match sub:
		Op.MARKET_BBS_OPEN:
			resource = IDS_TRADE_BBS_FAIL6
		Op.MARKET_BBS_REGISTER:
			resource = MARKET_BBS_REGISTER_FAILS.get(reason, 0)
		Op.MARKET_BBS_DELETE:
			resource = IDS_TRADE_BBS_FAIL3
		Op.MARKET_BBS_TRADE:
			resource = MARKET_BBS_TRADE_FAILS.get(reason, 0)
	if resource != 0:
		_system_message(GameData.text(resource), Color(1.0, 0.0, 0.0))



func send_market_bbs_open(kind: int) -> void :
	var writer: = PacketWriter.new(Op.WIZ_MARKET_BBS)
	writer.u8(Op.MARKET_BBS_OPEN)
	writer.u8(kind)
	Net.send(writer)


func send_market_bbs_page(page_index: int) -> void :
	if _market_bbs_processing:
		return
	var writer: = PacketWriter.new(Op.WIZ_MARKET_BBS)
	writer.u8(Op.MARKET_BBS_REPORT)
	writer.u8(_market_bbs_kind)
	writer.i16(page_index)
	Net.send(writer)
	_market_bbs_processing = true


func _on_market_bbs_refresh() -> void :
	var now: = Time.get_ticks_msec()
	if now - _market_bbs_refresh_time < MARKET_BBS_REFRESH_INTERVAL:
		return
	_market_bbs_refresh_time = now
	if _market_bbs_window != null:
		send_market_bbs_page(_market_bbs_window.page)



func send_market_bbs_register(title: String, message: String, 
		price: int) -> void :
	if _market_bbs_processing:
		return
	var writer: = PacketWriter.new(Op.WIZ_MARKET_BBS)
	writer.u8(Op.MARKET_BBS_REGISTER)
	writer.u8(_market_bbs_kind)
	writer.text2(title.substr(0, MAX_BBS_TITLE))
	writer.text2(message.substr(0, MAX_BBS_MESSAGE))
	writer.u32(price)
	Net.send(writer)
	_market_bbs_processing = true


func send_market_bbs_delete(post_index: int) -> void :
	if _market_bbs_processing:
		return
	var writer: = PacketWriter.new(Op.WIZ_MARKET_BBS)
	writer.u8(Op.MARKET_BBS_DELETE)
	writer.u8(_market_bbs_kind)
	writer.i16(post_index)
	Net.send(writer)
	_market_bbs_processing = true



func send_market_bbs_trade() -> void :
	if _market_bbs_processing:
		return
	if str(_market_bbs_partner.get("name", "")).to_lower() == my_name.to_lower():
		return

	var writer: = PacketWriter.new(Op.WIZ_MARKET_BBS)
	writer.u8(Op.MARKET_BBS_TRADE)
	writer.u8(_market_bbs_kind)
	writer.i16(int(_market_bbs_partner.get("index", 0)))
	Net.send(writer)
	_market_bbs_processing = true



func _on_market_bbs_action(action: String, entry: Dictionary) -> void :
	var own: = str(entry.get("name", "")).to_lower() == my_name.to_lower()
	match action:
		"trade":
			if _market_bbs_processing or own:
				return

			if not KoPerTradeRules.can_request(_per_trade_phase()):
				_system_message(GameData.text(IDS_PER_TRADE_ALREADY), PER_TRADEING_OTHER_COLOR)
				return

			var poster_id: = int(entry.get("id", -1))
			var stall_refusal: = KoRequestBlockRules.merchant_refusal_of(_own_stall_active(), 
				merchants.has(poster_id))
			if stall_refusal != KoRequestBlockRules.REFUSAL_NONE:
				_trade_refused(poster_id, stall_refusal)
				return
			_market_bbs_partner = entry
			_ask("market_bbs_trade", GameData.text(IDS_TRADE_BBS_PER_TRADE)
				%MARKET_BBS_TRADE_FEE, KoMessageBox.MB_YESNO)
		"whisper":
			if not own:
				send_chat_target(str(entry.get("name", "")))



func _on_market_bbs_register() -> void :
	if _market_bbs_processing:
		return
	if _market_bbs_kind == Op.MARKET_BBS_BUY:
		_ask("market_bbs_register", GameData.text(IDS_TRADE_BBS_BUY_REGISTER)
			%MARKET_BBS_BUY_FEE, KoMessageBox.MB_YESNO)
	else:
		_ask("market_bbs_register", GameData.text(IDS_TRADE_BBS_SELL_REGISTER)
			%MARKET_BBS_SELL_FEE, KoMessageBox.MB_YESNO)



func _on_market_bbs_unregister() -> void :
	if _market_bbs_processing or _market_bbs_window == null:
		return
	var selected: = _market_bbs_window.selected
	if selected < 0 or selected >= _market_bbs_window.entries.size():
		return
	var entry: Dictionary = _market_bbs_window.entries[selected]
	if str(entry.get("name", "")).to_lower() == my_name.to_lower()\
	or my_authority == Op.AUTHORITY_MANAGER:
		send_market_bbs_delete(int(entry.get("index", 0)))






func _recv_loyalty_change(reader: PacketReader) -> void :
	var sub: = reader.u8()
	if sub == Op.LOYALTY_CHANGE_SILENT:
		loyalty = reader.u32()
		loyalty_monthly = reader.u32()
		_update_state_page()
		return

	if sub != Op.LOYALTY_CHANGE_NATIONAL:
		return

	var total: = reader.u32()
	var monthly: = reader.u32()
	var delta: = total - loyalty


	if delta > 0:
		_system_message(GameData.text(IDS_LOYALTY_CHANGE_GET) % delta, 
			LOYALTY_COLOR)
	else:
		_system_message(GameData.text(IDS_LOYALTY_CHANGE_LOST) % - delta, 
			ERROR_COLOR)

	loyalty = total
	loyalty_monthly = monthly
	_update_state_page()




func _recv_zone_ability(reader: PacketReader) -> void :
	var sub: = reader.u8()
	if sub == Op.ZONE_ABILITY_STATUS:
		_recv_my_status(reader)
		return

	if sub == Op.ZONE_ABILITY_INVASION:
		zone_invaded = reader.u8() != 0
		return
	if sub != Op.ZONE_ABILITY_UPDATE:
		return

	can_trade_other_nation = reader.u8() != 0


	zone_ability_type = reader.u8()
	can_talk_other_nation = reader.u8() != 0
	zone_tariff = reader.i16()


func _recv_durability_change(reader: PacketReader) -> void :
	var slot_index: = reader.u8()
	var durability: = reader.i16()

	if slot_index < equipped.size():
		equipped[slot_index]["durability"] = durability

		var worn = GameData.item(int(equipped[slot_index].get("id", 0)))
		if durability == 0 and int(equipped[slot_index].get("id", 0)) > 0 and worn != null:
			_system_message(GameData.text(IDS_DURABILITY_EXOAST)
				%GameData.item_trade_name(int(equipped[slot_index].get("id", 0))), 
				ERROR_COLOR)
		_update_inventory()

	if _player is KoCharacter:
		(_player as KoCharacter).set_durability(slot_index, durability)






func _on_friends_page_shown(page: KoFriendsPage) -> void :
	if page.visible and page.is_visible_in_tree():
		send_friend_list()



func send_friend_list() -> void :
	var now: = Time.get_ticks_msec()
	if now - _friend_request_time < FRIEND_REQUEST_INTERVAL:
		return

	_friend_request_time = now

	var writer: = PacketWriter.new(Op.WIZ_FRIEND_PROCESS)
	writer.u8(Op.FRIEND_REQUEST)
	Net.send(writer)


func _send_friend_name(sub: int, friend_name: String) -> void :
	if friend_name.is_empty() or friend_name.length() > MAX_NAME_LENGTH:
		return

	var writer: = PacketWriter.new(Op.WIZ_FRIEND_PROCESS)
	writer.u8(sub)
	writer.text1(friend_name)
	Net.send(writer)



func _on_friend_add_requested() -> void :
	var entry: Dictionary = users.get(target_id, {})
	var friend_name: String = entry.get("name", "")

	if friend_name.is_empty():
		_system_message(GameData.text(IDS_FRIEND_ADD_NO_TARGET), FRIEND_FAIL_COLOR)
		return

	_send_friend_name(Op.FRIEND_ADD, friend_name)

func _on_friend_action(action: String, friend_name: String) -> void :
	match action:
		"party":
			_party_invite_and_report(friend_name)
		"whisper":
			send_chat_target(friend_name)
		"remove":
			_send_friend_name(Op.FRIEND_REMOVE, friend_name)
		"teleport":
			_friend_teleport(friend_name)






func _friend_teleport(friend_name: String) -> bool:
	if friend_name.is_empty() or friend_name.length() > MAX_NAME_LENGTH:
		return false
	var now: = Time.get_ticks_msec()
	var refusal: = -1
	if now - _friend_teleport_time < KoFriendsPage.TELEPORT_INTERVAL_MS:
		refusal = KoFriendsPage.TELEPORT_TOO_FAST
	elif _inventory_count(_friend_teleport_item()) < 1:
		refusal = KoFriendsPage.TELEPORT_NO_SCROLL
	elif float(_recast_times.get(KoFriendsPage.TELEPORT_SKILL, 0.0)) > 0.0\
	or float(_non_action_recast_times.get(KoFriendsPage.TELEPORT_SKILL, 0.0)) > 0.0:
		refusal = KoFriendsPage.TELEPORT_RESTING
	if refusal >= 0:
		_system_message(KoFriendsPage.teleport_message(refusal, friend_name), FRIEND_FAIL_COLOR)
		return false
	_friend_teleport_time = now
	_send_friend_name(Op.FRIEND_TELEPORT, friend_name)
	return true


func _friend_teleport_item() -> int:
	var exhaust: = int(GameData.skill(KoFriendsPage.TELEPORT_SKILL).get("exhaust_item", 0))
	return exhaust if exhaust > 0 else KoFriendsPage.TELEPORT_ITEM




func _recv_friend_teleport(reader: PacketReader) -> void :
	var result: = reader.u8()
	var length: = reader.u8()
	var friend_name: = ""
	if length >= 1 and length <= MAX_NAME_LENGTH:
		friend_name = KoText.decode(reader.bytes(length))
	if result == KoFriendsPage.TELEPORT_SUCCESS:
		_set_skill_cooldown(KoFriendsPage.TELEPORT_SKILL, GameData.skill(KoFriendsPage.TELEPORT_SKILL))
		return
	_system_message(KoFriendsPage.teleport_message(result, friend_name), FRIEND_FAIL_COLOR)


func _recv_friend(reader: PacketReader) -> void :
	match reader.u8():
		Op.FRIEND_REQUEST:
			_recv_friend_list(reader)
		Op.FRIEND_ADD:
			_recv_friend_add(reader)
		Op.FRIEND_REMOVE:
			_recv_friend_remove(reader)
		Op.FRIEND_TELEPORT:
			_recv_friend_teleport(reader)



func _recv_friend_list(reader: PacketReader) -> void :
	friends.clear()
	var count: = reader.u8()
	for _index in count:
		var length: = reader.u8()
		if length < 1 or length > MAX_NAME_LENGTH:
			break
		var friend_name: = KoText.decode(reader.bytes(length))
		_friend_member_add(friend_name, reader.u8())

	if _various_frame != null and _various_frame.friends_page != null:
		var page: = _various_frame.friends_page
		page.friends = friends
		page.clamp_page()
		page.refresh()



func _friend_member_add(friend_name: String, status: int) -> void :
	if friend_name == "":
		return
	for entry in friends:
		if str(entry["name"]) == friend_name:
			return
	friends.append({
		"name": friend_name, 
		"online": (status & Op.FRIEND_STATUS_ONLINE) != 0, 
		"party": (status & Op.FRIEND_STATUS_PARTY) != 0, 
	})
	friends.sort_custom( func(a: Dictionary, b: Dictionary) -> bool:
		return _bytes_less(KoText.encode(str(a["name"])), KoText.encode(str(b["name"]))))


func _bytes_less(a: PackedByteArray, b: PackedByteArray) -> bool:
	for index in mini(a.size(), b.size()):
		if a[index] != b[index]:
			return a[index] < b[index]
	return a.size() < b.size()


func _friends_update_list() -> void :
	if _various_frame != null and _various_frame.friends_page != null:
		_various_frame.friends_page.friends = friends
		_various_frame.friends_page.refresh()




func _recv_friend_add(reader: PacketReader) -> void :
	var result: = reader.u8()
	if result >= FRIEND_ADD_MAX:
		return
	var length: = reader.u8()
	if length < 1 or length > MAX_NAME_LENGTH:
		return
	var friend_name: = KoText.decode(reader.bytes(length))

	match result:
		Op.FRIEND_ADD_SUCCESS:
			_friend_member_add(friend_name, reader.u8())
			_friends_update_list()
			_system_message(GameData.text(IDS_FRIEND_ADDED) % friend_name, NOTICE_COLOR)
		Op.FRIEND_ADD_FULL:
			_system_message(GameData.text(IDS_FRIEND_LIST_FULL), FRIEND_FAIL_COLOR)
		Op.FRIEND_ADD_NOT_FOUND:
			_system_message(GameData.text(IDS_FRIEND_NOT_FOUND) % friend_name, 
				FRIEND_FAIL_COLOR)
		_:
			_system_message(GameData.text(IDS_FRIEND_ADD_FAILED) % friend_name, 
				FRIEND_FAIL_COLOR)


const FRIEND_FAIL_COLOR: = Color(1.0, 0.0, 1.0)

const FRIEND_ADD_MAX: = 5
const FRIEND_REMOVE_MAX: = 3

const FRIEND_REMOVE_NOT_FOUND: = 2



func _recv_friend_remove(reader: PacketReader) -> void :
	var result: = reader.u8()
	if result >= FRIEND_REMOVE_MAX:
		return
	var length: = reader.u8()
	if length < 1 or length > MAX_NAME_LENGTH:
		return
	var friend_name: = KoText.decode(reader.bytes(length))

	if result == Op.FRIEND_REMOVE_SUCCESS or result == FRIEND_REMOVE_NOT_FOUND:
		for index in range(friends.size() - 1, -1, -1):
			if str(friends[index].get("name", "")) == friend_name:
				friends.remove_at(index)
		_friends_update_list()
		_system_message(GameData.text(IDS_FRIEND_REMOVED) % friend_name, NOTICE_COLOR)
	else:
		_system_message(GameData.text(IDS_FRIEND_REMOVE_FAILED) % friend_name, 
			FRIEND_FAIL_COLOR)






func _recv_warehouse(reader: PacketReader) -> void :
	match reader.u8():
		Op.SP_WARE_INN:


			if _inn_window != null:
				_inn_window.set_ui_visible(true)
			else:
				send_warehouse_open()


			if _pending_inn_action == "market":
				_pending_inn_action = ""
				if _inn_window != null:
					_inn_window.close()
				send_market_bbs_open(Op.MARKET_BBS_SELL)
			elif _pending_inn_action == "ware" or _pending_inn_action == "clan":
				var inn_action: = _pending_inn_action
				_pending_inn_action = ""
				if _inn_window != null:
					_inn_window.close()
				if inn_action == "ware":
					send_warehouse_open()
				else:
					_on_clan_requested()
		Op.SP_WARE_OPEN:
			_recv_warehouse_open(reader)
		Op.SP_WARE_GET_IN:
			_recv_ware_move_result(true, reader.u8() == 1)
		Op.SP_WARE_GET_OUT:
			_recv_ware_move_result(false, reader.u8() == 1)
		Op.SP_WARE_WARE_MOVE:
			var ware_moved: = reader.u8() == 1
			if _warehouse_window != null:
				_warehouse_window.result_ware_to_ware(ware_moved)
		Op.SP_WARE_INV_MOVE:
			var inv_moved: = reader.u8() == 1
			if _warehouse_window != null:
				_warehouse_window.result_inv_to_inv(inv_moved)







func _recv_item_lock(reader: PacketReader) -> void :
	var sub_opcode: = reader.u8()
	if sub_opcode == Op.ITEM_LOCK_REFUSED:
		reader.i32()
		_system_message(GameData.text(KoItemLockRules.TEXT_REFUSED), ERROR_COLOR)
		return
	if sub_opcode != Op.ITEM_LOCK_STATE:
		return

	var container: = reader.u8()
	var count: = reader.u8()
	var changed: = false
	for _i in count:
		var slot: = reader.u8()
		var flag: = reader.u8()
		changed = _set_item_lock_flag(container, slot, flag) or changed
	if changed:
		_update_inventory()



func _set_item_lock_flag(container: int, slot: int, flag: int) -> bool:
	if container == Op.ITEM_LOCK_CONTAINER_WAREHOUSE:
		if _warehouse_window == null or slot >= _warehouse_window.ware_items.size():
			return false
		var stored: Dictionary = _warehouse_window.ware_items[slot]
		if int(stored.get("id", 0)) <= 0:
			return false
		stored["flag"] = flag
		return true
	if container != Op.ITEM_LOCK_CONTAINER_CHARACTER:
		return false


	if slot < EQUIP_SLOT_COUNT:
		if slot >= equipped.size() or int(equipped[slot].get("id", 0)) <= 0:
			return false
		equipped[slot]["flag"] = flag
		return true

	var bag: = slot - EQUIP_SLOT_COUNT
	var written: = false
	if bag < inventory.size() and int(inventory[bag].get("id", 0)) > 0:
		inventory[bag]["flag"] = flag
		written = true
	if _warehouse_window != null and _warehouse_window.visible\
	and bag < _warehouse_window.inventory_items.size():
		var shown: Dictionary = _warehouse_window.inventory_items[bag]
		if int(shown.get("id", 0)) > 0:
			shown["flag"] = flag
			written = true
	return written


func _recv_warehouse_open(reader: PacketReader) -> void :
	if _warehouse_window == null or _warehouse_window.visible:
		return
	reader.u8()
	warehouse_gold = reader.u32()

	var items: Array = []
	for _i in Op.WARE_PAGE_COUNT * Op.WARE_SLOTS_PER_PAGE:
		items.append({
			"id": reader.u32(), 
			"durability": reader.i16(), 
			"count": reader.i16(), 
		})

	if _inventory_window != null and _inventory_window.visible:
		_toggle_inventory()
	if _skill_tree_window != null and _skill_tree_window.visible:
		_skill_tree_window.close()

	_warehouse_window.enter(items, warehouse_gold, inventory, gold)
	for index in mini(inventory.size(), KoWarehouseWindow.INVENTORY_SLOTS):
		inventory[index] = _empty_item_slot()
	_update_inventory()

	_write("Depo: %d altin, cantada %d altin" % [warehouse_gold, gold])


	if _pending_ware_gold > 0:
		var amount: = _pending_ware_gold
		_pending_ware_gold = 0
		_write("Depoya yatiriliyor: %d altin" % amount)
		_open_ware_gold_edit("TRADE_MY")
		if _countable_edit != null:
			_countable_edit.set_quantity(amount)
			_on_countable_edit_answered(true)


func send_warehouse_open() -> void :
	var writer: = PacketWriter.new(Op.WIZ_WAREHOUSE)
	writer.u8(Op.SP_WARE_OPEN)
	Net.send(writer)



func _on_warehouse_left(items: Array) -> void :
	for index in mini(items.size(), inventory.size()):
		var slot: = _empty_item_slot()
		slot.merge(items[index], true)
		inventory[index] = slot
	_update_inventory()



func _send_warehouse_shift(item_id: int, page: int, start_pos: int, dest_pos: int, 
		sub: int) -> void :
	var writer: = PacketWriter.new(Op.WIZ_WAREHOUSE)
	writer.u8(sub)
	writer.u32(item_id)
	writer.u8(page)
	writer.u8(start_pos)
	writer.u8(dest_pos)
	Net.send(writer)


func _open_ware_count_edit(district: String) -> void :
	if _countable_edit != null and _warehouse_window != null:
		_countable_edit.open_for(_warehouse_window, 
			KoCountableItemEdit.Caller.WARE_HOUSE, district, false, false)

		_countable_edit.prefill_quantity(_warehouse_window.pending_count())
		if _debug_skill:
			_write("DEPO adet kutusu acildi alan=%s yazili=%d" % [district, _countable_edit.quantity()])



func _send_warehouse_move(sub: int, item_id: int, page: int, start_pos: int, 
		pos: int, count: int) -> void :
	if _debug_skill:
		_write("DEPO gonder alt=%d esya=%d sayfa=%d kaynak=%d hedef=%d adet=%d" % [sub, item_id, page, 
			start_pos, pos, count])
	var writer: = PacketWriter.new(Op.WIZ_WAREHOUSE)
	writer.u8(sub)
	writer.u32(item_id)
	writer.u8(page)
	writer.u8(start_pos)
	writer.u8(pos)
	writer.u32(count)
	Net.send(writer)




func _open_ware_gold_edit(district: String) -> void :
	if _countable_edit != null and _warehouse_window != null:
		_countable_edit.open_for(_warehouse_window, 
			KoCountableItemEdit.Caller.WARE_HOUSE, district, true, true)





func _ware_gold_ok(to_ware: bool) -> void :
	var amount: = _countable_edit.quantity()
	if amount <= 0 or amount > (gold if to_ware else warehouse_gold):
		return

	_ware_gold_sent = true
	if to_ware:
		gold -= amount
		warehouse_gold += amount
	else:
		gold += amount
		warehouse_gold -= amount
	if _warehouse_window != null:
		_warehouse_window.set_gold(warehouse_gold, gold)
	_update_inventory()

	_send_warehouse_move(Op.SP_WARE_GET_IN if to_ware else Op.SP_WARE_GET_OUT, 
		GameData.ITEM_GOLD, 255, 255, 255, amount)
	_countable_edit.close_dialog()
	SoundMgr.play_gold_sound()


func _ware_gold_cancel() -> void :
	SoundMgr.play_gold_sound()
	_countable_edit.close_dialog()





func _recv_ware_move_result(to_ware: bool, success: bool) -> void :
	if _debug_skill:
		_write("DEPO sonuc depoya=%s basari=%s" % [str(to_ware), str(success)])
	if _ware_gold_sent:
		_ware_gold_sent = false
		if success:
			return
		var amount: = 0 if _countable_edit == null else _countable_edit.quantity()
		if to_ware:
			gold += amount
			warehouse_gold -= amount
		else:
			gold -= amount
			warehouse_gold += amount
		if _warehouse_window != null:
			_warehouse_window.set_gold(warehouse_gold, gold)
		_update_inventory()
		return



	if _warehouse_window != null:
		var quantity: = 0 if _countable_edit == null else _countable_edit.quantity()
		if to_ware:
			_warehouse_window.result_to_ware(success, quantity)
		else:
			_warehouse_window.result_from_ware(success, quantity)






enum PerTradeResult{MY_CANCEL, MY_DISAGREE, OTHER_DISAGREE}


func _per_trading() -> bool:
	return _per_trade_state != PerTradeState.NONE


func _per_trade_phase() -> KoPerTradeRules.Phase:
	return per_trade_phase_of(_per_trade_state)


static func per_trade_phase_of(state: int) -> KoPerTradeRules.Phase:
	match state:
		PerTradeState.NONE:
			return KoPerTradeRules.Phase.NONE
		PerTradeState.WAIT_FOR_REQ:
			return KoPerTradeRules.Phase.WAIT_ANSWER
		PerTradeState.WAIT_FOR_MY_DECISION_AGREE_OR_DISAGREE:
			return KoPerTradeRules.Phase.WAIT_MY_ANSWER
	return KoPerTradeRules.Phase.OPEN


func _per_trade_accepts(reply: KoPerTradeRules.Reply) -> bool:
	return KoPerTradeRules.accepts_reply(_per_trade_phase(), reply)


func _ui_edit_locked() -> bool:
	var countable_locked: = _countable_edit != null and _countable_edit.locked
	if countable_locked and ((_shop_window != null and _shop_window.visible)
			or (_warehouse_window != null and _warehouse_window.visible)):
		return true
	return _per_trading() and (_per_trade_state == PerTradeState.EDITTING
		or countable_locked)



func _recv_trade(reader: PacketReader) -> void :
	match reader.u8():
		Op.SP_TRADE_REQ:
			_recv_trade_request(reader.i16())
		Op.SP_TRADE_AGREE:


			match reader.u8():
				1:
					_per_trade_proceed(false)
				0:
					_per_trade_leave(PerTradeResult.OTHER_DISAGREE)
		Op.SP_TRADE_ADD:
			var result: = reader.u8()
			if _per_trade_accepts(KoPerTradeRules.Reply.ADD):
				_recv_trade_add(result)
		Op.SP_TRADE_OTHER_ADD:

			var item_id: = reader.u32()
			var count: = reader.u32()
			var durability: = reader.i16()
			if _trade_window != null and _per_trade_accepts(KoPerTradeRules.Reply.OTHER_ADD):
				_trade_window.other_added(item_id, count, durability)
		Op.SP_TRADE_OTHER_DECIDE:
			if _trade_window != null and _per_trade_accepts(KoPerTradeRules.Reply.OTHER_DECIDE):
				_trade_window.set_other_decided()
		Op.SP_TRADE_DONE:
			if _per_trade_accepts(KoPerTradeRules.Reply.DONE):
				_recv_trade_done(reader)
			elif reader.u8() == 1:


				gold = reader.u32()
				_update_inventory()
		Op.SP_TRADE_CANCEL:
			if _per_trade_accepts(KoPerTradeRules.Reply.CANCEL):
				_recv_trade_cancel()
		Op.SP_TRADE_BLOCK_SET:

			_system_message(GameData.text(KoRequestBlockRules.state_text(
				KoRequestBlockRules.Kind.TRADE, reader.u8() != 0)), NOTICE_COLOR)
		Op.SP_TRADE_BLOCKED:
			var blocked_id: = reader.i16()
			var reason: = reader.u8()
			if _per_trade_accepts(KoPerTradeRules.Reply.CANCEL):
				_recv_trade_blocked(blocked_id, reason)


func _recv_trade_request(other_id: int) -> void :


	if not KoPerTradeRules.answers_request(_per_trade_phase()) or _merchant_locked():
		_system_message(GameData.text(IDS_PER_TRADEING_OTHER), 
			PER_TRADEING_OTHER_COLOR)
		send_trade_agree(false)
		return


	if _shop_window != null and _shop_window.visible:
		_shop_window.close()
		send_trade_agree(false)
		return
	if _warehouse_window != null and _warehouse_window.visible:
		_warehouse_window.close()
		send_trade_agree(false)
		return

	if _inventory_window != null and _inventory_window.visible:
		_inventory_window.close()

	for window: KoWindow in [_quest_menu_window, _quest_talk_window, 
			_npc_event_window, _market_bbs_window]:
		if window != null and window.visible:
			window.close()

	_per_trade_enter_wait_my_decision(other_id)




func _per_trade_enter_wait_my_decision(other_id: int) -> void :
	if not users.has(other_id):
		send_trade_agree(false)
		return

	_per_trade_other_id = other_id
	_per_trade_other_name = str(users[other_id].get("name", ""))
	_per_trade_state = PerTradeState.WAIT_FOR_MY_DECISION_AGREE_OR_DISAGREE
	_per_trade_post(GameData.text(IDS_PERSONAL_TRADE_PERMIT)
		%[my_name, str(users[other_id].get("name", ""))], 
		KoMessageBox.MB_YESNO, "trade_permit")
	_per_trade_secure_code_begin()





func _per_trade_enter_wait(other_name: String, other_id: int) -> void :
	_per_trade_other_id = other_id
	_per_trade_other_name = other_name
	_per_trade_state = PerTradeState.WAIT_FOR_REQ
	_per_trade_post(GameData.text(IDS_PERSONAL_TRADE_FMT_WAIT)
		%[my_name, other_name], KoMessageBox.MB_CANCEL, "trade_wait")
	_per_trade_secure_code_begin()



func _per_trade_bbs_request(other_name: String, other_id: int) -> void :
	if _shop_window != null and _shop_window.visible:
		return
	if not KoPerTradeRules.can_request(_per_trade_phase()):
		return

	var stall_refusal: = KoRequestBlockRules.merchant_refusal_of(_own_stall_active(), merchants.has(other_id))
	if stall_refusal != KoRequestBlockRules.REFUSAL_NONE:
		_trade_refused(other_id, stall_refusal)
		return

	_system_message(other_name + GameData.text(IDS_PERSONAL_TRADE_REQUEST), 
		NOTICE_COLOR)
	send_trade_request(other_id, false)
	if _npc_event_window != null and _npc_event_window.visible:
		_npc_event_window.close()
	_per_trade_enter_wait(other_name, other_id)




func _per_trade_post(message: String, style: int, action: String) -> void :
	_per_trade_close_box()
	_ask(action, message, style)


func _per_trade_close_box() -> void :
	if _messages != null:
		_messages.close_behaviours(PER_TRADE_BOXES)




func _per_trade_secure_code_begin() -> void :
	if _moving:
		_toggle_move_continuous()
	if _inventory_window != null and _inventory_window.visible:
		_inventory_window.close()
	if _dropped_item_window != null and _dropped_item_window.visible:
		_dropped_item_window.close()
	if _trade_window != null:
		_trade_window.reset_view()



func _per_trade_leave(result: PerTradeResult) -> void :
	if not KoPerTradeRules.can_leave(_per_trade_phase(), int(result)):
		return
	match result:
		PerTradeResult.MY_CANCEL:
			send_trade_cancel()
			_per_trade_complete_cancel()
			_per_trade_finalize()
		PerTradeResult.MY_DISAGREE:
			send_trade_agree(false)
			_per_trade_finalize()
		PerTradeResult.OTHER_DISAGREE:
			_system_message(GameData.text(IDS_OTHER_PER_TRADE_ID_NO), ERROR_COLOR)
			_per_trade_finalize()




func _per_trade_proceed(my_agree: bool) -> void :
	if not KoPerTradeRules.can_proceed(_per_trade_phase(), my_agree):
		return
	if my_agree:
		send_trade_agree(true)
	_per_trade_close_box()
	_per_trade_core_start()




func _per_trade_core_start() -> void :
	_per_trade_state = PerTradeState.NORMAL
	if _trade_window != null:
		_trade_window.set_ui_visible(true)
		_trade_window.set_names(my_name, _per_trade_other_name)
		_trade_window.enter(inventory, gold)
		for index in mini(inventory.size(), KoTradeWindow.INVENTORY_SLOTS):
			inventory[index] = _empty_item_slot()
		_update_inventory()

	if _skill_tree_window != null and _skill_tree_window.visible:
		_skill_tree_window.close()



	if _trade_auto_offer and _trade_window != null:
		_trade_auto_offer = false
		for index in KoTradeWindow.INVENTORY_SLOTS:
			if not _trade_window.inventory_items[index].is_empty():
				_write("Takasa sunuluyor: yuva %d" % index)
				_trade_window.offer_for_test(index)
				break


func _empty_item_slot() -> Dictionary:
	return {"id": 0, "durability": 0, "count": 0, "flag": 0, "time_remaining": 0}



func _per_trade_leave_window() -> void :

	_set_server_wait(false)
	var items: = _trade_window.leave()
	for index in mini(items.size(), inventory.size()):
		var slot: = _empty_item_slot()
		slot.merge(items[index], true)
		inventory[index] = slot
	_update_inventory()


func _per_trade_complete_success() -> void :
	if _trade_window == null or not _trade_window.parked:
		return
	_trade_window.complete_success()
	_per_trade_leave_window()




func _per_trade_complete_cancel() -> void :
	if _trade_window == null or not _trade_window.parked:
		return
	gold += _trade_window.money_my
	_trade_window.return_offers()
	_per_trade_leave_window()


func _per_trade_finalize() -> void :
	_per_trade_state = PerTradeState.NONE
	if _trade_window != null and _trade_window.visible:
		_trade_window.close()
	_per_trade_close_box()
	if _trade_edit_dialog != null and _trade_edit_dialog.visible:
		_trade_edit_dialog.set_quantity(0)
		_trade_edit_dialog.close_dialog()




func _on_trade_close_pressed() -> void :
	if _per_trade_state == PerTradeState.NORMAL\
	or _per_trade_state == PerTradeState.MY_TRADE_DECISION_DONE:
		_per_trade_leave(PerTradeResult.MY_CANCEL)






func _on_trade_decide_pressed() -> void :
	if _per_trade_state != PerTradeState.NORMAL or _trade_window == null:
		return
	_per_trade_post(GameData.text(IDS_PER_TRADE_DECIDE_CONFIRM), 
		KoMessageBox.MB_YESNO, "trade_decide")




func _per_trade_my_decision() -> void :
	if _per_trade_state != PerTradeState.NORMAL or _trade_window == null:
		return
	send_trade_decide()
	_trade_window.set_my_decided()
	_per_trade_state = PerTradeState.MY_TRADE_DECISION_DONE


func _per_trade_request_item_count_edit() -> void :
	if _per_trade_state != PerTradeState.NORMAL or _trade_edit_dialog == null:
		return
	_per_trade_state = PerTradeState.EDITTING
	_trade_edit_dialog.open(_trade_window, true)
	SoundMgr.play_gold_sound()

func _on_trade_edit_answered(accepted: bool) -> void :
	if accepted:
		_per_trade_item_count_edit_ok()
	else:
		_per_trade_item_count_edit_cancel()



func _per_trade_item_count_edit_ok() -> void :
	var offset: = _trade_edit_dialog.quantity()
	_per_trade_gold_backup = offset
	if offset <= 0 or offset > gold:
		return

	gold -= offset
	_update_inventory()
	_trade_window.set_money_inv(gold)
	_trade_window.set_money_my(_trade_window.money_my + offset)
	send_trade_add(Op.TRADE_SLOT_GOLD, GameData.ITEM_GOLD, offset)

	_trade_edit_dialog.set_quantity(0)
	_set_server_wait(true)
	_per_trade_state = PerTradeState.NORMAL
	_trade_window.item_kind = KoTradeWindow.ItemKind.MONEY
	_trade_edit_dialog.close_dialog()
	SoundMgr.play_gold_sound()


func _per_trade_item_count_edit_cancel() -> void :
	_trade_edit_dialog.set_quantity(0)
	_per_trade_state = PerTradeState.NORMAL
	_trade_edit_dialog.close_dialog()
	SoundMgr.play_gold_sound()


func _on_trade_count_edit_requested() -> void :
	if _countable_edit != null:
		_countable_edit.open_for(_trade_window, 
			KoCountableItemEdit.Caller.PER_TRADE, "PER_TRADE_MY", false)



func _on_countable_edit_answered(accepted: bool) -> void :
	match _countable_edit.caller:
		KoCountableItemEdit.Caller.PER_TRADE:
			if _countable_edit.caller_district != "PER_TRADE_MY"\
			or _trade_window == null:
				return
			if accepted:

				if _trade_window.item_count_ok(_countable_edit.quantity()):
					_countable_edit.close_dialog()
			else:
				_trade_window.item_count_cancel()
				_countable_edit.close_dialog()
		KoCountableItemEdit.Caller.TRANSACTION:
			_shop_count_answered(accepted)
		KoCountableItemEdit.Caller.WARE_HOUSE:
			if not _countable_edit.ware_gold:
				if _warehouse_window == null:
					return
				if accepted:

					_warehouse_window.item_count_ok(_countable_edit.quantity())
				else:
					_warehouse_window.item_count_cancel()
				return
			var to_ware: = _countable_edit.caller_district == "TRADE_MY"
			if not to_ware and _countable_edit.caller_district != "TRADE_NPC":
				return
			if accepted:
				_ware_gold_ok(to_ware)
			else:
				_ware_gold_cancel()





func _recv_trade_add(result: int) -> void :
	if _trade_window == null:
		return
	_set_server_wait(false)
	if result != 0:
		return

	if _trade_window.item_kind == KoTradeWindow.ItemKind.MONEY:
		gold += _per_trade_gold_backup
		_update_inventory()
		_trade_window.set_money_inv(gold)
		_trade_window.set_money_my(_trade_window.money_my - _per_trade_gold_backup)
	else:
		_trade_window.revert_add()



func _recv_trade_done(reader: PacketReader) -> void :
	if reader.u8() != 1:


		if users.has(_per_trade_other_id):
			_system_message(GameData.text(IDS_PER_TRADE_FAIL), Color.WHITE)
			_system_message(GameData.text(IDS_ITEM_TOOMANY_OR_HEAVY), ERROR_COLOR)
		_per_trade_complete_cancel()
		_per_trade_finalize()
		return


	gold = reader.u32()
	_update_inventory()

	var count: = reader.i16()
	for _i in count:
		var pos: = reader.u8()
		var item_id: = reader.u32()
		var item_count: = reader.i16()
		var durability: = reader.i16()
		if _trade_window != null:
			_trade_window.done_item_move(pos, item_id, item_count, durability)



	_per_trade_complete_success()
	_per_trade_finalize()



func _recv_trade_blocked(other_id: int, reason: int) -> void :
	_trade_refused(other_id, reason)
	_per_trade_complete_cancel()
	_per_trade_finalize()



func _trade_refused(other_id: int, reason: int) -> void :
	if KoRequestBlockRules.trade_refusal_carries_name(reason):
		_output_request_refused(other_id, KoRequestBlockRules.trade_refusal_text(reason))
	else:
		_system_message(GameData.text(KoRequestBlockRules.trade_refusal_text(reason)), ERROR_COLOR)



func _output_request_refused(other_id: int, text_id: int) -> void :
	var line: = GameData.text(text_id)
	if users.has(other_id):
		line = "%s %s" % [str(users[other_id].get("name", "")), line]
	_system_message(line, ERROR_COLOR)



func _recv_trade_cancel() -> void :
	if users.has(_per_trade_other_id):
		_system_message(GameData.text(IDS_OTHER_PER_TRADE_CANCEL)
			%str(users[_per_trade_other_id].get("name", "")), ERROR_COLOR)
	_per_trade_complete_cancel()
	_per_trade_finalize()





func send_trade_request(id: int, near: bool) -> void :
	var writer: = PacketWriter.new(Op.WIZ_EXCHANGE)
	writer.u8(Op.SP_TRADE_REQ)
	writer.i16(id)
	writer.u8(1 if near else 2)
	Net.send(writer)


func send_trade_agree(accept: bool) -> void :
	var writer: = PacketWriter.new(Op.WIZ_EXCHANGE)
	writer.u8(Op.SP_TRADE_AGREE)
	writer.u8(1 if accept else 0)
	Net.send(writer)



func send_trade_add(inventory_pos: int, item_id: int, count: int) -> void :
	var writer: = PacketWriter.new(Op.WIZ_EXCHANGE)
	writer.u8(Op.SP_TRADE_ADD)
	writer.u8(inventory_pos)
	writer.u32(item_id)
	writer.u32(count)
	Net.send(writer)


func send_trade_decide() -> void :
	var writer: = PacketWriter.new(Op.WIZ_EXCHANGE)
	writer.u8(Op.SP_TRADE_DECIDE)
	Net.send(writer)


func send_trade_cancel() -> void :
	var writer: = PacketWriter.new(Op.WIZ_EXCHANGE)
	writer.u8(Op.SP_TRADE_CANCEL)
	Net.send(writer)





func _recv_party(reader: PacketReader) -> void :
	match reader.u8():
		Op.SP_PARTY_PERMIT:
			_recv_party_permit(reader)
		Op.SP_PARTY_INSERT:
			_recv_party_insert(reader)
		Op.SP_PARTY_REMOVE:
			_recv_party_remove(reader)
		Op.SP_PARTY_DESTROY:

			_clear_party_members()
			_system_message(GameData.text(IDS_PARTY_DESTROY))
		Op.SP_PARTY_HP_CHANGE:
			_recv_party_hp(reader)
		Op.SP_PARTY_LEVEL_CHANGE:
			_recv_party_field(reader, "level", true)
		Op.SP_PARTY_CLASS_CHANGE:
			_recv_party_field(reader, "class", false)
		Op.SP_PARTY_STATUS_CHANGE:
			_recv_party_status(reader)
		Op.SP_PARTY_PROMOTE:
			_recv_party_promote(reader.i16())
		Op.SP_PARTY_BLOCK_SET:

			_system_message(GameData.text(KoRequestBlockRules.state_text(
				KoRequestBlockRules.Kind.PARTY, reader.u8() != 0)), NOTICE_COLOR)
		Op.SP_PARTY_BUFF_END:
			_recv_party_buff_end(reader)





func _recv_party_buff_end(reader: PacketReader) -> void :
	var member: = reader.i16()
	var buff_type: = reader.u8()
	var reason: = reader.u8()
	if _debug_skill:
		_write("PARTI etki bitti id=%d tur=%d neden=%d" % [member, buff_type, reason])
	_tracker_party_buff_until.erase("%d:%d" % [member, buff_type])
	_genie_on_party_buff_end(member, buff_type, reason)
func _recv_party_permit(reader: PacketReader) -> void :
	var id: = reader.i16()
	if id == KoPartyRules.INVITE_WITHDRAWN:


		_party_invite_pending = false
		if _messages != null:
			_messages.close_behaviours([PARTY_INVITE_BOX])
		return
	var name: = reader.text2()
	if id < 0:
		return

	_party_invite_pending = true
	_ask(PARTY_INVITE_BOX, name + GameData.text(IDS_PARTY_PERMIT), KoMessageBox.MB_YESNO)





func _recv_party_insert(reader: PacketReader) -> void :
	var id: = reader.i16()
	if id < 0:


		var refusal: = GameData.text(KoPartyRules.result_text(id))
		if KoPartyRules.refusal_carries_name(id):
			refusal = "%s %s" % [reader.text2(), refusal]
		_system_message(refusal)


		_party_invites_out = maxi(_party_invites_out - 1, 0)
		_update_party_buttons()
		_send_next_party_invite()
		return

	reader.u8()
	var name: = reader.text2()
	var max_hp: = reader.i16()
	var hp: = reader.i16()
	var level: = reader.u8()
	var member_class: = reader.i16()
	var max_mp: = reader.i16()
	var mp: = reader.i16()
	reader.u8()


	if not _party_member(id).is_empty():
		return




	if KoPartyRules.seats_self_first(party_members.is_empty(), _party_invites_out, id == my_id):
		party_members.append({
			"id": my_id, "name": my_name, "level": my_level, "class": my_class, 
			"hp": self.hp, "max_hp": self.max_hp, "mp": self.mp, "max_mp": self.max_mp, 
			"suffer_hp": _my_suffering[0], "suffer_etc": _my_suffering[1], "suffer_slow": _my_suffering[2], 
		})
	if id != my_id:
		_party_invites_out = maxi(_party_invites_out - 1, 0)


	_genie_forget_member(id)



	party_members.append({
		"id": id, "name": name, "level": level, "class": member_class, 
		"hp": hp, "max_hp": max_hp, "mp": mp, "max_mp": max_mp, 
		"suffer_hp": false, "suffer_etc": false, "suffer_slow": false, 
	})

	if id != my_id:
		_system_message(name + GameData.text(IDS_PARTY_INSERT))
	_update_party()
	_send_next_party_invite()





func _send_next_party_invite() -> void :
	if _pending_party_invites.is_empty():
		return
	var name: = _pending_party_invites[0]
	_pending_party_invites.remove_at(0)
	send_party_create(name)
	_write("Parti daveti gonderildi: " + name)




func _recv_party_remove(reader: PacketReader) -> void :
	var id: = reader.i16()
	if id == my_id:
		_system_message(GameData.text(IDS_PARTY_DESTROY))
		_clear_party_members()
		return


	_genie_forget_member(id)

	for index in party_members.size():
		if party_members[index]["id"] == id:
			_system_message(party_members[index]["name"]
				+ GameData.text(IDS_PARTY_LEAVE))
			party_members.remove_at(index)
			_update_party()
			return

	_update_party_buttons()


func _recv_party_hp(reader: PacketReader) -> void :
	var member: = _party_member(reader.i16(), true)
	var max_hp: = reader.i16()
	var hp: = reader.i16()
	var max_mp: = reader.i16()
	var mp: = reader.i16()

	if member.is_empty():
		return

	member.merge({"hp": hp, "max_hp": max_hp, "mp": mp, "max_mp": max_mp}, true)



	if _party_window != null:
		_party_window.update_member_health(party_members.find(member), 
			hp, max_hp, mp, max_mp)
const SUFFER_KEYS: = {
	KoStatusRules.STATUS_DAMAGE_OVER_TIME: "suffer_hp", 
	KoStatusRules.STATUS_CURSED: "suffer_etc", 
	KoStatusRules.STATUS_SLOWED: "suffer_slow", 
}






func _recv_party_status(reader: PacketReader) -> void :
	var member: = _party_member(reader.i16(), true)
	var status: = reader.u8()
	var suffer: = reader.u8() != 0
	if member.is_empty() or not SUFFER_KEYS.has(status):
		return

	member[SUFFER_KEYS[status]] = suffer
	if _debug_skill:
		_write("PARTI durum id=%d tur=%d acik=%s" % [int(member["id"]), 
			status, str(suffer)])
	if _party_window != null:
		_party_window.update_members(party_members)
	_refresh_target_suffering()
var _my_suffering: Array[bool] = [false, false, false]






const SLOW_MARK_KEY: = "slow_mark_until"




func _note_slow_mark(skill_id: int, target: int, data: Array[int]) -> void :
	if not users.has(target) or data.size() <= KoSkillRules.TYPE4_DATA_SPEED\
	or not GameData.skill_tables(skill_id).has(4):
		return
	var record: Dictionary = users[target]
	var before: = float(record.get(SLOW_MARK_KEY, 0.0))
	var until: = KoSkillRules.slow_mark_until(before, _now(), 
		int(GameData.skill_type(skill_id, 4).get("buff_type", 0)), data[KoSkillRules.TYPE4_DATA_RESULT], 
		data[KoSkillRules.TYPE4_DATA_DURATION], data[KoSkillRules.TYPE4_DATA_SPEED])
	if until == before:
		return
	record[SLOW_MARK_KEY] = until
	if target == target_id:
		_refresh_target_suffering()


func _slow_marked(id: int) -> bool:
	if not users.has(id) or not (users[id] as Dictionary).has(SLOW_MARK_KEY):
		return false
	var avatar: = _built_avatar_of(id)
	if avatar is KoCharacter and (avatar as KoCharacter).is_dying():
		return false
	return KoSkillRules.slow_mark_holds(float(users[id][SLOW_MARK_KEY]), _now())


func _expire_target_slow_mark() -> void :
	var record: Dictionary = users.get(target_id, {})
	if record.has(SLOW_MARK_KEY) and not _slow_marked(target_id):
		record.erase(SLOW_MARK_KEY)
		_refresh_target_suffering()



func _recv_my_status(reader: PacketReader) -> void :
	var status: = reader.u8()
	var suffer: = reader.u8() != 0
	if not KoStatusRules.is_status(status):
		return

	_my_suffering[status - 1] = suffer
	if _debug_skill:
		_write("DURUM tur=%d acik=%s" % [status, str(suffer)])
	_refresh_my_suffering()


func _clear_my_suffering() -> void :
	_my_suffering.fill(false)
	_refresh_my_suffering()

func _refresh_my_suffering() -> void :
	if _state_bar != null:
		_state_bar.set_suffering(KoStatusRules.bar_for(
			_my_suffering[0], _my_suffering[1], _my_suffering[2]))
	_refresh_target_suffering()



func _refresh_target_suffering() -> void :
	if _target_bar == null:
		return

	var bar: = KoStatusRules.Bar.NORMAL
	if target_id == my_id:
		bar = KoStatusRules.bar_for(_my_suffering[0], _my_suffering[1], _my_suffering[2])
	else:
		var member: = _party_member(target_id, true)
		if not member.is_empty():
			bar = KoStatusRules.bar_for(bool(member.get("suffer_hp", false)), 
				bool(member.get("suffer_etc", false)), bool(member.get("suffer_slow", false)))
		else:
			bar = KoStatusRules.bar_for(false, false, _slow_marked(target_id))
	_target_bar.set_suffering(bar)




func _recv_party_field(reader: PacketReader, field: String, is_byte: bool) -> void :
	var member: = _party_member(reader.i16(), true)
	var value: = reader.u8() if is_byte else reader.i16()

	if not member.is_empty():
		member[field] = value

		if field == "class" and _party_window != null:
			_party_window.update_members(party_members)
func _party_member(id: int, first_only: bool = false) -> Dictionary:
	for index in party_members.size():
		if first_only and index >= Op.MAX_PARTY_SIZE:
			break
		if party_members[index]["id"] == id:
			return party_members[index]
	return {}



func _play_regen_fx() -> void :
	if _fx == null:
		return
	_fx.stop_mine()
	if Session.nation == Op.NATION_KARUS:
		_fx.trigger(my_id, -1, KoFx.FXID_REGEN_KARUS, my_id, -1)
	elif Session.nation == Op.NATION_ELMORAD:
		_fx.trigger(my_id, -1, KoFx.FXID_REGEN_ELMORAD, my_id, -1)





var _party_promote_id: = -1

func _request_party_promote() -> void :
	var condition: = _party_condition()
	var index: = int(condition["member_index"])
	var member: Dictionary = party_members[index] if index >= 0 else {}
	var member_id: = int(member.get("id", -1))
	if not KoPartyRules.can_promote(bool(condition["leader"]), member_id == my_id, index >= 0):
		_system_message(GameData.text(IDS_PARTY_PROMOTE_NO_TARGET), NOTICE_COLOR)
		return

	_party_promote_id = member_id
	_ask("party_promote", GameData.text(IDS_PARTY_PROMOTE_CONFIRM) % str(member.get("name", "")), 
		KoMessageBox.MB_YESNO)


func send_party_promote() -> void :
	if _party_promote_id < 0:
		return
	var writer: = PacketWriter.new(Op.WIZ_PARTY)
	writer.u8(Op.SP_PARTY_PROMOTE)
	writer.i16(_party_promote_id)
	Net.send(writer)
	_party_promote_id = -1




func _recv_party_promote(id: int) -> void :
	for index in party_members.size():
		if int(party_members[index].get("id", -1)) == id:
			var before: = party_members.duplicate()
			for seat in party_members.size():
				party_members[seat] = before[KoPartyRules.seat_after_promote(seat, index)]
			_system_message(GameData.text(IDS_PARTY_PROMOTED) % str(party_members[0].get("name", "")), NOTICE_COLOR)
			break
	_update_party()



func send_request_block(kind: KoRequestBlockRules.Kind, blocked: bool) -> void :
	var party: = kind == KoRequestBlockRules.Kind.PARTY
	var writer: = PacketWriter.new(Op.WIZ_PARTY if party else Op.WIZ_EXCHANGE)
	writer.u8(Op.SP_PARTY_BLOCK_SET if party else Op.SP_TRADE_BLOCK_SET)
	writer.u8(1 if blocked else 0)
	Net.send(writer)

func _clear_party_members() -> void :
	party_members.clear()

	_genie_forget_party()
	_update_party()


	_my_party_leader = false

	_party_invites_out = 0

func _update_party() -> void :
	if _party_window != null:
		_party_window.update_members(party_members)
	_refresh_party_name_colors()
	_update_party_buttons()
	_refresh_target_suffering()
func _on_party_member_clicked(index: int) -> void :
	var id: = int(party_members[index].get("id", -1))\
	if index < party_members.size() else -1
	_target_select(-1 if id == my_id else id)


func send_party_permit(accept: bool) -> void :
	if not _party_invite_pending:
		return

	_party_invite_pending = false
	var writer: = PacketWriter.new(Op.WIZ_PARTY)
	writer.u8(Op.SP_PARTY_PERMIT)
	writer.u8(1 if accept else 0)
	Net.send(writer)




func send_party_create(name: String) -> bool:
	if name.is_empty() or name.length() > 20:
		return false
	var condition: = _party_condition()
	if condition["member"] and not condition["leader"]:
		return false

	var writer: = PacketWriter.new(Op.WIZ_PARTY)
	writer.u8(Op.SP_PARTY_INSERT if party_members.size() >= 2 else Op.SP_PARTY_CREATE)
	writer.text2(name)
	Net.send(writer)




	_party_invites_out += 1
	return true



func _party_invite_and_report(name: String) -> void :
	var sent: = send_party_create(name)
	_system_message(name + GameData.text(IDS_PARTY_INVITE if sent else IDS_PARTY_INVITE_FAILED), 
		NOTICE_COLOR)





func send_party_remove() -> void :
	var removed: = _party_remove_id
	_party_remove_id = KoPartyRules.REMOVE_NOBODY

	if removed == KoPartyRules.REMOVE_NOBODY or not KoPartyRules.is_party(party_members.size()):
		return

	var writer: = PacketWriter.new(Op.WIZ_PARTY)
	writer.u8(Op.SP_PARTY_REMOVE)
	writer.i16(removed)
	Net.send(writer)



func _recv_time(reader: PacketReader) -> void :
	var year: = reader.i16()
	var month: = reader.i16()
	var day: = reader.i16()
	var hour: = reader.i16()
	var minute: = reader.i16()


	if _sky != null:
		_sky.set_game_time(year, month, day, hour, minute)



func _recv_game_start(_reader: PacketReader) -> void :
	var writer: = PacketWriter.new(Op.WIZ_GAMESTART)
	writer.u8(Op.GAMESTART_LOADED)
	Net.send(writer)

	in_world = true
	_write("Dunyaya girildi.")
	_write("Ses: %d kayit." % SoundMgr.sound_count())
	if _fx != null:
		_write("Efekt: %d paket yuklendi." % _fx.bundle_count())



	if _pending_weather.size() == 2:
		var weather: = _pending_weather.duplicate()
		_pending_weather.clear()
		_write("Hava: tur %d, yuzde %d" % [weather[0], weather[1]])
		if _sky != null:
			_sky.set_weather(weather[0], weather[1])
		if _weather != null:
			_weather.set_weather(weather[0], weather[1])



	if _pending_game_time.size() == 2:
		var game_time: = _pending_game_time.duplicate()
		_pending_game_time.clear()
		_write("Oyun saati: %02d:%02d" % [game_time[0], game_time[1]])
		if _sky != null:
			_sky.set_game_time(0, 0, 0, game_time[0], game_time[1])


	if _pending_bag_move.size() == 2:
		var swap: = _pending_bag_move.duplicate()
		_pending_bag_move.clear()
		_write("Canta: yuva %d -> %d (esya %d)" % [swap[0], swap[1], 
			int(inventory[swap[0]].get("id", 0))])
		_inv_ops_something(KoInventory.AREA_BAG, swap[0], 
			KoInventory.AREA_BAG, swap[1])


	if _pending_stat > 0:
		var stat_type: = _pending_stat
		_pending_stat = 0
		_write("Ozellik puani: %s (%d puan kaldi)" % [
			STAT_ORDER[stat_type - 1], bonus_points])
		send_point_change(stat_type)


	if _pending_clan_create != "":
		var clan_name: = _pending_clan_create
		_pending_clan_create = ""
		_write("Klan kuruluyor: " + clan_name)
		send_knights_create(clan_name)


	if _pending_friend != "":
		var friend_name: = _pending_friend
		_pending_friend = ""
		_write("Arkadas ekleniyor: " + friend_name)
		_send_friend_name(Op.FRIEND_ADD, friend_name)

	_send_next_party_invite()

	if _pending_trade_request >= 0:
		_target_select(_pending_trade_request)
		_request_trade_with_target()
		_write("Takas istegi gonderildi: id %d" % _pending_trade_request)
		_pending_trade_request = -1

	if _pending_chat != "":


		if _chat_window != null:
			_chat_window.submit(_pending_chat)
		else:
			send_chat(Op.CHAT_NORMAL, _pending_chat)
		_write("Sohbete yazildi: " + _pending_chat)
		_pending_chat = ""

	if not _pending_mall_buys.is_empty() and _mall_buy_test_done:
		_mall_buy_next()

	if _pending_clan_symbol_file != "":
		send_knights_mark_version_req()
	if _pending_whisper != "":
		var parts: = _pending_whisper.split(":", false)
		var whisper_test: = _whisper_open(parts[0])
		if whisper_test != null:
			_whisper_activate(whisper_test)
		_write("PM penceresi acildi: " + parts[0])
		if parts.size() > 1 and whisper_test != null:

			whisper_test.send_text(parts[1])
			_write("PM gonderildi: " + parts[1])
		_pending_whisper = ""

	if not _pending_open.is_empty():

		for window_name in _pending_open:
			_on_command(window_name)
		_pending_open.clear()



	if _goto_target != Vector3.ZERO and not _stand_still:
		_set_move_target_pos(Vector3(_goto_target.x, 
			_terrain.height_at(_goto_target.x, _goto_target.z), _goto_target.z))

	if not _pending_acts.is_empty():
		var acts: = _pending_acts.duplicate()
		_pending_acts.clear()
		_run_acts(acts)





func _recv_my_info(reader: PacketReader) -> void :

	_release_myself()

	my_id = reader.i16()
	if _fx != null:
		_fx.local_id = my_id
	my_name = reader.text1()

	var x: = reader.coord()
	var z: = reader.coord()
	var y: = reader.coord_y()

	Session.nation = reader.u8()
	my_race = reader.u8()
	my_class = reader.i16()
	my_face = reader.u8()
	my_hair = reader.u8()
	my_rank = reader.u8()
	my_title = reader.u8()
	my_level = reader.u8()

	_level_prev = my_level


	bonus_points = reader.u16()
	max_exp = reader.u32()
	exp = reader.u32()
	loyalty = reader.u32()
	loyalty_monthly = reader.u32()
	reader.u8()

	var clan_id: = reader.i16()
	var duty: = reader.u8()
	var alliance: = reader.i16()
	reader.u8()
	var clan_name: = reader.text1()
	var clan_grade: = reader.u8()
	var clan_rank: = reader.u8()
	var mark_version: = reader.i16()
	var cape_id: = reader.i16()



	knights_duty = duty
	_clan_symbols.told(clan_id, mark_version)
	_knights_info_set(clan_id, clan_name, clan_grade, clan_rank)
	alliance_id = alliance
	if clan_id > 0:
		my_cape = cape_id
	_update_knights_info()

	max_hp = reader.i16()
	hp = reader.i16()
	max_mp = reader.i16()
	mp = reader.i16()

	_sent_casts.forget_mana()


	for stat_name in STAT_ORDER:
		stats[stat_name] = reader.u8()
		stat_bonuses[stat_name] = reader.u8()

	attack = reader.i16()
	defense = reader.i16()
	for resist_name in RESIST_ORDER:
		resists[resist_name] = reader.u8()
	if _debug_skill:
		_write("GIRIS toplamlari saldiri=%d savunma=%d direnc=%s" % [attack, defense, str(resists)])

	gold = reader.u32()

	my_authority = reader.u8()
	_build_gm_pm_watch()


	my_np_total_rank = reader.u8()
	my_np_monthly_rank = reader.u8()
	_refresh_rank_symbol(my_id)

	skill_points.clear()
	for _i in 9:
		skill_points.append(reader.u8())
	_update_skill_tree()



	skill_bar.clear()
	if _hotkey_bar != null:
		_hotkey_bar.set_slots(skill_bar)
		_hotkey_bar.set_page(0)
	send_skill_data_load()

	equipped = _read_item_array(reader, EQUIP_SLOT_COUNT)



	_move_timer = _move_send_interval
	_rotate_timer = ROTATE_PACKET_INTERVAL
	_yaw_sent = 0.0



	_update_state_bar(true, true)
	_update_party()

	inventory = _read_item_array(reader, INVENTORY_SLOT_COUNT)


	var premium: = KoPremiumRules.read_myinfo(reader)
	_set_premium(int(premium["type"]), int(premium["seconds"]))
	_premium_heard = false
	reader.u8()
	reader.u32()

	_update_inventory()
	_refresh_skill_usability()



	_my_sound_plug = _equipped_id(ITEM_SLOT_HAND_RIGHT)
	if _my_sound_plug <= 0:
		_my_sound_plug = maxi(_equipped_id(ITEM_SLOT_HAND_LEFT), 0)
	_apply_player_model()

	_write("Karakter: %s (id %d, seviye %d, %d/%d can)" % [
		my_name, my_id, my_level, hp, max_hp])



	if (Settings.user_run == 1 and not running) or (Settings.user_run == 0 and running):
		_toggle_run()
	_view_point_change(_opening_viewpoint())

	_init_player_position(Vector3(x, y, z))
	_regenerate_player_collision()


	_clear_world()


	if _command_list != null:
		_command_list.create_categories(my_authority == Op.AUTHORITY_MANAGER)



func _release_myself() -> void :
	running = false
	_move_continuous = false
	_target_or_pos_move = false
	_move_target_id = -1
	attacking = false
	sitting = false
	need_party = false
	_stun_release()
	_attack_time_recent = _now()
	_object_target_id = 0
	dead = false
	_move_delta = 1.0
	_attack_delta = 1.0
	my_cape = -1
	zone_ability_type = Op.ZONE_ABILITY_PVP
	zone_invaded = false
	can_trade_other_nation = false
	can_talk_other_nation = false



func _view_point_change(view_point: int) -> void :
	if view_point < ViewPoint.BACKWARD or view_point > ViewPoint.THIRD_PERSON:
		var current: = clampi(_viewpoint, ViewPoint.BACKWARD, ViewPoint.THIRD_PERSON)
		view_point = current + 1
		if view_point > ViewPoint.THIRD_PERSON:
			view_point = ViewPoint.BACKWARD
	_viewpoint = view_point



func _read_item_array(reader: PacketReader, count: int) -> Array:
	var slots: Array = []
	for _i in count:
		slots.append({
			"id": reader.u32(), 
			"durability": reader.i16(), 
			"count": reader.i16(), 
			"flag": reader.u8(), 
			"time_remaining": reader.i16(), 
		})
	return slots



func _apply_player_model() -> void :
	if my_race <= 0:
		return



	_refresh_inventory_model()




	if transform_look > 0:
		_apply_transform_model()
		return

	var character: = KoCharacter.new()
	if not character.load_model(my_race, true):
		character.queue_free()
		_write("Oyuncu modeli yok (irk %d). Donusturucu: model --looks %d --player"
			%[my_race, my_race])
		return

	character.strike_frame.connect(_on_player_strike_frame)
	character.attack_continue = _attack_target_valid



	character.set_face(my_face)
	character.set_hair(my_hair)


	_equip_hands(character, equipped, ITEM_SLOT_HAND_RIGHT, ITEM_SLOT_HAND_LEFT)
	_equip_armor(character, equipped, my_race)
	_apply_clan_look(character, knights_id, knights_grade, knights_rank)


	_apply_cape_symbol(character, knights_id)
	character.set_rank(my_rank)
	character.attach_cape(my_race, my_cape)
	_apply_event_looks(my_id, character)
	character.set_hands(_equipped_id(ITEM_SLOT_HAND_RIGHT), 
		_equipped_id(ITEM_SLOT_HAND_LEFT))
	_set_player_sound(character)



	for slot in equipped.size():
		character.set_durability(slot, int(equipped[slot].get("durability", 0)))

	for spec in _pending_durability:
		character.set_durability(int(spec[0]), int(spec[1]))
	character.play_animation(character.idle_animation())
	add_child(character)

	var previous: = _player
	_player = character
	_apply_operator_view(my_id)
	previous.queue_free()

	_sync_ani_deltas()

	if _plug_dump:
		_dump_plugs.call_deferred(character)









func _refresh_player_equipment() -> void :
	var character: = _player as KoCharacter


	if character != null and transform_look > 0 and transform_kind == KoTransformRules.Kind.DISGUISE:
		_redress_inventory_model()
		return
	if character == null or transform_look > 0 or character.look_id != my_race:
		_apply_player_model()
		return

	_redress_inventory_model()


	for slot: int in [ITEM_SLOT_HAND_RIGHT, ITEM_SLOT_HAND_LEFT]:
		var item_id: = maxi(_equipped_id(slot), 0)
		if character.set_part_item(slot, item_id, my_race):
			_apply_weapon_fx(character, KoCharacter.PLUG_POS_RIGHTHAND
				if slot == ITEM_SLOT_HAND_RIGHT else KoCharacter.PLUG_POS_LEFTHAND, item_id)


	_equip_armor(character, equipped, my_race)

	character.set_hands(maxi(_equipped_id(ITEM_SLOT_HAND_RIGHT), 0), 
		maxi(_equipped_id(ITEM_SLOT_HAND_LEFT), 0))


	for slot in equipped.size():
		character.set_durability(slot, int(equipped[slot].get("durability", 0)))



func _redress_inventory_model() -> void :
	if _inventory_model == null:
		return
	var redressed: = _inventory_model.redress(my_race, func(character: KoCharacter) -> void :
		for slot: int in [ITEM_SLOT_HAND_RIGHT, ITEM_SLOT_HAND_LEFT]:
			character.set_part_item(slot, maxi(_equipped_id(slot), 0), my_race)
		_equip_armor(character, equipped, my_race))
	if not redressed:
		_refresh_inventory_model()




func _refresh_inventory_model() -> void :
	if _inventory_model == null:
		return

	_inventory_model.cape_id = my_cape
	_inventory_model.rank = my_rank
	_inventory_model.cape_symbol = _clan_symbols.texture_of(knights_id)
	_inventory_model.rebuild(my_race, func(character: KoCharacter) -> void :
		character.set_face(my_face)
		character.set_hair(my_hair)
		_dress_copy(character, my_race))



func _dress_copy(character: KoCharacter, race: int) -> void :
	for plug_position: int in [KoCharacter.PLUG_POS_RIGHTHAND, KoCharacter.PLUG_POS_LEFTHAND]:
		var item_id: = _equipped_id(ITEM_SLOT_HAND_RIGHT
			if plug_position == KoCharacter.PLUG_POS_RIGHTHAND else ITEM_SLOT_HAND_LEFT)
		if item_id > 0:
			character.attach_plug(item_id, plug_position)
	_equip_armor(character, equipped, race)
	character.attach_clan_addon(race, 0 if knights_id <= 0 else knights_grade)



func _dump_plugs(character: KoCharacter) -> void :
	await get_tree().process_frame
	for attachment in character.get_plugs():
		var instance: = attachment.get_child(0) as MeshInstance3D
		var box: AABB = instance.global_transform * instance.mesh.get_aabb()
		_write("PLUG kemik=%d %s" % [attachment.bone_idx, 
			character.skeleton.get_bone_name(attachment.bone_idx)])
		_write("  yerel=%s" % instance.transform)
		_write("  dunya kutu konum=%s boyut=%s" % [box.position, box.size])
		_write("  karakter=%s" % character.global_transform.origin)




static func _look_item(items: Array, index: int) -> int:
	if index < 0 or index >= items.size():
		return 0
	return int(items[index].get("id", 0))

func _equip_hands(character: KoCharacter, items: Array, 
		right_index: int, left_index: int) -> void :
	for plug_position in [KoCharacter.PLUG_POS_RIGHTHAND, KoCharacter.PLUG_POS_LEFTHAND]:
		var index: = right_index if plug_position == KoCharacter.PLUG_POS_RIGHTHAND\
		else left_index
		if index < 0 or index >= items.size():
			continue
		var item_id: int = items[index].get("id", 0)
		if item_id > 0 and character.attach_plug(item_id, plug_position):
			_apply_weapon_fx(character, plug_position, item_id)









const WEAPON_PLUG_FX: = {
	KoItemGlowRules.Element.FIRE: [KoFx.FXID_SWORD_FIRE_MAIN, KoFx.FXID_SWORD_FIRE_TAIL, 4294967040], 
	KoItemGlowRules.Element.ICE: [KoFx.FXID_SWORD_ICE_MAIN, KoFx.FXID_SWORD_ICE_TAIL, 4278190335], 
	KoItemGlowRules.Element.LIGHTNING: [KoFx.FXID_SWORD_LIGHTNING_MAIN, KoFx.FXID_SWORD_LIGHTNING_TAIL, 4294967295], 
	KoItemGlowRules.Element.POISON: [KoFx.FXID_SWORD_POISON_MAIN, KoFx.FXID_SWORD_POISON_TAIL, 4294902015], 
}
const TRACE_COLOR_DEFAULT: = 4294967295

func _apply_weapon_fx(character: KoCharacter, plug_position: int, item_id: int) -> void :
	if _fx == null:
		return
	var element: = KoItemGlowRules.item_glow_element(item_id)



	var fx_1534: = KoItemGlowRules.element_fx_1534(item_id, element)
	if fx_1534 == 0:
		element = KoItemGlowRules.Element.NONE
	if not WEAPON_PLUG_FX.has(element):
		character.clear_plug_fx(plug_position)
		if _debug_skill and item_id != 0:
			_write("SILAH FX esya=%d yuva=%d element yok: efekt kaldirildi" % [item_id, plug_position])
		return

	var fx: Array = WEAPON_PLUG_FX[element]
	var main_fx: = int(fx[0])
	var tail_fx: = int(fx[1])
	if fx_1534 > 0:
		main_fx = fx_1534
		tail_fx = fx_1534 + 1
	var source: Dictionary = _fx.plug_fx_source(main_fx)
	if source.is_empty():
		character.set_plug_fx(plug_position, {}, null, [], TRACE_COLOR_DEFAULT)
		return

	var extent: = character.plug_fx_extent(plug_position)
	var tails: = _fx.plug_tail_bundles(tail_fx, KoFx.MAX_FXTAIL - 1, 
		(extent.z + extent.y) * 0.7)
	var applied: = character.set_plug_fx(plug_position, source["part"], source["texture"], 
		tails, int(fx[2]))
	if _debug_skill:
		_write("SILAH FX esya=%d yuva=%d ana=%d kuyruk=%d olcek=%.2f iz=%x kuruldu=%s" % [
			item_id, plug_position, main_fx, tails.size(), 
			(extent.z + extent.y) * 0.7, int(fx[2]), applied])









var skill_bar: Array[int] = []

var skill_points: Array[int] = []





var _recast_times: Dictionary = {}
var _non_action_recast_times: Dictionary = {}




var _held_gap_set_at: = -1.0

var _potion_group_time: = 0.0



var _hp_scroll_wait_time: = 0.0


var _magic_id: = -1
var _casting_time: = 0.0


var _arrow_read_start: = -1.0



var _magic_auto_shot: = false
var _auto_shot_press: = false


var _auto_shot_far_said: = -1.0



var _magic_target: = -1
var _magic_target_pos: = Vector3.ZERO



var _skill_delay: = 0.0














var _queued_skill_id: = -1
var _queued_skill_age: = 0.0

func _queue_skill(skill_id: int) -> void :
	if _debug_skill and _queued_skill_id != skill_id:
		_write("SIRA alindi beceri=%d" % skill_id)
	_queued_skill_id = skill_id
	_queued_skill_age = 0.0

func _clear_skill_queue(reason: String) -> void :
	if _queued_skill_id <= 0:
		return
	if _debug_skill:
		_write("SIRA silindi (%s) beceri=%d" % [reason, _queued_skill_id])
	_queued_skill_id = -1
	_queued_skill_age = 0.0



func _tick_skill_queue(delta: float) -> void :
	if _queued_skill_id <= 0:
		return




	var locked: = _is_skill_locked()
	var gate: = _type_gate_left(_queued_skill_id, GameData.skill(_queued_skill_id))
	_queued_skill_age = KoSkillRules.queued_skill_age_after(_queued_skill_age, delta, not locked)
	if dead:
		_clear_skill_queue("olum")
	elif _stunned:
		_clear_skill_queue("sersem")
	elif _moving and KoSkillRules.queued_skill_drops_on_move(int(GameData.skill(_queued_skill_id).get("cast_time", 0))):
		_clear_skill_queue("hareket")
	elif _zone_loading or _per_trading() or _merchant_locked():
		_clear_skill_queue("bolge / takas / tezgah")
	elif not KoSkillRules.is_queued_skill_fresh(_queued_skill_age):
		_clear_skill_queue("sure")
	elif not locked and gate <= 0.0:
		var skill_id: = _queued_skill_id
		_queued_skill_id = -1
		if _debug_skill:
			_write("SIRA atildi beceri=%d hedef=%d bekledi=%.2f" % [skill_id, target_id, 
				_queued_skill_age])
		_msg_send_magic_process(target_id, skill_id)








var _own_cast_fail_echoes: Array = []




var _non_action_casting: = false
var _non_action_cast_time: = 0.0
var _non_action_magic_id: = 0
var _non_action_magic_target: = -1




var _stunned: = false
var _stun_time: = 0.0
const STUN_TIME: = KoSkillRules.STUN_SECONDS



var _sleep_magic_ids: Dictionary = {}





func _clear_skill_cooldown(skill_id: int) -> void :
	_recast_times.erase(skill_id)
	_non_action_recast_times.erase(skill_id)

	if KoSkillRules.shares_hp_scroll_wait(skill_id):
		_hp_scroll_wait_time = 0.0

func _set_skill_cooldown(skill_id: int, entry: Dictionary) -> void :

	if _is_recovery_item(skill_id, entry):
		_potion_group_time = KoSkillRules.POTION_GROUP_COOLDOWN
		_potion_group_owner = skill_id


	if KoSkillRules.shares_hp_scroll_wait(skill_id):
		_hp_scroll_wait_time = KoSkillRules.HP_SCROLL_SHARED_WAIT


	if KoSkillRules.holds_early_use(skill_id):
		_held_gap_set_at = _now()


	var interval: = KoSkillRules.type_interval(_is_instant_heal(skill_id, entry))
	for slot: int in _type_gap_slots(skill_id, entry):
		if slot != KoSkillRules.NO_GAP_SLOT:
			_type_gate_times[slot] = interval
			_type_gate_totals[slot] = interval
			_type_gate_owners[slot] = skill_id

	var seconds: = _own_cooldown_seconds(skill_id, entry)
	if seconds <= 0.0:
		return

	if int(entry.get("anim_start", -1)) > 0:
		_recast_times[skill_id] = seconds
	else:
		_non_action_recast_times[skill_id] = seconds



func _own_cooldown_seconds(skill_id: int, entry: Dictionary) -> float:
	var type3: = GameData.skill_type(skill_id, 3)
	return KoSkillRules.own_cooldown_seconds(int(entry.get("cooldown", 0)), int(entry.get("type1", 0)), 
		int(entry.get("target", 0)), int(type3.get("dura_damage", 0)), int(type3.get("duration", 0)))



func _tick_skill_timers(delta: float) -> void :

	var held_tick: = delta if _held_gap_set_at < 0.0 else KoSkillRules.timer_tick(delta, _now() - _held_gap_set_at)
	for map in [_recast_times, _non_action_recast_times]:
		for id in map.keys():
			var left: float = float(map[id]) - (held_tick if KoSkillRules.holds_early_use(int(id)) else delta)
			if left < 0.0:
				map.erase(id)
			else:
				map[id] = left

	for table in _type_gate_times.size():
		var step: = held_tick if KoSkillRules.holds_early_use(_type_gate_owners[table]) else delta
		_type_gate_times[table] = maxf(_type_gate_times[table] - step, 0.0)

	_potion_group_time = maxf(_potion_group_time - delta, 0.0)
	_hp_scroll_wait_time = maxf(_hp_scroll_wait_time - delta, 0.0)
	_skill_delay = maxf(_skill_delay - delta, 0.0)


	if not _in_spell_stance():
		_cast_tail_locks = true
		_cast_tail_holds_attack = true
	_arrow_window = maxf(_arrow_window - delta, 0.0)
	_move_tap_window = maxf(_move_tap_window - delta, 0.0)


	_sent_casts.expire(_now())



	if not _own_cast_fail_echoes.is_empty():
		_own_cast_fail_echoes = KoSkillRules.own_fail_echoes_alive(_own_cast_fail_echoes, _now())

	if _stunned:
		_stun_time -= delta
		if _stun_time <= 0.0:
			_stun_release()



	if _magic_id > 0:
		if _arrow_read_start >= 0.0:
			_casting_time += KoSkillRules.arrow_read_tick(delta, _now() - _arrow_read_start)
		else:
			_casting_time += delta

	_tick_non_action(delta)



func _is_recovery_item(skill_id: int, entry: Dictionary) -> bool:
	var type3: = GameData.skill_type(skill_id, 3)
	return not type3.is_empty() and KoSkillRules.is_recovery_item(skill_id, 
		int(entry.get("type1", 0)), int(entry.get("target", 0)), 
		int(type3.get("dd_type", 0)), int(type3.get("start_damage", 0)), 
		int(type3.get("dura_damage", 0)))


func _type_gap_slots(skill_id: int, entry: Dictionary) -> Array[int]:
	return KoSkillRules.type_gap_slots(skill_id, int(entry.get("type1", 0)), int(entry.get("type2", 0)), 
		_is_instant_heal(skill_id, entry))


func _is_instant_heal(skill_id: int, entry: Dictionary) -> bool:
	var type3: = GameData.skill_type(skill_id, 3)
	return not type3.is_empty() and KoSkillRules.is_instant_heal(skill_id, 
		int(entry.get("type1", 0)), int(entry.get("target", 0)), int(entry.get("cast_time", 0)), 
		int(entry.get("cooldown", 0)), int(type3.get("dd_type", 0)), 
		int(type3.get("start_damage", 0)))



func _is_casting() -> bool:
	if _magic_id > 0 or _stunned or _skill_delay > 0.0:
		return true
	return _in_spell_stance()



func _auto_attack_held() -> bool:
	if _magic_id > 0 or _stunned or _skill_delay > 0.0:
		return true
	return _in_spell_stance() and _cast_tail_holds_attack

func _in_spell_stance() -> bool:
	return _player is KoCharacter and (_player as KoCharacter).action_state\
	== KoCharacter.ActionState.SPELLMAGIC




var _cast_tail_locks: = true


var _cast_tail_holds_attack: = true









var _arrow_window: = 0.0



var _arrow_chain_read: = false



var _arrow_taken_back: = -1




var _move_tap_window: = 0.0




func _arrow_tail_held() -> bool:
	return KoSkillRules.move_in_arrow_chain(_arrow_window, _magic_id > 0 and _arrow_chain_read) and not genie_running



func _reading_arrow() -> bool:
	return _magic_id > 0 and GameData.skill_tables(_magic_id).has(2)




func _reading_warp() -> bool:
	return _magic_id > 0 and GameData.skill_tables(_magic_id).has(KoSkillRules.WARP_SKILL_TABLE)





















func _note_step(was_moving: bool, delta: float, path_move: = false) -> void :
	if not _moving or was_moving:
		return
	if _magic_id == 107515:
		return
	if _magic_id > 0 and not _stunned and GameData.skill_tables(_magic_id).has(2):
		var entry: = GameData.skill(_magic_id)
		if KoSkillRules.step_comes_after_release(_casting_time, _read_seconds(entry, _attack_delta), delta):
			if _debug_skill:
				_write("BUYU adim okun cikis karesinde: once atis beceri=%d gecen=%.3f" % [_magic_id, 
					_casting_time + delta])
			_success_cast(entry)
		else:
			_release_drawn_arrow("hareket")
	var chain: = _arrow_tail_held()
	var again: = KoSkillRules.read_taken_back_before(_arrow_taken_back, _magic_id)
	if not chain or _magic_id <= 0:
		return
	if KoSkillRules.move_takes_back_read(_magic_auto_shot, path_move, again):
		_step_takes_back_read()
	elif _debug_skill:
		_write("BUYU hareket zincir okumasini geri almaz (%s): okuma bozulur, beceri siraya donmez beceri=%d gecen=%.3f" % [
			"oyuncu basisi" if not _magic_auto_shot else ("ayni okuma ikinci kez" if again else "yol hareketi"), 
			_magic_id, _casting_time])







func _release_drawn_arrow(cause: String) -> void :
	if _magic_id <= 0 or _stunned or genie_running or not (_player is KoCharacter):
		return
	var entry: = GameData.skill(_magic_id)
	if not GameData.skill_tables(_magic_id).has(2):
		return
	var body: = _player as KoCharacter
	var drawn: = KoSkillRules.arrow_drawn_seconds(_read_seconds(entry, _attack_delta), 
		KoSkillRules.shoots_quarrel(body.hand_class(true), body.hand_class(false)))
	if _casting_time < drawn:
		return
	if _debug_skill:
		_write("BUYU gerilmis ok erken birakildi (%s) beceri=%d gecen=%.3f gerildi=%.3f" % [cause, _magic_id, 
			_casting_time, drawn])
	_success_cast(entry)








func _step_takes_back_read() -> void :
	if _debug_skill:
		_write("BUYU adim okun ardindan: R okumasi geri alindi beceri=%d gecen=%.3f" % [_magic_id, _casting_time])
	_arrow_taken_back = _magic_id
	_fail_cast(true)
	_arrow_window = KoSkillRules.ARROW_STEP_WINDOW
	_attack_time_recent = minf(_attack_time_recent, _now() - _archery_interval())



func _queue_lock_left_min() -> float:
	if _magic_id > 0:
		return maxf(_read_seconds(GameData.skill(_magic_id), _attack_delta) - _casting_time, 0.0)
	return _skill_delay





func _arrow_press_lock_left() -> float:
	if _magic_id <= 0:
		return _skill_delay
	var entry: = GameData.skill(_magic_id)
	var arrow: = int(entry.get("flying_fx", 0)) != 0 and GameData.skill_tables(_magic_id).has(2)
	return _queue_lock_left_min() + KoSkillRules.gap_after_cast(_cast_leaves_no_gap(_magic_id, entry), arrow)



func _reading_auto_shot() -> bool:
	return _magic_id > 0 and _magic_auto_shot and not _stunned and not genie_running and _player is KoCharacter






func _auto_shot_gives_way() -> void :
	_release_drawn_arrow("beceri basisi")
	if _magic_id <= 0:
		return
	if _debug_skill:
		_write("BUYU R okumasi ok becerisi basisina yol verdi (gerilmeden) beceri=%d gecen=%.3f" % [_magic_id, _casting_time])
	_fail_cast(true)
	_attack_time_recent = minf(_attack_time_recent, _now() - _archery_interval())





func _own_recast_lock_left(skill_id: int, entry: Dictionary) -> float:
	var gated: = _type_gap_slots(skill_id, entry).any( func(slot: int) -> bool: return slot != KoSkillRules.NO_GAP_SLOT)
	return KoSkillRules.own_recast_lock_left(_queue_lock_left_min(), 
		KoSkillRules.gap_after_cast(_cast_leaves_no_gap(skill_id, entry), false), 
		KoSkillRules.type_interval(_is_instant_heal(skill_id, entry)) if gated else 0.0, 
		int(entry.get("cast_time", 0)) / 10.0)



func _queued_skill_ready(pressed: int) -> bool:
	return _queued_skill_id > 0 and _queued_skill_id != pressed\
	and float(_recast_times.get(_queued_skill_id, 0.0)) <= _queue_lock_left_min()



var _sent_casts: = KoSentCasts.new()



func _is_skill_locked() -> bool:
	if _magic_id > 0 or _stunned or _skill_delay > 0.0:
		return true
	return _in_spell_stance() and _cast_tail_locks


func _is_rapid_spell(skill_id: int, entry: Dictionary) -> bool:
	return KoSkillRules.is_rapid_spell(skill_id, int(entry.get("type1", 0)), 
		int(entry.get("target", 0)), int(entry.get("cast_time", 0)), int(entry.get("cooldown", 0)))


func _is_read_heal(skill_id: int, entry: Dictionary) -> bool:
	var type3: = GameData.skill_type(skill_id, 3)
	return not type3.is_empty() and KoSkillRules.is_read_heal(skill_id, 
		int(entry.get("type1", 0)), int(entry.get("target", 0)), int(entry.get("cast_time", 0)), 
		int(type3.get("dd_type", 0)), int(type3.get("start_damage", 0)), 
		int(type3.get("dura_damage", 0)))


func _is_drain_spell(skill_id: int, entry: Dictionary) -> bool:
	var type3: = GameData.skill_type(skill_id, 3)
	return not type3.is_empty() and KoSkillRules.is_drain_spell(skill_id, int(entry.get("type1", 0)), 
		int(entry.get("target", 0)), int(entry.get("cast_time", 0)), int(type3.get("dd_type", 0)))


func _is_mage_attack_spell(skill_id: int, entry: Dictionary) -> bool:
	return KoSkillRules.is_mage_attack_spell(skill_id, int(entry.get("type1", 0)), 
		int(entry.get("target", 0)), int(entry.get("cast_time", 0)))


func _is_stealth_skill(skill_id: int, entry: Dictionary) -> bool:
	return KoSkillRules.is_stealth_skill(skill_id, int(entry.get("type1", 0)))



func _is_priest_read_skill(skill_id: int, entry: Dictionary) -> bool:
	return KoSkillRules.is_priest_read_skill(skill_id, int(entry.get("cast_time", 0)))


func _is_warp_skill(skill_id: int, entry: Dictionary) -> bool:
	return KoSkillRules.is_warp_skill(skill_id, int(entry.get("type1", 0)))


func _cast_leaves_no_gap(skill_id: int, entry: Dictionary) -> bool:
	return KoSkillRules.cast_leaves_no_gap(_is_rapid_spell(skill_id, entry), 
		_is_read_heal(skill_id, entry), _is_drain_spell(skill_id, entry))



func _cast_leaves_no_lock(skill_id: int, entry: Dictionary) -> bool:
	return KoSkillRules.cast_leaves_no_lock(_cast_leaves_no_gap(skill_id, entry), 
		_is_mage_attack_spell(skill_id, entry), _is_stealth_skill(skill_id, entry), 
		_is_priest_read_skill(skill_id, entry), _is_warp_skill(skill_id, entry))





func _set_cast_tail(skill_id: int, entry: Dictionary) -> void :
	_cast_tail_locks = not _cast_leaves_no_lock(skill_id, entry)
	_cast_tail_holds_attack = KoSkillRules.cast_tail_holds_attack(_is_drain_spell(skill_id, entry))



func _stun(seconds: float) -> void :
	_clear_skill_queue("sersem")
	_stunned = true
	_stun_time = seconds
	_stop_auto_attack()
	_command_move_stop()

func _stun_release() -> void :
	_stunned = false
	_stun_time = 0.0


func _recv_magic(reader: PacketReader) -> void :
	var stage: = reader.u8()



	if stage == Op.MAGIC_DURATION_EXPIRED:
		var buff_type: = reader.u8()
		if _debug_skill:
			_write("MAGIC bitti tur=%d" % buff_type)


		if buff_type == Op.DURATION_EXPIRED_STEALTH or buff_type == Op.DURATION_EXPIRED_EYES:
			_remove_stealth_skill(int(reader.u32()))
			return
		_remove_type4(buff_type)
		if _debug_skill:
			_write("TIP4 bitti tur=%d carpan=%.2f" % [buff_type, _buff_speed])
		if _buff_bar != null:
			_buff_bar.remove_type(buff_type)
		return


	if stage == Op.MAGIC_ITEM_BUFF_STATE:
		_recv_item_buff_state(reader)
		return


	if stage == Op.MAGIC_HP_SCROLL_WAIT:
		_hp_scroll_wait_time = float(reader.u16())
		if _debug_skill:
			_write("HP SCROLL bekleme kalan=%.0f" % _hp_scroll_wait_time)
		return




	if stage == Op.MAGIC_CANCEL_TRANSFORMATION:
		_recv_cancel_transformation(reader)
		return

	if stage == Op.MAGIC_FAIL_TRANSFORMATION:
		_recv_fail_transformation(reader)
		return

	if stage == Op.MAGIC_TRANSFORM_LIST:
		_recv_transform_list(reader)
		return

	if stage == Op.MAGIC_TYPE4_EXTEND:
		return

	var skill_id: = reader.u32()
	var source: = reader.i16()
	var target: = reader.i16()

	var data: Array[int] = []
	for _i in 6:
		data.append(reader.i16())

	if _debug_skill:
		_write("MAGIC al asama=%d beceri=%d kaynak=%d hedef=%d veri=%s"
			%[stage, skill_id, source, target, str(data)])

	match stage:
		Op.MAGIC_CASTING:
			_recv_magic_casting(skill_id, source, target)
		Op.MAGIC_FLYING:
			_recv_magic_flying(skill_id, source, target, data)
		Op.MAGIC_EFFECTING:
			_recv_magic_effecting(skill_id, source, target, data)
		Op.MAGIC_FAIL:
			_recv_magic_fail(skill_id, source, target, data)

		Op.MAGIC_SLEEP_END:
			_end_sleep(target)




func _end_sleep(id: int) -> void :
	if not _sleep_magic_ids.has(id):
		return

	_sleep_magic_ids.erase(id)
	if _fx != null:
		_fx.stop(id, KoFx.FXID_SLEEP, 0, true)




func _recv_magic_flying(skill_id: int, source: int, target: int, 
		data: Array[int]) -> void :


	if source == my_id:
		_sent_casts.answer(skill_id, target)
		return

	if source < 0 or _alive_record(source).is_empty():
		return

	var entry: = GameData.skill(skill_id)
	if entry.is_empty():
		return

	_stop_cast_fx(entry, source)




	_remote_spell_end(skill_id, entry, source, true)

	_launch_flying(skill_id, entry, source, target, Vector3.INF, data[3])











func _recv_magic_casting(skill_id: int, source: int, target: int) -> void :

	if source < 0 or source == my_id or _alive_record(source).is_empty():
		return

	var entry: = GameData.skill(skill_id)
	if entry.is_empty():
		return


	if npcs.has(source):
		var npc_avatar: = _avatar_of(source)
		if npc_avatar is KoCharacter and not (npc_avatar as KoCharacter).is_dying():
			var npc: = npc_avatar as KoCharacter
			_face_avatar(npc, my_id)
			npc.target_id = target

			_genie_on_monster_hit(source, target)
			npc.apply_movement_state(false)
			npc.magic_animation = int(entry.get("anim_start", -1))
			if _is_hostile_between(source, my_id):
				npc.play_attack()
		if _debug_skill:
			_write("NPC_BUYU kaynak=%d beceri=%d hedef=%d bana=%s" % [
				source, skill_id, target, str(target == my_id)])
		if target == my_id:
			_mob_casting(skill_id, entry, source)
		return



	_play_cast_fx(skill_id, entry, source)
	var avatar: = _avatar_of(source)
	if avatar is KoCharacter:
		var caster: = avatar as KoCharacter
		caster.target_id = target
		caster.apply_movement_state(false)
		_begin_cast(source, caster, skill_id, entry, _read_seconds(entry, caster.attack_speed_delta))



	if int(entry.get("target", 0)) == SKILL_TARGET_ENEMY_ONLY and not _unseen(source):
		_play_battle_music()



func _recv_magic_effecting(skill_id: int, source: int, target: int, 
		data: Array[int]) -> void :


	_note_slow_mark(skill_id, target, data)

	var entry: = GameData.skill(skill_id)
	if entry.is_empty():
		if source != my_id and _avatar_of(source) == null and target == my_id:
			_effecting_unseen_caster(skill_id, data)
		return
	var tables: = GameData.skill_tables(skill_id)
	if tables.has(4) and KoSkillRules.type4_landed(
			data[KoSkillRules.TYPE4_DATA_RESULT], data[KoSkillRules.TYPE4_DATA_DURATION]):
		var landed_buff_type: int = int(GameData.skill_type(skill_id, 4).get("buff_type", 0))
		var landed_duration: float = float(data[KoSkillRules.TYPE4_DATA_DURATION])
		if landed_buff_type > 0 and not _party_member(target).is_empty():
			_tracker_party_buff_until["%d:%d" % [target, landed_buff_type]] = _now() + landed_duration

	if source != my_id and _avatar_of(source) == null:
		if target == my_id:
			_effecting_unseen_caster(skill_id, data)
		return







	_remote_spell_end(skill_id, entry, source, false)


	if source == my_id and int(entry.get("flying_fx", 0)) == 0:
		_sent_casts.answer(skill_id, target)


	if not (source == my_id and _reading_with_cast_fx(entry)):
		_stop_cast_fx(entry, source)

	var avatar: = _avatar_of(source) if source != my_id else _player



	if tables.has(6):
		_apply_transform(skill_id, source, data)
		return









	if tables.has(1):
		if source != my_id and avatar is KoCharacter\
		and (target == my_id or _avatar_of(target) != null)\
		and not _alive_record(source).is_empty():
			var caster: = avatar as KoCharacter
			_face_avatar(caster, target)
			caster.enter_spell_state()
			var act0: = int(GameData.skill_type(skill_id, 1).get("act0", -1))

			var motion: = caster.skill_motion(GameData.skill_animation(skill_id, act0, 
				caster.hand_class(true), caster.hand_class(false)), _aims_at_enemy(entry)) if act0 >= 0 else -1
			if motion >= 0:
				caster.play_strike(motion)








	if source == my_id and tables.has(4) and KoSkillRules.type4_landed(
			data[KoSkillRules.TYPE4_DATA_RESULT], data[KoSkillRules.TYPE4_DATA_DURATION]):
		_genie_support_answer(skill_id, target, KoGenieRules.SUPPORT_LANDED,
			float(data[KoSkillRules.TYPE4_DATA_DURATION]))








	if target == my_id and not dead and tables.has(4) and KoSkillRules.type4_landed(
			data[KoSkillRules.TYPE4_DATA_RESULT], data[KoSkillRules.TYPE4_DATA_DURATION]):
		_apply_type4(skill_id, data[KoSkillRules.TYPE4_DATA_SPEED])
		if _debug_skill:
			_write("TIP4 beceri=%d sure=%d hiz=%d carpan=%.2f" % [skill_id, 
				data[KoSkillRules.TYPE4_DATA_DURATION], data[KoSkillRules.TYPE4_DATA_SPEED], _buff_speed])


		if _buff_bar != null:
			_buff_bar.add_buff(skill_id, int(GameData.skill_type(skill_id, 4).get("buff_type", 0)), 
				float(data[KoSkillRules.TYPE4_DATA_DURATION]))



	if target == my_id and not dead and tables.has(3):
		_effecting_type3(skill_id, data[KoSkillRules.TYPE3_DATA_STUN])


	if target == my_id and tables.has(9):
		_effecting_type9(skill_id)


	if tables.has(7):
		_effecting_type7(skill_id, target, data[Op.MAGIC_TYPE7_DATA_SLEPT])



	var skill_target: = int(entry.get("target", 0))
	if int(entry.get("flying_fx", 0)) != 0\
	and (skill_target < SKILL_TARGET_AREA_ENEMY or skill_target > SKILL_TARGET_AREA):
		return

	if _fx == null:
		return




	var ground_fx: = _is_area_ground_target_fx(entry)
	if target == -1:
		if ground_fx:
			_fx.trigger_skill_at(skill_id, source, 0, int(entry.get("target_fx", 0)), 
				Vector3(data[0], data[1], data[2]))
	elif not ground_fx:


		_fx.trigger_skill(skill_id, source, 0, int(entry.get("target_fx", 0)), target, 
			int(entry.get("target_part", 0)), 0, KoFx.MOVE_NONE, int(entry.get("cast_time", 0)), skill_id)





func _effecting_unseen_caster(skill_id: int, data: Array[int]) -> void :
	var tables: = GameData.skill_tables(skill_id)
	if tables.has(4) and not dead and KoSkillRules.type4_landed(
			data[KoSkillRules.TYPE4_DATA_RESULT], data[KoSkillRules.TYPE4_DATA_DURATION]):
		_apply_type4(skill_id, data[KoSkillRules.TYPE4_DATA_SPEED])
		if _buff_bar != null:
			_buff_bar.add_buff(skill_id, int(GameData.skill_type(skill_id, 4).get("buff_type", 0)), 
				float(data[KoSkillRules.TYPE4_DATA_DURATION]))
	if tables.has(3) and not dead:
		_effecting_type3(skill_id, data[KoSkillRules.TYPE3_DATA_STUN])
	if tables.has(9):
		_effecting_type9(skill_id)



func _recv_magic_fail(skill_id: int, source: int, target: int, 
		data: Array[int]) -> void :
	var entry: = GameData.skill(skill_id)
	var reason: = data[3]

	# Tracker diagnostics: isolate only the server's rejection of skill 107515.
	if source == my_id and skill_id == 107515:
		var fail_path := "user://skill_107515_fail.log"
		var fail_file := FileAccess.open(fail_path, FileAccess.WRITE_READ)
		if fail_file != null:
			fail_file.seek_end()
			fail_file.store_line("ticks=%d source=%d target=%d reason=%d detail=%d magic_id=%d casting_time=%.3f sent_casts=%d data=%s" % [
				Time.get_ticks_msec(), source, target, reason,
				data[4] if data.size() > 4 else -1,
				_magic_id, _casting_time, _sent_casts.count_of(skill_id), str(data)
			])
			fail_file.close()

	if entry.is_empty() or (source != my_id and _avatar_of(source) == null):
		return



	_remote_spell_end(skill_id, entry, source, false)



	if reason == Op.SKILLMAGIC_FAIL_KILLFLYING:
		_recv_kill_flying(skill_id, entry, source, target, data)
		return

	if reason != Op.SKILLMAGIC_FAIL_ATTACKZERO and reason != Op.SKILLMAGIC_FAIL_NOEFFECT\
	and reason != Op.SKILLMAGIC_FAIL_CASTING and reason != Op.SKILLMAGIC_FAIL_UNUSED:
		return


	if source == my_id and skill_id == _own_revival_skill:
		_own_revival_refused(reason, skill_id, entry, data[4])
		return



	var echo_at: = -1
	if source == my_id and reason == Op.SKILLMAGIC_FAIL_CASTING:
		echo_at = KoSkillRules.own_fail_echo_at(_own_cast_fail_echoes, skill_id, target == my_id)




	var hit_broke: = source == my_id and data[4] == KoSkillRules.FAIL_DETAIL_HIT_BROKE_READ
	if hit_broke and reason == Op.SKILLMAGIC_FAIL_CASTING:
		var action: = KoSkillRules.hit_broke_read_action(echo_at >= 0, _sent_casts.count_of(skill_id), 
			_magic_id == skill_id)
		if _debug_skill:
			_write("BUYU darbeyle bozuldu beceri=%d okunan=%d islem=%d" % [skill_id, _magic_id, action])
		if action == KoSkillRules.HIT_BROKE_ENDS_READ:
			_end_read_broken_by_hit(skill_id, entry)
		if action != KoSkillRules.HIT_BROKE_IS_ECHO:
			return




	var held: = source == my_id\
	and (reason == Op.SKILLMAGIC_FAIL_NOEFFECT or data[4] == KoSkillRules.FAIL_DETAIL_SAME_EFFECT)





	if source == my_id and genie_running and not held and not hit_broke\
	and (reason == Op.SKILLMAGIC_FAIL_CASTING or reason == Op.SKILLMAGIC_FAIL_UNUSED)\
	and KoGenieRules.refusal_counts(reason == Op.SKILLMAGIC_FAIL_CASTING, echo_at >= 0)\
	and not KoGenieRules.mana_refusal(reason == Op.SKILLMAGIC_FAIL_CASTING, _mana_left(), int(entry.get("mp", 0))):
		_genie_skill_refused(skill_id)




	if held:
		var held_tables: = GameData.skill_tables(skill_id)
		if held_tables.has(4):
			_genie_support_answer(skill_id, target, KoGenieRules.SUPPORT_ALREADY_HELD)
		elif held_tables.has(3):
			_genie_support_answer(skill_id, target, KoGenieRules.SUPPORT_HEAL_HELD, 
				float(GameData.skill_type(skill_id, 3).get("duration", 0)))



	if hit_broke and reason == Op.SKILLMAGIC_FAIL_UNUSED and GameData.skill_tables(skill_id).has(4):
		_genie_support_answer(skill_id, target, KoGenieRules.SUPPORT_BROKEN)





	if source == my_id and echo_at < 0\
	and KoSkillRules.own_fail_is_of_sent_cast(_sent_casts.count_of(skill_id)):
		_sent_casts.answer(skill_id, target)
		if not _reading_with_cast_fx(entry):
			_stop_cast_fx(entry, source)

		if reason == Op.SKILLMAGIC_FAIL_UNUSED:
			_clear_skill_cooldown(skill_id)
		if _debug_skill:
			_write("BUYU gonderilmis atis reddi beceri=%d neden=%d okunan=%d" % [skill_id, reason, _magic_id])
		_own_fail_message(reason, skill_id, entry, data[4])
		return



	if reason == Op.SKILLMAGIC_FAIL_UNUSED:
		_stop_cast_fx(entry, source)

		var caster: = _avatar_of(source) if source != my_id else _player
		if caster is KoCharacter and (source != my_id or (_magic_id == skill_id and not hit_broke)):
			(caster as KoCharacter).force_basic()
		if source != my_id:
			return
		if _magic_id == skill_id and not hit_broke:
			_magic_id = -1
			_casting_time = 0.0
		_clear_skill_cooldown(skill_id)
		if _debug_skill:
			_write("BUYU kullanilmadi beceri=%d neden=%d bekleme geri verildi" % [skill_id, reason])
		_own_fail_message(reason, skill_id, entry, data[4])
		return



	if echo_at >= 0:
		var silent: bool = _own_cast_fail_echoes[echo_at][1]
		_own_cast_fail_echoes.remove_at(echo_at)
		if _debug_skill:
			_write("BUYU yanki yutuldu beceri=%d kalan=%d okunan=%d sessiz=%s" % [skill_id, 
				_own_cast_fail_echoes.size(), _magic_id, str(silent)])
		if not silent:
			_system_message(GameData.text(IDS_SKILL_FAIL_CASTING), ERROR_COLOR)
		return

	_stop_cast_fx(entry, source)




	if reason != Op.SKILLMAGIC_FAIL_ATTACKZERO:
		var avatar: = _avatar_of(source) if source != my_id else _player
		if avatar is KoCharacter:
			(avatar as KoCharacter).force_basic()
			_spell_debug(source, "basarisiz %d" % reason, avatar as KoCharacter)

	if source != my_id:
		return



	_magic_id = -1
	_casting_time = 0.0
	_stand_up()
	_own_fail_message(reason, skill_id, entry, data[4])





func _end_read_broken_by_hit(skill_id: int, entry: Dictionary) -> void :
	_magic_id = -1
	_casting_time = 0.0
	if _in_spell_stance():
		(_player as KoCharacter).force_basic()
	_stop_cast_fx(entry, my_id)

	if GameData.skill_tables(skill_id).has(4):
		_genie_support_answer(skill_id, _magic_target, KoGenieRules.SUPPORT_BROKEN)
	_stand_up()
	_system_message(GameData.text(IDS_SKILL_FAIL_CASTING), ERROR_COLOR)





func _own_fail_message(reason: int, skill_id: int, entry: Dictionary, detail: int = 0) -> void :
	if detail == KoSkillRules.FAIL_DETAIL_HIT_BROKE_READ:
		_system_message(GameData.text(IDS_SKILL_FAIL_CASTING), ERROR_COLOR)
		return
	var detail_text: = KoSkillRules.fail_detail_text(detail)
	if detail_text != 0:
		_system_message(GameData.text(detail_text), ERROR_COLOR)
		return

	var named_text: = KoSkillRules.fail_detail_named_text(detail)
	if named_text != 0:
		_system_message(GameData.text(named_text) % entry.get("name", ""), ERROR_COLOR)
		return
	match reason:
		Op.SKILLMAGIC_FAIL_ATTACKZERO:
			_system_message(GameData.text(IDS_MSG_FMT_TARGET_ATTACK_FAILED)
				%entry.get("name", ""), ERROR_COLOR)
		Op.SKILLMAGIC_FAIL_NOEFFECT:

			var same: = GameData.skill_tables(skill_id).has(4)
			_system_message(GameData.text(IDS_SKILL_FAIL_SAME_EFFECT if same
				else IDS_SKILL_FAIL_EFFECTING) % entry.get("name", ""), ERROR_COLOR)
		Op.SKILLMAGIC_FAIL_UNUSED:
			_system_message(GameData.text(IDS_SKILL_FAIL_EFFECTING) % entry.get("name", ""), ERROR_COLOR)
		Op.SKILLMAGIC_FAIL_CASTING:
			_system_message(GameData.text(IDS_SKILL_FAIL_CASTING), ERROR_COLOR)




func _recv_kill_flying(skill_id: int, entry: Dictionary, source: int, 
		target: int, data: Array[int]) -> void :


	var idx: = data[4]
	if source == my_id or (target == my_id and npcs.has(source)):
		_flying_skills.erase(idx)
	elif _fx != null and not entry.is_empty():
		_fx.stop(source, int(entry.get("flying_fx", 0)), idx, false)

	if entry.is_empty():
		return




	if target == my_id:
		var tables: = GameData.skill_tables(skill_id)
		if tables.has(2) or (tables.has(3) and int(GameData.skill_type(skill_id, 3)
				.get("attribute", 0)) == KoSkillRules.LIGHTNING_ATTRIBUTE):
			_stand_up()

	if _fx == null:
		return

	if _has_record(target) or target == my_id:
		_fx.trigger_skill(skill_id, source, int(entry.get("target_part", 0)), int(entry.get("target_fx", 0)), 
			target, int(entry.get("target_part", 0)), 0, KoFx.MOVE_NONE, int(entry.get("cast_time", 0)), skill_id)
	else:
		_fx.trigger_skill_at(skill_id, source, 0, int(entry.get("target_fx", 0)), 
			Vector3(data[0], data[1], data[2]))




func _effecting_type3(skill_id: int, told_stun: int) -> void :
	var row: = GameData.skill_type(skill_id, 3)
	_stun_myself(skill_id, told_stun)

	var key: = Op.DURATION_EXPIRED_DAMAGE
	if int(row.get("start_damage", 0)) > 0\
	or (int(row.get("start_damage", 0)) == 0
			and int(row.get("dura_damage", 0)) > 0):
		key = Op.DURATION_EXPIRED_HEAL

	if key == Op.DURATION_EXPIRED_DAMAGE\
	and int(row.get("attribute", 0)) == SKILL_ATTRIBUTE_LIGHTNING:
		_stand_up()

	var duration: = float(row.get("duration", 0))
	if duration <= 0.0 or _buff_bar == null:
		return
	_buff_bar.add_buff(skill_id, key, duration, false)





func _effecting_type7(skill_id: int, target: int, applied: int) -> void :
	if applied <= 0 or not npcs.has(target):
		return

	_sleep_magic_ids[target] = skill_id

	if _fx != null:
		_fx.trigger(target, 0, KoFx.FXID_SLEEP, target, 0)




func _stun_myself(skill_id: int, told_stun: int) -> void :
	if not KoSkillRules.type3_stuns(
			int(GameData.skill_type(skill_id, 3).get("attribute", 0)), told_stun):
		return

	_stand_up()
	_stun(STUN_TIME)


const SKILL_ATTRIBUTE_LIGHTNING: = 3





var _move_delta: = 1.0
var _attack_delta: = 1.0






var _buff_speed: = 1.0
var _buff_attack_speed: = 1.0
var _buff_attack_speed_pct: = 0
var _buff_berserk_speed: = 0
var _buff_speed_pct: = 0
var _buff_speed2_pct: = 0
var _buff_ac: = 0


func _apply_attack_speed() -> void :
	_attack_delta /= _buff_attack_speed
	_buff_attack_speed = KoSkillRules.total_attack_speed(_buff_attack_speed_pct, _buff_berserk_speed) / 100.0
	_attack_delta *= _buff_attack_speed


func _apply_move_speed() -> void :
	_move_delta /= _buff_speed
	_buff_speed = KoSkillRules.effective_speed(_buff_speed_pct, _buff_speed2_pct) / 100.0
	_move_delta *= _buff_speed


var _buff_attack: = 0
var _buff_resists: Dictionary = {}



func _apply_type4(skill_id: int, packet_speed: int = 0) -> void :
	var row: = GameData.skill_type(skill_id, 4)
	if row.is_empty():
		return

	_type4_skills[int(row.get("buff_type", 0))] = skill_id






	match int(row.get("buff_type", 0)):
		Op.BUFF_ATTACK_SPEED:
			_buff_attack_speed_pct = int(row.get("attack_speed", 100))
			_apply_attack_speed()

		Op.BUFF_SPEED:
			_buff_speed_pct = KoSkillRules.type4_applied_speed(Op.BUFF_SPEED, packet_speed, 
				int(row.get("move_speed", 100)))
			_apply_move_speed()



		Op.BUFF_ATTACK_SPEED_ARMOR:
			_buff_berserk_speed = int(row.get("attack", 100))
			_apply_attack_speed()


		Op.BUFF_SPEED2:


			_buff_speed2_pct = KoSkillRules.type4_applied_speed(Op.BUFF_SPEED2, packet_speed, 
				int(row.get("move_speed", 100)))
			_apply_move_speed()


		Op.BUFF_MANA_ABSORB:
			pass

	_sync_ani_deltas()
	_update_state_bar()



func _remove_type4(buff_type: int) -> void :
	_type4_skills.erase(buff_type)



	match buff_type:
		Op.BUFF_ATTACK_SPEED:
			_buff_attack_speed_pct = 0
			_apply_attack_speed()

		Op.BUFF_SPEED:
			_buff_speed_pct = 0
			_apply_move_speed()

		Op.BUFF_ATTACK_SPEED_ARMOR:
			_buff_berserk_speed = 0
			_apply_attack_speed()

		Op.BUFF_SPEED2:
			_buff_speed2_pct = 0
			_apply_move_speed()

	_sync_ani_deltas()
	_update_state_bar()


var _type4_skills: Dictionary = {}


var _suspended_item_buffs: Dictionary = {}










var _my_stealth_state: = 0


var _stealth_eyes_radius: = 0



var _stealth_skills: Array = []


func _recv_stealth(reader: PacketReader) -> void :
	var on: = reader.u8() != 0
	var radius: = reader.i16()
	_stealth_eyes_radius = radius if on and radius > 0 else 0
	if _debug_skill:
		_write("GOZ yaricap=%d" % _stealth_eyes_radius)
	_tick_stealth_view()






var _my_operator_hidden: = false

func _operator_drawn(id: int) -> int:
	var authority: = my_authority
	var hidden: = _my_operator_hidden
	if id != my_id:
		var user: Dictionary = users.get(id, {})
		authority = int(user.get("authority", Op.AUTHORITY_USER))
		hidden = bool(user.get("operator_hidden", false))
	return KoOperatorVisibilityRules.drawn_for(authority == Op.AUTHORITY_MANAGER, hidden, 
		my_authority == Op.AUTHORITY_MANAGER)


func _unseen(id: int) -> bool:
	return _stealth_hidden(id) or (id != my_id and users.has(id)
		and _operator_drawn(id) == KoOperatorVisibilityRules.DRAWN_NOT)


func _apply_operator_view(id: int) -> void :
	var avatar: Node3D = _player if id == my_id else _user_avatars.get(id)
	if avatar is KoCharacter:
		(avatar as KoCharacter).operator_drawn = _operator_drawn(id)
	if id != my_id and target_id == id and _unseen(id):
		_clear_target()













var _watch_move: = false

var _move_send_interval: = KoMoveSendRules.SEND_INTERVAL
var _watch_totals: Dictionary = {}
var _watch_ids: Dictionary = {}
var _watch_now: = 0.0
var _watch_window: = 0.0
var _watch_frames: = 0
const WATCH_RUN_SPEED: = 4.5
const WATCH_CLASSES: Array[String] = ["eylem", "tutma", "hiz", "yuruyus", "uyumlu", "gorunmez"]

func _watch_group(is_player: bool) -> Dictionary:
	var group: = "oyuncu" if is_player else "yaratik"
	if not _watch_totals.has(group):
		var totals: = {"sure": 0.0, "yol": 0.0, "durkalk": 0, "paket": 0, "gec": 0, "enuzun": 0.0, 
			"enhiz": 0.0}
		for name: String in WATCH_CLASSES:
			totals[name] = 0.0
		_watch_totals[group] = totals
	return _watch_totals[group]

func _watch_state(id: int) -> Dictionary:
	if not _watch_ids.has(id):
		_watch_ids[id] = {"moving": false, "stop_time": -100.0, "packet": -1.0}
	return _watch_ids[id]

func _watch_packet(id: int, flag: int) -> void :
	var state: = _watch_state(id)
	var totals: = _watch_group(true)
	if flag != MOVE_FLAG_TELEPORT and (flag & 2) != 0 and float(state["packet"]) >= 0.0:
		var interval: = _watch_now - float(state["packet"])
		totals["paket"] = int(totals["paket"]) + 1
		totals["enuzun"] = maxf(float(totals["enuzun"]), interval)
		if interval > KoMoveSendRules.arrival_seconds():
			totals["gec"] = int(totals["gec"]) + 1
	state["packet"] = _watch_now if flag != MOVE_FLAG_STOP else -1.0

func _watch_step(id: int, entry: Dictionary, character: KoCharacter, is_player: bool, 
		start: Vector3, end: Vector3, dt: float) -> void :
	var moved: = Vector2(end.x - start.x, end.z - start.z).length()
	var moving: = moved > 0.0001
	var state: = _watch_state(id)
	var totals: = _watch_group(is_player)
	if moving and not bool(state["moving"]):
		if _watch_now - float(state["stop_time"]) < 0.6:
			totals["durkalk"] = int(totals["durkalk"]) + 1
	elif not moving and bool(state["moving"]):
		state["stop_time"] = _watch_now
	state["moving"] = moving
	if not moving:
		return

	totals["sure"] = float(totals["sure"]) + dt
	totals["yol"] = float(totals["yol"]) + moved
	var speed: = absf(float(entry.get("move_speed", 0.0)))
	totals["enhiz"] = maxf(float(totals["enhiz"]), speed)
	var kind: = "uyumlu"
	if not character.visible or character.is_animation_paused():
		kind = "gorunmez"
	elif character.action_state == KoCharacter.ActionState.SPELLMAGIC\
	or ( not is_player and character.action_state == KoCharacter.ActionState.ATTACK):
		kind = "eylem"
	elif character.is_blend_held():
		kind = "tutma"
	elif is_player and speed < KoRemoteMotion.stand_walk_speed(true, 0.0):
		kind = "yuruyus"
	elif is_player and absf(speed / WATCH_RUN_SPEED - 1.0) > 0.15:
		kind = "hiz"
	totals[kind] = float(totals[kind]) + moved

func _watch_tick(delta: float) -> void :
	_watch_now += delta
	_watch_window += delta
	_watch_frames += 1
	if _watch_window < 5.0:
		return
	var fps: = _watch_frames / _watch_window
	_watch_window = 0.0
	_watch_frames = 0
	for group: String in _watch_totals:
		var totals: Dictionary = _watch_totals[group]
		var line: = "IZLE t=%.0f fps=%.1f grup=%s sure=%.1f yol=%.1f" % [_watch_now, fps, group, 
			float(totals["sure"]), float(totals["yol"])]
		for name: String in WATCH_CLASSES:
			line += " %s=%.1f" % [name, float(totals[name])]
		line += " durkalk=%d paket=%d gec=%d enuzun=%.2f enhiz=%.1f" % [int(totals["durkalk"]), 
			int(totals["paket"]), int(totals["gec"]), float(totals["enuzun"]), float(totals["enhiz"])]
		_write(line)




func _stealth_hidden(id: int) -> bool:
	if id == my_id or not users.has(id):
		return false
	var user: Dictionary = users[id]
	if int(user.get("invisibility", 0)) == 0 or not user.has("position"):
		return false
	var same_nation: = int(user.get("nation", 0)) == Session.nation
	return not KoSkillRules.can_see_stealth(false, _is_party_member(id), same_nation, 
		my_authority == Op.AUTHORITY_MANAGER, float(_stealth_eyes_radius), 
		(_chr_position(id) - _position).length())





var _stealth_view_ids: Dictionary = {}



func _tick_stealth_view() -> void :
	if _player is KoCharacter:
		(_player as KoCharacter).stealth_state = _my_stealth_state

	for id: int in _stealth_view_ids.keys():
		if id == my_id or not users.has(id):
			_stealth_view_ids.erase(id)
			continue
		var state: = int(users[id].get("invisibility", 0))
		var avatar: Node3D = _user_avatars.get(id)
		if state == 0 and not (avatar is KoCharacter and (avatar as KoCharacter).stealth_state != 0):
			_stealth_view_ids.erase(id)
			continue

		var hidden: = _stealth_hidden(id)
		if avatar is KoCharacter:
			if _debug_skill and (avatar as KoCharacter).hidden_by_stealth != hidden:
				_write("GIZLI id=%d durum=%d sakli=%s" % [id, state, str(hidden)])
			(avatar as KoCharacter).stealth_state = state
			(avatar as KoCharacter).hidden_by_stealth = hidden
		if hidden and target_id == id:
			_clear_target()


		if hidden:
			_on_cast_target_lost(id, KoSkillRules.TARGET_LOSS_HIDDEN)





func _on_cast_target_lost(id: int, loss: int) -> void :
	if _magic_id > 0 and _magic_target == id:
		var reading: = GameData.skill(_magic_id)
		if KoSkillRules.reading_ends_with_target(loss, int(reading.get("type1", 0)), int(reading.get("target", 0))):
			if _debug_skill:
				_write("BUYU hedef yitti (%s) okuma kesildi beceri=%d hedef=%d gecen=%.2f" % [
					_target_loss_name(loss), _magic_id, id, _casting_time])
			_fail_cast()

	if _non_action_casting and _non_action_magic_target == id:
		var waiting: = GameData.skill(_non_action_magic_id)
		if not KoSkillRules.reading_ends_with_target(loss, int(waiting.get("type1", 0)), int(waiting.get("target", 0))):
			return
		if _debug_skill:
			_write("BUYU hedef yitti (%s) anlik beceri birakildi beceri=%d hedef=%d bekleme geri verildi" % [
				_target_loss_name(loss), _non_action_magic_id, id])


		_clear_skill_cooldown(_non_action_magic_id)
		if not waiting.is_empty():
			_stop_cast_fx(waiting, my_id)
		_non_action_casting = false
		_non_action_cast_time = 0.0
		_non_action_magic_id = 0
		_non_action_magic_target = -1


func _target_loss_name(loss: int) -> String:
	return "oldu" if loss == KoSkillRules.TARGET_LOSS_DIED else "gizlendi"



func _stealth_key(state: int) -> int:
	if not KoSkillRules.is_stealth_state(state):
		return 0
	return Op.DURATION_EXPIRED_STEALTH if KoSkillRules.is_hiding_state(state)\
	else Op.DURATION_EXPIRED_EYES



func _effecting_type9(skill_id: int) -> void :
	var row: = GameData.skill_type(skill_id, 9)
	var state: = int(row.get("state", 0))
	var key: = _stealth_key(state)
	if key == 0:
		return

	for index in _stealth_skills.size():
		if int(_stealth_skills[index][0]) == state:
			if _buff_bar != null:
				_buff_bar.remove_skill(int(_stealth_skills[index][1]))
			_stealth_skills.remove_at(index)
			break

	_stealth_skills.append([state, skill_id])
	if _buff_bar != null:
		_buff_bar.add_buff(skill_id, key, float(row.get("duration", 0)), false)



func _remove_stealth_skill(skill_id: int) -> void :
	if _debug_skill:
		_write("TIP9 bitti beceri=%d" % skill_id)
	for index in _stealth_skills.size():
		if int(_stealth_skills[index][1]) == skill_id:
			_stealth_skills.remove_at(index)
			break
	if _buff_bar != null:
		_buff_bar.remove_skill(skill_id)






var _type_gate_times: Array[float] = [0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0]


var _type_gate_totals: Array[float] = [0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0]


var _type_gate_owners: Array[int] = [0, 0, 0, 0, 0, 0, 0, 0]
var _potion_group_owner: = 0


func _type_gate_owner(skill_id: int) -> int:
	var left: = 0.0
	var owner: = 0
	for slot: int in _type_gap_slots(skill_id, GameData.skill(skill_id)):
		if slot != KoSkillRules.NO_GAP_SLOT and _type_gate_times[slot] > left:
			left = _type_gate_times[slot]
			owner = _type_gate_owners[slot]
	return owner






func _type_gate(skill_id: int, entry: Dictionary) -> Vector2:
	var left: = 0.0
	var total: = 0.0
	for slot: int in _type_gap_slots(skill_id, entry):
		if slot != KoSkillRules.NO_GAP_SLOT and _type_gate_times[slot] > left:
			left = _type_gate_times[slot]
			total = _type_gate_totals[slot]
	if KoSkillRules.is_type_gate_open(left, int(entry.get("cast_time", 0)) / 10.0):
		return Vector2.ZERO
	return Vector2(left, total)



func _type_gate_left(skill_id: int, entry: Dictionary) -> float:
	return _type_gate(skill_id, entry).x



func _has_skill_tree_weapons(entry: Dictionary) -> bool:
	if int(entry.get("type1", 0)) != 1:
		return true
	var right_class: = GameData.item_class(_equipped_id(ITEM_SLOT_HAND_RIGHT))
	var left_class: = GameData.item_class(_equipped_id(ITEM_SLOT_HAND_LEFT))
	return KoSkillRules.melee_skill_weapons_fit(int(entry.get("need_skill", 0)), 
		maxi(right_class, 0) / 10, maxi(left_class, 0) / 10)





func _recv_item_buff_state(reader: PacketReader) -> void :
	var buff_type: = reader.u8()
	var skill_id: = reader.u32()
	var state: = reader.u8()
	var seconds_left: = reader.u16()
	if _debug_skill:
		_write("SCROLL durum tur=%d buyu=%d durum=%d kalan=%d" % [buff_type, skill_id, state, seconds_left])


	if state == Op.ITEM_BUFF_SUSPENDED:
		_suspended_item_buffs[buff_type] = skill_id
	else:
		_suspended_item_buffs.erase(buff_type)
	if GameData.skill(skill_id).is_empty():
		return
	if state == Op.ITEM_BUFF_ACTIVE:
		_apply_type4(skill_id)
	if _buff_bar != null:
		_buff_bar.set_item_buff(skill_id, buff_type, state, float(seconds_left))












func _clear_type4(keep_item_buffs: bool = false) -> void :


	_clear_my_suffering()
	if keep_item_buffs:
		for buff_type: int in _type4_skills.keys():
			if not KoSkillRules.is_kept_item_buff(int(_type4_skills[buff_type]), buff_type):
				_remove_type4(buff_type)
		if _buff_bar != null:
			_buff_bar.clear_except( func(skill_id: int, buff_type: int) -> bool:
				return KoSkillRules.icon_kept_on_buff_reset(skill_id, buff_type, int(_type4_skills.get(buff_type, 0)), 
					buff_type == TRANSFORM_ICON_KEY, transform_kind == KoTransformRules.Kind.DISGUISE))
		_stealth_skills.clear()
		return

	_type4_skills.clear()
	_suspended_item_buffs.clear()
	_stealth_skills.clear()
	_stealth_eyes_radius = 0
	_my_stealth_state = 0
	_move_delta = 1.0
	_attack_delta = 1.0
	_buff_speed = 1.0
	_buff_attack_speed = 1.0
	_buff_attack_speed_pct = 0
	_buff_berserk_speed = 0
	_buff_speed_pct = 0
	_buff_speed2_pct = 0

	_buff_ac = 0
	_buff_attack = 0
	_buff_resists.clear()
	_sync_ani_deltas()

	_update_state_bar()

	if _buff_bar != null:
		_buff_bar.clear_all()



func _sync_ani_deltas() -> void :
	if _player is KoCharacter:
		(_player as KoCharacter).move_speed_delta = _move_delta
		(_player as KoCharacter).attack_speed_delta = _attack_delta














func _remote_spell_end(skill_id: int, entry: Dictionary, source: int, 
		crossbow_swap: bool) -> void :
	if source == my_id:
		return
	var avatar: = _avatar_of(source)
	if not (avatar is KoCharacter):
		return
	var caster: = avatar as KoCharacter
	if caster.action_state != KoCharacter.ActionState.SPELLMAGIC:
		return
	_stop_cast_fx(entry, source)
	if caster.strike_outlasts(int(entry.get("type1", 0)), int(entry.get("target", 0)), int(entry.get("cast_time", 0))):
		return
	_end_cast(source, caster, _is_read_heal(skill_id, entry), _cast_animation(skill_id, entry, caster, false)
		if crossbow_swap else int(entry.get("anim_end", -1)), "bitis")


func _spell_debug(source: int, stage: String, caster: KoCharacter) -> void :
	if _debug_skill:
		_write("BUYU durum kaynak=%d asama=%s animasyon=%d durum=%s" % [source, stage, 
			caster.magic_animation, KoCharacter.ActionState.keys()[caster.action_state]])








func _begin_cast(source: int, caster: KoCharacter, skill_id: int, entry: Dictionary, read_seconds: float) -> void :
	var animation_id: = _cast_start_motion(skill_id, entry, caster)
	if _debug_skill:
		if caster.skill_clip() == KoSkillRules.SKILL_CLIP_REST:
			_write("BUYU klip kalani kesildi kaynak=%d neden=yeni_okuma konum=%.3f" % [source, 
				caster.animation_player.current_animation_position])
			_rest_watch.erase(source)
		if source == my_id:
			_stance_debug_since = -1.0
	var silent_three_arrow: = source == my_id and skill_id == 107515
	caster.begin_cast(animation_id, read_seconds, KoSkillRules.spell_clip_fits_read(skill_id,
		int(entry.get("type1", 0)), int(entry.get("target", 0)), int(entry.get("cast_time", 0)), animation_id),
		silent_three_arrow)
	_spell_debug(source, "okuma", caster)



func _end_cast(source: int, caster: KoCharacter, read_heal: bool, end_animation: int, stage: String) -> void :
	var resting: = caster.skill_clip() == KoSkillRules.SKILL_CLIP_REST
	var animation: = caster.current_animation()
	var left: = caster.rest_seconds() if _debug_skill else 0.0
	caster.end_cast(read_heal, end_animation)
	_spell_debug(source, stage, caster)
	if not _debug_skill:
		return
	if source == my_id:
		_stance_debug_since = _now()
	if not resting and caster.skill_clip() == KoSkillRules.SKILL_CLIP_REST:
		var position: = caster.animation_player.current_animation_position
		_write("BUYU klip kalani basladi kaynak=%d animasyon=%d konum=%.3f uzunluk=%.3f kalan=%.3f bitis=%d" % [
			source, animation, position, caster.animation_player.current_animation_length, left, end_animation])
		_rest_watch[source] = [caster, position]



var _rest_watch: Dictionary = {}
var _stance_debug_since: = -1.0



func _tick_clip_debug() -> void :
	for source: int in _rest_watch.keys():
		var watch: Array = _rest_watch[source]
		if not is_instance_valid(watch[0]):
			_rest_watch.erase(source)
			continue
		var caster: = watch[0] as KoCharacter
		if caster.skill_clip() == KoSkillRules.SKILL_CLIP_REST:
			watch[1] = caster.animation_player.current_animation_position
			continue
		_rest_watch.erase(source)
		if caster.action_state == KoCharacter.ActionState.SPELLMAGIC\
		and caster.current_animation() == caster._cast_end_animation:
			_write("BUYU klip kalani bitti kaynak=%d sure=%.3f bitis_animasyonu=%d baslangic=%.3f" % [source, 
				caster._cast_rest_time, caster.current_animation(), 
				caster.animation_player.current_animation_position])
		else:
			_write("BUYU klip kalani kesildi kaynak=%d neden=baska_animasyon konum=%.3f" % [source, 
				float(watch[1])])

	if _stance_debug_since >= 0.0 and not _in_spell_stance():
		_write("BUYU durus bitti kullanimdan_sonra=%.3f" % (_now() - _stance_debug_since))
		_stance_debug_since = -1.0








func _cast_animation(skill_id: int, entry: Dictionary, caster: KoCharacter, 
		start: bool) -> int:
	if GameData.skill_tables(skill_id).has(2):
		var right: = caster.hand_class(true)
		var left: = caster.hand_class(false)
		if KoSkillRules.shoots_quarrel(right, left):
			return KoCharacter.ANI_SHOOT_QUARREL_A if start\
			else KoCharacter.ANI_SHOOT_QUARREL_B
		if not start and (right == GameData.ITEM_CLASS_BOW or left == GameData.ITEM_CLASS_BOW
				or right == GameData.ITEM_CLASS_BOW_LONG or left == GameData.ITEM_CLASS_BOW_LONG):
			return KoCharacter.ANI_SHOOT_ARROW_B
	return int(entry.get("anim_start" if start else "anim_end", -1))





func _cast_start_motion(skill_id: int, entry: Dictionary, caster: KoCharacter) -> int:
	return caster.skill_motion(_cast_animation(skill_id, entry, caster, true), _aims_at_enemy(entry))




func _aims_at_enemy(entry: Dictionary) -> bool:
	var kind: = int(entry.get("target", 0))
	return kind == SKILL_TARGET_ENEMY_ONLY or kind == SKILL_TARGET_AREA_ENEMY










func _mob_casting(skill_id: int, entry: Dictionary, source: int) -> void :
	var stage: = Op.MAGIC_EFFECTING
	var idx: = 0
	if int(entry.get("flying_fx", 0)) != 0:
		stage = Op.MAGIC_FLYING
		var arrows: = 1
		if GameData.skill_tables(skill_id).has(2):
			arrows = int(GameData.skill_type(skill_id, 2).get("arrows", 1))
		idx = _add_flying_idx(skill_id, arrows)

	send_magic(stage, skill_id, my_id, _magic_target_pos, [
		int(_magic_target_pos.x), int(_magic_target_pos.y), 
		int(_magic_target_pos.z), idx, 0, 0], source)



func _play_second_self_fx(skill_id: int, entry: Dictionary) -> void :
	var fx_id: = int(entry.get("self_fx2", 0))
	if fx_id > 0 and _fx != null:
		var joint: = int(entry.get("self_part2", 0))
		_fx.trigger_skill(skill_id, my_id, joint, fx_id, my_id, joint, -3)




func _play_cast_fx(skill_id: int, entry: Dictionary, source: int) -> void :
	if _fx == null:
		return
	var fx_id: = int(entry.get("self_fx1", 0))


	var part: = int(entry.get("self_part1", 0))
	var joint1: = part % 1000
	var joint2: = absi(part / 1000)
	_fx.trigger_skill(skill_id, source, joint1, fx_id, source, joint1, -1)
	if joint2 != 0:
		_fx.trigger_skill(skill_id, source, joint2, fx_id, source, joint2, -2)



func _reading_with_cast_fx(entry: Dictionary) -> bool:
	return _magic_id > 0 and int(GameData.skill(_magic_id).get("self_fx1", 0))\
	== int(entry.get("self_fx1", -1))

func _stop_cast_fx(entry: Dictionary, source: int) -> void :
	if _fx == null:
		return

	var fx_id: = int(entry.get("self_fx1", 0))
	_fx.stop(source, fx_id, -1, true)
	_fx.stop(source, fx_id, -2, true)






func send_magic(stage: int, skill_id: int, target: int, 
		position: Vector3 = Vector3.ZERO, data: Array = [], 
		source: int = -1) -> void :
	if _debug_skill:
		_write("MAGIC gonder asama=%d beceri=%d kaynak=%d hedef=%d veri=%s an=%.2f"
			%[stage, skill_id, my_id if source < 0 else source, target, 
			str(data), _now()])

	var writer: = PacketWriter.new(Op.WIZ_MAGIC_PROCESS)
	writer.u8(stage)
	writer.u32(skill_id)
	writer.i16(my_id if source < 0 else source)
	writer.i16(target)

	if data.is_empty():
		data = [int(position.x), int(position.y), int(position.z), 0, 0, 0]\
		if target < 0 else [0, 0, 0, 0, 0, 0]

	for index in 6:
		writer.i16(int(data[index]) if index < data.size() else 0)

	Net.send(writer)


const SKILL_TARGET_SELF: = 1
const SKILL_TARGET_FRIEND_WITHME: = 2
const SKILL_TARGET_FRIEND_ONLY: = 3
const SKILL_TARGET_PARTY: = 4
const SKILL_TARGET_NPC_ONLY: = 5
const SKILL_TARGET_PARTY_ALL: = 6
const SKILL_TARGET_ENEMY_ONLY: = 7
const SKILL_TARGET_ALL: = 8
const SKILL_TARGET_AREA_ENEMY: = 10
const SKILL_TARGET_AREA_FRIEND: = 11
const SKILL_TARGET_AREA_ALL: = 12
const SKILL_TARGET_AREA: = 13

const SKILL_TARGET_CLAN_ALL: = 15

const SKILL_TARGET_DEAD_FRIEND_ONLY: = 25






static func _is_area_ground_target_fx(entry: Dictionary) -> bool:
	var skill_target: = int(entry.get("target", 0))
	return int(entry.get("target_part", 0)) == 255\
	and skill_target >= SKILL_TARGET_AREA_ENEMY\
	and skill_target <= SKILL_TARGET_AREA\
	and int(entry.get("type1", 0)) == 3






static func fx_preload_requests(main: Dictionary, character_class: int, level: int) -> Array[Vector2i]:
	var wanted: = {}
	for key in main:
		var entry: Dictionary = main[key]
		var need_skill: = int(entry.get("need_skill", 0))
		if need_skill != 0 and KoGenieRules.class_may_cast(need_skill, character_class)\
		and int(entry.get("need_level", 0)) <= level:
			for field in ["self_fx1", "self_fx2", "target_fx"]:
				if int(entry.get(field, 0)) > 0:
					wanted[Vector2i(int(entry[field]), KoFx.MOVE_NONE)] = true
			if int(entry.get("flying_fx", 0)) > 0:
				wanted[Vector2i(int(entry["flying_fx"]), KoFx.MOVE_DIR_FLEXABLETARGET)] = true
		var skill_target: = int(entry.get("target", 0))
		if skill_target >= SKILL_TARGET_AREA_ENEMY and skill_target <= SKILL_TARGET_AREA\
		and int(entry.get("target_fx", 0)) > 0:
			wanted[Vector2i(int(entry["target_fx"]), KoFx.MOVE_NONE)] = true
	var requests: Array[Vector2i] = []
	requests.assign(wanted.keys())
	requests.sort()
	return requests




func _preload_fx() -> void :
	var record: = Session.character_by_name(Session.selected_character)
	var character_class: = my_class if my_class > 0 else int(record.get("class", 0))
	var level: = my_level if my_level > 0 else int(record.get("level", 0))
	_fx.preload_bundles(fx_preload_requests(GameData.skills.get("main", {}), character_class, level))



func _mana_left() -> int:
	return mp - _sent_casts.unpaid_mana()




func _check_valid_condition(target: int, skill_id: int, 
		entry: Dictionary) -> bool:


	if KoPusItemRules.is_retired(int(entry.get("exhaust_item", 0))):
		_system_message(KoPusItemRules.RETIRED_NOTICE, ERROR_COLOR)
		return false



	if not KoBlinkRules.can_cast(_my_blink(), KoSkillRules.is_attack_moral(int(entry.get("target", 0)))):
		return false
	if not KoBlinkRules.single_target_skill_reaches(_blink_of_body(_avatar_of(target)), target == my_id, 
			int(entry.get("type1", 0))):
		return false

	var represent: = GameData.represent_class(my_class)


	var need_skill: = int(entry.get("need_skill", 0))
	if need_skill != 0 and represent != GameData.REPRESENT_UNKNOWN\
	and GameData.represent_class(need_skill / 10) != represent:
		_system_message(GameData.text(IDS_SKILL_FAIL_DIFFURENTCLASS), 
			NOTICE_COLOR)
		return false



	if _mana_left() < int(entry.get("mp", 0)):
		if represent == GameData.REPRESENT_WIZARD\
		or represent == GameData.REPRESENT_PRIEST:
			_system_message(GameData.text(IDS_SKILL_FAIL_LACK_MP), NOTICE_COLOR)
		elif represent == GameData.REPRESENT_WARRIOR\
		or represent == GameData.REPRESENT_ROGUE:
			_system_message(GameData.text(IDS_SKILL_FAIL_LACK_SP), NOTICE_COLOR)
		return false


	var need_hp: = int(entry.get("hp", 0))
	if need_hp < 10000 and hp < need_hp:
		_system_message(GameData.text(IDS_SKILL_FAIL_LACK_HP), NOTICE_COLOR)
		return false




	var need_item: = int(entry.get("need_item", 0))
	var right_class: = GameData.item_class(_equipped_id(ITEM_SLOT_HAND_RIGHT))
	var left_class: = GameData.item_class(_equipped_id(ITEM_SLOT_HAND_LEFT))
	if need_item != 9 and need_item != 0\
	and need_item != right_class / 10 and need_item != left_class / 10:
		_system_message(GameData.text(IDS_SKILL_FAIL_IMPROPER_ITEM), 
			NOTICE_COLOR)
		return false


	if need_item != 9 and not (GameData.is_weapon_class(right_class)
			or GameData.is_weapon_class(left_class)):
		_system_message(GameData.text(IDS_EQUIP_YOUR_WEAPON), NOTICE_COLOR)
		return false


	if not _has_skill_tree_weapons(entry):
		_system_message(GameData.text(IDS_SKILL_FAIL_IMPROPER_ITEM), NOTICE_COLOR)
		return false



	if KoWithdrawnItemRules.is_withdrawn(int(entry.get("exhaust_item", 0))):
		_system_message(GameData.text(KoWithdrawnItemRules.TEXT_REFUSED), ERROR_COLOR)
		return false


	var exhaust: = _has_required_exhaust_item(skill_id, entry)
	if not exhaust[0]:
		if exhaust[1]:
			_system_message(GameData.text(IDS_SKILL_FAIL_LACK_ITEM), 
				NOTICE_COLOR)
		return false


	if not _duration_effect_free(target, skill_id, entry):
		return false



	if not _skill_line_of_sight(target, entry):
		return false

	return true



func _has_heal_over_time() -> bool:
	return _buff_bar != null and _buff_bar.has_type(Op.DURATION_EXPIRED_HEAL)




func _duration_effect_free(target: int, skill_id: int, 
		entry: Dictionary) -> bool:
	var tables: = GameData.skill_tables(skill_id)
	var self_cast: = int(entry.get("target", 0)) == SKILL_TARGET_SELF\
	or target == my_id






	if tables.has(3):
		var row: = GameData.skill_type(skill_id, 3)
		var moral: = int(entry.get("target", 0))
		if row.is_empty():
			if moral == SKILL_TARGET_SELF:
				return false
		elif KoSkillRules.lands_on_caster(moral, target == my_id, _has_record(target), target >= 0, 
					_party_window != null and _party_window.selected_member_id() >= 0)\
					and KoSkillRules.repeats_running_heal_over_time(3, moral, 
					int(row.get("dura_damage", 0)), _has_heal_over_time()):
			_system_message(GameData.text(IDS_SKILL_FAIL_SAME_EFFECT) % entry.get("name", ""), 
				ERROR_COLOR)
			return false




	if tables.has(9):
		var state: = int(GameData.skill_type(skill_id, 9).get("state", 0))
		if not KoSkillRules.is_stealth_state(state):
			return false
		if not KoSkillRules.can_start_stealth(state, _my_stealth_state != 0):
			_system_message(GameData.text(IDS_SKILL_FAIL_SAME_EFFECT) % entry.get("name", ""), 
				ERROR_COLOR)
			return false

	if tables.has(4) and self_cast:
		var type4: = GameData.skill_type(skill_id, 4)
		if type4.is_empty():
			return false



		if KoTransformRules.size_buff_blocked_on_disguised(
				transform_look != 0 and transform_kind == KoTransformRules.Kind.DISGUISE, 
				int(type4.get("buff_type", 0))):
			_system_message(GameData.text(IDS_SIZE_ITEM_WHILE_DISGUISED), ERROR_COLOR)
			return false
		var free: = true
		match int(type4.get("buff_type", 0)):
			Op.BUFF_MAX_HP:

				free = not _type4_skills.has(Op.BUFF_MAX_HP)


			Op.BUFF_AC, Op.BUFF_ATTACK, Op.BUFF_ABILITY, Op.BUFF_RESIST:
				free = not _type4_skills.has(int(type4.get("buff_type", 0)))
			Op.BUFF_ATTACK_SPEED:
				free = _buff_attack_speed_pct == 0
			Op.BUFF_SPEED:
				free = _buff_speed_pct == 0

			Op.BUFF_ATTACK_SPEED_ARMOR, Op.BUFF_MANA_ABSORB, Op.BUFF_SPEED2:
				free = not _type4_skills.has(int(type4.get("buff_type", 0)))


			Op.BUFF_WEAPON_DAMAGE, Op.BUFF_WEAPON_AC, Op.BUFF_LOYALTY, Op.BUFF_NOAH_BONUS:
				free = not _type4_skills.has(int(type4.get("buff_type", 0)))



			Op.BUFF_RESIZE, Op.BUFF_HIT_RATE, Op.BUFF_MAGIC_POWER, Op.BUFF_EXP:
				free = not _type4_skills.has(int(type4.get("buff_type", 0)))
		if not free:
			_system_message(GameData.text(IDS_SKILL_FAIL_SAME_EFFECT) % entry.get("name", ""), 
				ERROR_COLOR)
			return false

	return true











func _skill_line_of_sight(target: int, entry: Dictionary) -> bool:
	if _skill_sight_clear(target, entry):
		return true

	_system_message(GameData.text(IDS_SKILL_FAIL_BLOCKED), NOTICE_COLOR)
	return false


func _skill_sight_clear(target: int, entry: Dictionary) -> bool:
	if target < 0 or _objects == null or not _object_blocks_skill(target):
		return true
	var target_avatar: Node3D = _player if target == my_id else _avatar_of(target)
	if target_avatar == null:
		return true

	var from: = _position + Vector3(0.0, _avatar_height(_player) / 2.0, 0.0)
	var half: = _avatar_height(target_avatar) / 2.0
	var target_position: = _position if target == my_id\
	else KoWorld.to_world(target_avatar.position)
	var gap: = target_position + Vector3(half, half, half) - from
	var blocked: bool = _objects.collision.check_collision(from, gap.normalized(), 
		gap.length())["hit"]

	match int(entry.get("target", 0)):
		SKILL_TARGET_NPC_ONLY, SKILL_TARGET_ALL:
			pass
		SKILL_TARGET_ENEMY_ONLY:
			blocked = blocked and _is_hostile_id(target)
		SKILL_TARGET_DEAD_FRIEND_ONLY:
			blocked = blocked and not _is_hostile_id(target) and _is_avatar_dead(target)
		_:
			blocked = false
	return not blocked





func _object_blocks_skill(target: int) -> bool:
	return KoSkillRules.object_blocks_skill(npcs.has(target))



func _inventory_count(item_id: int) -> int:
	for slot in inventory:
		if int(slot.get("id", 0)) != item_id:
			continue
		if GameData.item_class(item_id) == GameData.ITEM_CLASS_CONSUMABLE:
			return int(slot.get("durability", 0))
		return int(slot.get("count", 0))
	return 0





func _has_required_exhaust_item(skill_id: int, entry: Dictionary) -> Array:
	var exhaust: = int(entry.get("exhaust_item", 0))
	if exhaust == 0:
		return [true, false]


	if not _caster_holds_skill_item(skill_id, entry):
		return [true, false]
	var count: = _inventory_count(exhaust)
	if GameData.skill_tables(skill_id).has(2):
		var type2: = GameData.skill_type(skill_id, 2)
		if type2.is_empty():
			return [false, false]
		if count < int(type2.get("arrows", 0)):
			return [false, true]
	elif count < 1:
		return [false, true]
	return [GameData.exhaust_item_allows(exhaust, my_race, my_class, stats, attack), false]



func _caster_holds_skill_item(skill_id: int, entry: Dictionary) -> bool:
	return KoSkillRules.caster_holds_skill_item(int(entry.get("type1", 0)), int(entry.get("target", 0)), 
		GameData.is_item_magic(skill_id))




func _check_valid_skill_magic(skill_id: int) -> bool:
	var entry: = GameData.skill(skill_id)
	if entry.is_empty():
		return true

	if mp < int(entry.get("mp", 0)):
		return false

	var need_hp: = int(entry.get("hp", 0))
	if need_hp < 10000 and hp < need_hp:
		return false

	var need_item: = int(entry.get("need_item", 0))
	var right_class: = GameData.item_class(_equipped_id(ITEM_SLOT_HAND_RIGHT))
	var left_class: = GameData.item_class(_equipped_id(ITEM_SLOT_HAND_LEFT))
	if need_item != 9 and need_item != 0\
	and need_item != right_class / 10 and need_item != left_class / 10:
		return false
	if need_item != 9 and not (GameData.is_weapon_class(right_class)
			or GameData.is_weapon_class(left_class)):
		return false

	if not _has_skill_tree_weapons(entry):
		return false

	return _has_required_exhaust_item(skill_id, entry)[0]















const ZONE_POINTER_COUNT: = 8

const ZONE_POINTER_ROT_SPEED: = deg_to_rad(50.0)
const IDS_SKILL_FAIL_SOFAR: = 4009

enum {REGION_NONE, REGION_AIMING, REGION_FIRE}
var _region_state: = REGION_NONE

var _region_skill: = 0

var _region_point: = Vector3.ZERO
var _region_last_mouse: = Vector2(-1.0, -1.0)

var _zone_radius: = -1.0
var _zone_radius_effective: = 0.0
var _zone_rot: = 0.0

func _region_fx_id() -> int:
	return KoFx.FXID_REGION_TARGET_KA_WIZARD if Session.nation == Op.NATION_KARUS\
	else KoFx.FXID_REGION_TARGET_EL_WIZARD


func _begin_region_aim(skill_id: int) -> void :
	_region_state = REGION_AIMING
	_region_skill = skill_id
	_region_last_mouse = Vector2(-1.0, -1.0)

	_fx.trigger_at(my_id, 0, _region_fx_id(), _region_point, _region_fx_id())



	for table in [3, 4, 7]:
		var row: = GameData.skill_type(skill_id, table)
		if row.has("radius"):
			_zone_radius = float(int(row["radius"])) - 1.0
			break
	if _zone_radius <= 0.0:
		_zone_radius = -1.0
		return

	_zone_rot = 0.0
	_zone_radius_effective = 0.0
	for index in ZONE_POINTER_COUNT:
		_fx.trigger_at(my_id, 0, KoFx.FXID_ZONE_POINTER, _region_point, 
			KoFx.FXID_ZONE_POINTER + index)


func _cancel_region_aim() -> void :
	if _region_state != REGION_NONE:
		_fx.stop(my_id, _region_fx_id(), _region_fx_id(), true)
	_region_state = REGION_NONE
	_cancel_zone_pointer()

func _cancel_zone_pointer() -> void :
	if _zone_radius >= 0.0 or _zone_radius_effective > 0.0:
		for index in ZONE_POINTER_COUNT:
			_fx.stop(my_id, KoFx.FXID_ZONE_POINTER, KoFx.FXID_ZONE_POINTER + index, true)
	_zone_radius = -1.0
	_zone_radius_effective = 0.0
	_zone_rot = 0.0


func _tick_region_magic(delta: float) -> void :
	if _region_state == REGION_AIMING:
		var mouse: = get_viewport().get_mouse_position()
		if mouse != _region_last_mouse:
			_region_last_mouse = mouse
			_update_region_point(mouse)

	if _zone_radius > 0.0:

		if _zone_radius_effective <= _zone_radius:
			_zone_radius_effective += 1.0
		_zone_rot += delta * ZONE_POINTER_ROT_SPEED
		_update_zone_pointer()

	if _region_state == REGION_FIRE:
		var skill_id: = _region_skill
		var point: = _region_point
		_cancel_region_aim()
		var entry: = GameData.skill(skill_id)
		var in_range: = not entry.is_empty() and _skill_in_range(skill_id, entry, point, 0.0)
		_write("Alan buyusu %s -> (%.1f, %.1f) uzaklik %.1f %s" % [
			str(entry.get("name", skill_id)), point.x, point.z, 
			(point - _position).length(), "atildi" if in_range else "menzil disi"])
		if in_range:
			_start_at_pos(skill_id, entry, point)




func _update_region_point(mouse: Vector2) -> void :
	var ground: = _pick_terrain_at(mouse)
	if ground == Vector3.INF:
		return

	var chest: = _position\
	+ Vector3(0.0, _avatar_height(_player) / 2.0, 0.0)


	var gap: = ground - chest
	var hit: = {"hit": false} if _objects == null\
	else _objects.collision.check_collision(chest, gap.normalized(), gap.length())
	if hit["hit"]:
		var blocked: Vector3 = hit["point"] if hit["has_point"] else ground
		_region_point = Vector3(blocked.x, _terrain.height_at(blocked.x, blocked.z), blocked.z)
	else:
		var picked: = _pick_character_at(mouse)
		_target_select(picked)
		var entry: Dictionary = npcs.get(picked, users.get(picked, {}))
		_region_point = entry["position"] if entry.has("position") else ground

	_fx.set_bundle_pos(_region_fx_id(), _region_fx_id(), _region_point)


func _update_zone_pointer() -> void :
	var base: = Vector3(_region_point.x, 
		_terrain.height_at(_region_point.x, _region_point.z), _region_point.z)
	for index in ZONE_POINTER_COUNT:
		var angle: = _zone_rot + deg_to_rad(45.0) * index
		_fx.set_bundle_pos(KoFx.FXID_ZONE_POINTER, KoFx.FXID_ZONE_POINTER + index, 
			base + Vector3(cos(angle) * _zone_radius_effective, 0.0, 
				sin(angle) * _zone_radius_effective))





func _skill_in_range(skill_id: int, entry: Dictionary, target_position: Vector3, 
		target_radius: float) -> bool:
	if _skill_reaches(skill_id, entry, target_position, target_radius):
		return true



	if _auto_shot_press:
		if not KoSkillRules.auto_shot_far_notice_due(_now(), _auto_shot_far_said, _archery_interval()):
			return false
		_auto_shot_far_said = _now()



	_system_message(GameData.text(IDS_SKILL_FAIL_SOFAR), NOTICE_COLOR)
	return false


func _skill_reaches(skill_id: int, entry: Dictionary, target_position: Vector3, 
		target_radius: float) -> bool:
	var distance: = (target_position - _position).length()
	var valid: = float(int(entry.get("range", 0)))
	if valid > 0.0 and distance <= valid + target_radius + 1.0:
		return true

	var tables: = GameData.skill_tables(skill_id)
	if tables.has(1):
		var weapon = GameData.item(_equipped_id(Op.SLOT_HAND_RIGHT))
		if weapon != null\
		and float(int(weapon.get("range", 0))) / 10.0 + target_radius + 1.0 >= distance:
			return true

	if tables.has(2):
		var item_distance: = 0.0
		var right = GameData.item(_equipped_id(Op.SLOT_HAND_RIGHT))
		var left = GameData.item(_equipped_id(Op.SLOT_HAND_LEFT))
		if right != null:
			item_distance = float(int(right.get("range", 0))) / 10.0
		if left != null:
			item_distance = float(int(left.get("range", 0))) / 10.0
		var add_dist: = float(int(GameData.skill_type(skill_id, 2).get("add_dist", 100)))
		if (item_distance + target_radius + 1.0) * add_dist / 100.0 >= distance:
			return true

	return false



func _skill_cooldown_state(skill_id: int) -> Vector3:
	var entry: = GameData.skill(skill_id)
	var map: = _recast_times if int(entry.get("anim_start", -1)) > 0\
	else _non_action_recast_times
	var left: = float(map.get(skill_id, 0.0))


	var lock: = Vector2.ZERO
	var lock_owner: = 0
	if _potion_group_time > 0.0 and _is_recovery_item(skill_id, entry):
		lock = Vector2(_potion_group_time, KoSkillRules.POTION_GROUP_COOLDOWN)
		lock_owner = _potion_group_owner

	if KoSkillRules.shares_hp_scroll_wait(skill_id) and _hp_scroll_wait_time > lock.x:
		lock = Vector2(_hp_scroll_wait_time, KoSkillRules.HP_SCROLL_SHARED_WAIT)
		lock_owner = skill_id
	var gate: = _type_gate(skill_id, entry)
	if gate.x > lock.x:
		lock = gate
		lock_owner = _type_gate_owner(skill_id)


	match KoSkillRules.icon_lock_display(lock_owner == skill_id, left, lock.x):
		KoSkillRules.ICON_LOCK_SWEEP:
			return Vector3(lock.x, lock.y, 0.0)
		KoSkillRules.ICON_LOCK_DIM:
			return Vector3(0.0, 0.0, 1.0)

	if left <= 0.0:
		return Vector3.ZERO


	return Vector3(left, _own_cooldown_seconds(skill_id, entry), 0.0)




func use_skill(skill_id: int) -> void :
	_msg_send_magic_process(target_id, skill_id, true)


var _tracker_skill_queue: Array[Dictionary] = []
var _tracker_attack_skills: Array[int] = []
var _tracker_timed_skills: Array[int] = []
var _tracker_timed_enabled: bool = false
var _tracker_attack_skill_index: int = 0
var _tracker_timed_skill_index: int = 0
var _tracker_party_buff_until: Dictionary = {}
var _tracker_party_settings: Dictionary = {}
var _tracker_survival_settings: Dictionary = {}
var _tracker_support_pending: Dictionary = {}
var _tracker_survival_pending_item: int = 0
var _tracker_survival_pending_count: int = 0
var _tracker_survival_pending_until: float = 0.0
const TRACKER_SKILL_QUEUE_LIMIT: int = 8
const TRACKER_SKILL_QUEUE_MAX_AGE: float = 3.0


func tracker_set_support_automation(party_settings: Dictionary, survival_settings: Dictionary) -> Dictionary:
	_tracker_party_settings = party_settings.duplicate(true)
	_tracker_survival_settings = survival_settings.duplicate(true)
	_tracker_support_pending.clear()
	_tracker_survival_pending_item = 0
	_tracker_survival_pending_count = 0
	_tracker_survival_pending_until = 0.0
	return {"party_enabled": bool(_tracker_party_settings.get("enabled", false)), "survival_enabled": bool(_tracker_survival_settings.get("hp_enabled", false)) or bool(_tracker_survival_settings.get("mp_enabled", false))}


func _tracker_find_support_skill(skill_name: String) -> int:
	var wanted := skill_name.strip_edges().to_lower().replace(" ", "").replace("_", "")
	var class_prefix := str(my_class)
	var rows: Variant = GameData.skills.get("main", {})
	if not rows is Dictionary or wanted.is_empty():
		return 0
	var found := 0
	for raw_id in rows:
		if not str(raw_id).begins_with(class_prefix):
			continue
		var entry: Variant = rows[raw_id]
		if not entry is Dictionary:
			continue
		var candidate := str(entry.get("name", "")).strip_edges().to_lower().replace(" ", "").replace("_", "")
		if candidate != wanted:
			continue
		if found > 0 and found != int(raw_id):
			return 0
		found = int(raw_id)
	return found


func _tracker_try_support_skill(skill_name: String, member_id: int) -> bool:
	var skill_id := _tracker_find_support_skill(skill_name)
	if skill_id <= 0 or member_id < 0:
		return false
	var entry: Dictionary = GameData.skill(skill_id)
	if entry.is_empty() or _skill_cooldown_state(skill_id).x > 0.0 or _is_skill_locked() or _type_gate_left(skill_id, entry) > 0.0:
		return false
	var key := "%d:%d" % [skill_id, member_id]
	if float(_tracker_support_pending.get(key, 0.0)) > _now():
		return false
	if _msg_send_magic_process(member_id, skill_id, true):
		_tracker_support_pending[key] = _now() + 1.0
		return true
	return false


func _tracker_try_support_buff(skill_name: String, member_id: int) -> bool:
	var skill_id := _tracker_find_support_skill(skill_name)
	if skill_id <= 0:
		return false
	var tables: Array[int] = GameData.skill_tables(skill_id)
	if tables.has(4):
		var buff_type := int(GameData.skill_type(skill_id, 4).get("buff_type", 0))
		if buff_type > 0 and _tracker_party_buff_active(member_id, buff_type):
			return false
	return _tracker_try_support_skill(skill_name, member_id)


func _tracker_party_buff_active(member_id: int, buff_type: int) -> bool:
	if member_id == my_id:
		if _type4_skills.has(buff_type) or (_buff_bar != null and _buff_bar.has_type(buff_type)):
			return true
	return float(_tracker_party_buff_until.get("%d:%d" % [member_id, buff_type], 0.0)) > _now()


func _tracker_select_priest_buff(kind: String, member: Dictionary, points: int) -> String:
	var hp_sixty := int(int(member.get("max_hp", 0)) * 0.60)
	var candidates: Array[String] = []
	if kind == "hp":
		if points >= 78:
			candidates = ["Undying"] if hp_sixty >= 2500 else ["Superioris", "Massiveness"]
		elif points >= 70:
			candidates = ["Undying"] if hp_sixty >= 2000 else ["Imposingness", "Massiveness"]
		elif points >= 57:
			candidates = ["Undying"] if hp_sixty >= 1500 else ["Massiveness"]
		elif points >= 54:
			candidates = ["Undying"] if hp_sixty >= 1200 else ["Heapness"]
		elif points >= 42:
			candidates = ["Mightness"]
		elif points >= 33:
			candidates = ["Hardness"]
		elif points >= 24:
			candidates = ["Strong"]
		elif points >= 15:
			candidates = ["Brave"]
		else:
			candidates = ["Grace"]
	elif kind == "ac":
		if points >= 76:
			candidates = ["Insensibility Guard", "Insensibility Peel"]
		elif points >= 60:
			candidates = ["Insensibility Peel"]
		elif points >= 51:
			candidates = ["Insensibility Protector"]
		elif points >= 39:
			candidates = ["Insensibility Barrier"]
		elif points >= 30:
			candidates = ["Insensibility Shield"]
		elif points >= 21:
			candidates = ["Insensibility Armor"]
		elif points >= 12:
			candidates = ["Insensibility Shell"]
		else:
			candidates = ["Insensibility Skin"]
	elif kind == "mind":
		if points >= 45:
			candidates = ["Fresh Mind"]
		elif points >= 36:
			candidates = ["Calm Mind"]
		elif points >= 27:
			candidates = ["Bright Mind"]
		else:
			candidates = ["Resist All"]
	for candidate in candidates:
		if _tracker_find_support_skill(candidate) > 0:
			return candidate
	return ""


func _tracker_tick_party_automation() -> void:
	if not in_world or dead or _zone_loading or not bool(_tracker_party_settings.get("enabled", false)):
		return
	var class_id := int(my_class)
	var job := "Other"
	if class_id in [104, 111, 112, 204, 211, 212]:
		job = "Priest"
	elif class_id in [102, 107, 108, 202, 207, 208]:
		job = "Rogue"
	elif class_id in [103, 109, 110, 203, 209, 210]:
		job = "Mage"
	else:
		return
	var allowed: Array = _tracker_party_settings.get("allowed_names", [])
	var heal_limit := int(_tracker_party_settings.get("heal_threshold", 70))
	var group_limit := int(_tracker_party_settings.get("group_threshold", 60))
	var group_count := int(_tracker_party_settings.get("group_count", 3))
	var skill_points_value := int(skill_points[1]) if skill_points.size() > 1 else 0
	for member: Dictionary in party_members:
		var id := int(member.get("id", -1))
		if id < 0:
			continue
		if not allowed.is_empty():
			var allowed_member := false
			var normalized_member_name := str(member.get("name", "")).strip_edges().to_lower()
			for allowed_name in allowed:
				if str(allowed_name).strip_edges().to_lower() == normalized_member_name:
					allowed_member = true
					break
			if not allowed_member:
				continue
		var max_member_hp := int(member.get("max_hp", 0))
		if max_member_hp <= 0:
			continue
		var hp_percent := int(round(float(member.get("hp", 0)) * 100.0 / float(max_member_hp)))
		if job == "Priest":
			if bool(_tracker_party_settings.get("heal_enabled", false)) and hp_percent <= heal_limit:
				if _tracker_try_support_skill(str(_tracker_party_settings.get("heal_skill", "Complete Healing")), id):
					return
			if bool(_tracker_party_settings.get("group_heal_enabled", false)) and hp_percent <= group_limit and party_members.size() >= group_count:
				if _tracker_try_support_skill("Group Complete Healing", id) or _tracker_try_support_skill("Group Massive Healing", id):
					return
			if bool(_tracker_party_settings.get("cure_enabled", false)) and bool(member.get("suffer_etc", false)):
				if _tracker_try_support_skill("Cure Curse", id):
					return
			if bool(_tracker_party_settings.get("cure_disease_enabled", false)) and bool(member.get("suffer_hp", false)):
				if _tracker_try_support_skill("Cure Disease", id):
					return
			for spec in [
				{"setting": "hp_buff_enabled", "selected": "hp_buff_skill", "type": 1},
				{"setting": "ac_enabled", "selected": "ac_skill", "type": 2},
				{"setting": "mind_enabled", "selected": "mind_skill", "type": 8},
				{"setting": "strength_enabled", "selected": "", "type": 7}
			]:
				if not bool(_tracker_party_settings.get(str(spec.setting), false)) or _tracker_party_buff_active(id, int(spec.type)):
					continue
				if int(spec.type) == 7 and id != my_id and int(member.get("class", 0)) not in [101, 105, 106, 201, 205, 206]:
					continue
				var name := "Strength" if str(spec.selected).is_empty() else str(_tracker_party_settings.get(str(spec.selected), "auto"))
				if name == "auto":
					var kind := "hp" if int(spec.type) == 1 else ("ac" if int(spec.type) == 2 else "mind")
					name = _tracker_select_priest_buff(kind, member, skill_points_value)
				if not name.is_empty() and _tracker_try_support_skill(name, id):
					return
		elif job == "Rogue":
			if bool(_tracker_party_settings.get("swift_enabled", false)) and not _tracker_party_buff_active(id, 6):
				if _tracker_try_support_skill("Swift", id):
					return
			if bool(_tracker_party_settings.get("minor_enabled", false)) and hp_percent <= heal_limit:
				var minor_id := int(str(class_id) + "705")
				var minor: Dictionary = GameData.skill(minor_id)
				if not minor.is_empty() and _tracker_try_support_skill(str(minor.get("name", "Minor Healing")), id):
					return
		elif job == "Mage":
			var base_found: bool = id == my_id or (users.has(id) and users[id].has("position") and not _is_avatar_dead(id) and not _unseen(id))
			var distance := _genie_flat_distance(_chr_position(id), _position) if base_found and id != my_id else 0.0
			if id != my_id and bool(_tracker_party_settings.get("pull_enabled", false)) and (not base_found or distance > 50.0):
				if _tracker_try_support_skill("Summon Friend", id):
					return
			if id == my_id or (base_found and distance < 30.0):
				for setting in [{"key":"lightning_enabled","name":"Immunity Lightning"},{"key":"fire_enabled","name":"Immunity Fire"},{"key":"cold_enabled","name":"Immunity Cold"}]:
					if bool(_tracker_party_settings.get(str(setting.key), false)) and _tracker_try_support_buff(str(setting.name), id):
						return


func _tracker_select_survival_item(kind: String) -> int:
	var ids: Variant = _tracker_survival_settings.get("hp_items" if kind == "hp" else "mp_items", [])
	if not ids is Array:
		return 0
	for raw_id in ids:
		var item_id := int(raw_id)
		if item_id > 0 and _inventory_count(item_id) > 0:
			return item_id
	return 0


func _tracker_tick_survival_automation() -> void:
	if not in_world or dead or _zone_loading or max_hp <= 0 or max_mp <= 0:
		return
	var hp_on := bool(_tracker_survival_settings.get("hp_enabled", false))
	var mp_on := bool(_tracker_survival_settings.get("mp_enabled", false))
	if not hp_on and not mp_on:
		return
	if _is_skill_locked() or _non_action_casting or _potion_group_time > 0.0:
		return
	if _tracker_survival_pending_item > 0:
		if _inventory_count(_tracker_survival_pending_item) < _tracker_survival_pending_count or _now() >= _tracker_survival_pending_until:
			_tracker_survival_pending_item = 0
		else:
			return
	var item_id := 0
	if hp_on and float(hp) * 100.0 / float(max_hp) <= float(_tracker_survival_settings.get("hp_threshold", 75)):
		item_id = _tracker_select_survival_item("hp")
	if item_id <= 0 and mp_on and float(mp) * 100.0 / float(max_mp) <= float(_tracker_survival_settings.get("mp_threshold", 25)):
		item_id = _tracker_select_survival_item("mp")
	if item_id <= 0:
		return
	var before := _inventory_count(item_id)
	var result := tracker_use_item(item_id)
	if bool(result.get("accepted", false)):
		_tracker_survival_pending_item = item_id
		_tracker_survival_pending_count = before
		_tracker_survival_pending_until = _now() + 2.0


func tracker_send_stage3(skill_id: int, requested_target_id: int) -> Dictionary:
	# Deneysel: normal cast akisini calistirmadan dogrudan MAGIC_EFFECTING gonder.
	# Bu yalnizca istemci tarafinda gonderim denemesidir; sunucu kabulunu/hasari kanitlamaz.
	if not in_world or dead or _zone_loading:
		return {"accepted": false, "reason": "Oyun dunyasi/karakter aktif degil."}
	if skill_id <= 0 or GameData.skill(skill_id).is_empty():
		return {"accepted": false, "reason": "Beceri ID'si istemcinin beceri tablosunda yok."}
	if requested_target_id < 0:
		return {"accepted": false, "reason": "Beceri icin hedef ID gerekli."}

	if _debug_skill:
		_write("TRACKER DIRECT EFFECTING dene beceri=%d hedef=%d" % [skill_id, requested_target_id])
	send_magic(Op.MAGIC_EFFECTING, skill_id, requested_target_id)
	return {
		"accepted": true,
		"queued": false,
		"skill_id": skill_id,
		"target_id": requested_target_id,
		"reason": "MAGIC_EFFECTING dogrudan Net.send akisina verildi; sunucu sonucu henuz bilinmiyor."
	}


func tracker_use_skill(skill_id: int, requested_target_id: int) -> Dictionary:
	if skill_id <= 0 or GameData.skill(skill_id).is_empty():
		return {"accepted": false, "reason": "Beceri ID'si istemcinin beceri tablosunda yok."}
	if dead:
		return {"accepted": false, "reason": "Karakter olu."}

	# -1: hedefi Python telemetry'den degil, Godot'un gercek secili hedefinden al.
	var use_selected_target: bool = requested_target_id < 0
	if use_selected_target:
		requested_target_id = target_id
	if requested_target_id < 0:
		return {"accepted": false, "reason": "Oyunda secili hedef yok."}

	var target_is_self_or_party: bool = requested_target_id == my_id or not _party_member(requested_target_id).is_empty()
	var target_mode: String = "selected" if use_selected_target else ("pve" if npcs.has(requested_target_id) else "pvp")
	if not target_is_self_or_party:
		if use_selected_target:
			var selected_record: Dictionary = npcs.get(requested_target_id, users.get(requested_target_id, {}))
			if selected_record.is_empty() or not selected_record.has("position") or _is_avatar_dead(requested_target_id) or _unseen(requested_target_id):
				return {"accepted": false, "reason": "Oyundaki secili hedef artik mevcut/gecerli degil."}
		elif not _tracker_is_valid_target(requested_target_id, target_mode):
			return {"accepted": false, "reason": "Istenen hedef artik gecerli degil."}
	if _tracker_skill_queue.size() >= TRACKER_SKILL_QUEUE_LIMIT:
		return {"accepted": false, "reason": "Tracker beceri kuyrugu dolu."}

	_tracker_skill_queue.append({
		"skill_id": skill_id,
		"target_id": requested_target_id,
		"target_mode": target_mode,
		"age": 0.0
	})
	if _debug_skill:
		_write("TRACKER SIRA alindi beceri=%d hedef=%d kaynak=%s" % [skill_id, requested_target_id, "oyun_secimi" if use_selected_target else "komut"])
	return {
		"accepted": true,
		"queued": true,
		"reason": "Beceri eylemi Godot kuyruguna alindi.",
		"skill_id": skill_id,
		"target_id": requested_target_id,
		"queue_size": _tracker_skill_queue.size()
	}


func tracker_set_area_anchor_current() -> Dictionary:
	if not in_world or dead or _zone_loading:
		return {"valid": false, "reason": "Oyun dunyasi/karakter aktif degil."}
	_tracker_area_anchor = _position
	_tracker_area_enabled = true
	return {"valid": true, "x": _position.x, "z": _position.z}


func tracker_use_item(item_id: int) -> Dictionary:
	if not in_world or dead or _zone_loading:
		return {"accepted": false, "reason": "Oyun dunyasi/karakter aktif degil."}
	if item_id <= 0:
		return {"accepted": false, "reason": "Gecersiz esya ID."}
	for slot_index in inventory.size():
		if int(inventory[slot_index].get("id", 0)) != item_id:
			continue
		if _inventory_count(item_id) <= 0:
			continue
		var effect_skill_id: int = _usable_item_skill(slot_index)
		if effect_skill_id <= 0:
			return {"accepted": false, "reason": "Esya istemcinin kullanilabilir esya becerisine sahip degil."}
		var accepted: bool = _msg_send_magic_process(my_id, effect_skill_id, true)
		return {
			"accepted": accepted,
			"item_id": item_id,
			"skill_id": effect_skill_id,
			"reason": "Esya kullanimi istemcinin normal beceri/iksir yoluna verildi." if accepted else "Istemci esya kullanma istegini reddetti."
		}
	return {"accepted": false, "reason": "Esya envanterde bulunamadi."}


func _tick_tracker_skill_queue(delta: float) -> void:
	if _tracker_skill_queue.is_empty():
		return

	var action: Dictionary = _tracker_skill_queue[0]
	var skill_id := int(action.get("skill_id", 0))
	var requested_target_id := int(action.get("target_id", -1))
	var age := float(action.get("age", 0.0)) + delta
	action["age"] = age
	_tracker_skill_queue[0] = action

	if dead or _stunned or _zone_loading or _per_trading() or _merchant_locked():
		_tracker_skill_queue.pop_front()
		if _debug_skill:
			_write("TRACKER SIRA silindi: karakter/oyun durumu uygun degil")
		return
	if age > TRACKER_SKILL_QUEUE_MAX_AGE:
		_tracker_skill_queue.pop_front()
		if _debug_skill:
			_write("TRACKER SIRA zaman asimi beceri=%d hedef=%d" % [skill_id, requested_target_id])
		return
	var target_is_self_or_party: bool = requested_target_id == my_id or not _party_member(requested_target_id).is_empty()
	var target_mode: String = str(action.get("target_mode", _tracker_auto_mode))
	var target_is_valid: bool = true
	if not target_is_self_or_party:
		if target_mode == "selected":
			var selected_record: Dictionary = npcs.get(requested_target_id, users.get(requested_target_id, {}))
			target_is_valid = not selected_record.is_empty() and selected_record.has("position") and not _is_avatar_dead(requested_target_id) and not _unseen(requested_target_id)
		else:
			target_is_valid = _tracker_is_valid_target(requested_target_id, target_mode)
	if not target_is_valid:
		_tracker_skill_queue.pop_front()
		if _debug_skill:
			_write("TRACKER SIRA hedef gecersiz hedef=%d" % requested_target_id)
		return

	var entry: Dictionary = GameData.skill(skill_id)
	if entry.is_empty():
		_tracker_skill_queue.pop_front()
		return
	if _is_skill_locked() or _type_gate_left(skill_id, entry) > 0.0:
		return

	_tracker_skill_queue.pop_front()
	if _debug_skill:
		_write("TRACKER SIRA isleniyor beceri=%d hedef=%d" % [skill_id, requested_target_id])
	var accepted := _msg_send_magic_process(requested_target_id, skill_id, true)
	if _debug_skill and not accepted:
		_write("TRACKER MAGIC reddedildi beceri=%d hedef=%d" % [skill_id, requested_target_id])





func _skill_reject(reason: String) -> bool:
	if _debug_skill:
		_write("MAGIC red: " + reason)
	return false


const IDS_SKILL_PASSIVE: = 13751



func _refused_as_passive(skill_id: int) -> bool:
	var entry: = GameData.skill(skill_id)
	if entry.is_empty() or not KoSkillRules.is_passive_skill(skill_id, int(entry.get("type1", 0)), 
			int(entry.get("type2", 0))):
		return false
	_system_message(GameData.text(IDS_SKILL_PASSIVE), NOTICE_COLOR)
	return true

func _msg_send_magic_process(target: int, skill_id: int, from_player: bool = false) -> bool:
	if _debug_skill:
		_write("MAGIC dene beceri=%d hedef=%d dusman=%s kayit=%s" % [skill_id, 
			target, str(_is_hostile_id(target)), str(_has_record(target))])



	if skill_id <= 0 or (dead and not _revives_own_dead(skill_id, GameData.skill(skill_id))):
		return _skill_reject("olu ya da gecersiz beceri")

	var entry: = GameData.skill(skill_id)
	if entry.is_empty():
		return _skill_reject("beceri tablosunda yok")


	if _refused_as_passive(skill_id):
		return _skill_reject("pasif beceri")




	if transform_look != 0 and not KoTransformRules.acts_as_player(transform_kind)\
	and not GameData.skill_tables(skill_id).has(6):
		_system_message(GameData.text(IDS_TRANSFORM_NO_BOW), NOTICE_COLOR)
		return false



	if int(entry.get("anim_start", -1)) > 0:
		var archery: = GameData.skill_tables(skill_id).has(2)


		if from_player and KoSkillRules.press_takes_over_auto_shot(_reading_auto_shot(), archery, _magic_id == skill_id, 
				float(_recast_times.get(skill_id, 0.0))):
			_auto_shot_gives_way()
		if _is_skill_locked():





			if from_player and KoSkillRules.queues_when_locked(true, _stunned, archery, _arrow_press_lock_left())\
			and (archery or KoSkillRules.own_press_takes_queue(_magic_id == skill_id, _own_recast_lock_left(skill_id, entry)))\
			and KoSkillRules.resting_press_takes_queue(float(_recast_times.get(skill_id, 0.0)), 
					_queue_lock_left_min(), _queued_skill_ready(skill_id)):
				_queue_skill(skill_id)
			return _skill_reject("okuma/kilit (buyu=%d sersem=%s bosluk=%.2f sira=%d)"
				%[_magic_id, str(_stunned), _skill_delay, _queued_skill_id])
		if float(_recast_times.get(skill_id, 0.0)) > 0.0:
			return _skill_reject("bekleme %.1f sn"
				%float(_recast_times.get(skill_id, 0.0)))
	elif float(_non_action_recast_times.get(skill_id, 0.0)) > 0.0:
		return _skill_reject("eylemsiz bekleme")


	if _potion_group_time > 0.0 and _is_recovery_item(skill_id, entry):
		return _skill_reject("pot beklemesi %.1f sn" % _potion_group_time)


	if _hp_scroll_wait_time > 0.0 and KoSkillRules.shares_hp_scroll_wait(skill_id):
		return _skill_reject("HP scroll beklemesi %.1f sn" % _hp_scroll_wait_time)




	if int(entry.get("anim_start", -1)) <= 0 and _non_action_casting:
		return _skill_reject("eylemsiz okuma suruyor")


	var gate: = _type_gate_left(skill_id, entry)
	if gate > 0.0:


		if from_player and KoSkillRules.queues_when_locked(
				int(entry.get("anim_start", -1)) > 0, _stunned, GameData.skill_tables(skill_id).has(2), gate):
			_queue_skill(skill_id)
		return _skill_reject("tur araligi %.2f sn" % gate)



	if int(entry.get("target", 0)) == SKILL_TARGET_FRIEND_WITHME and target != my_id\
	and _has_record(target) and (npcs.has(target) or not _may_help_id(target)):
		target = my_id

	if not _check_valid_condition(target, skill_id, entry):
		return _skill_reject("kosul denetimi")



	if dead:
		if _regene_sent or _own_revival_skill > 0:
			return _skill_reject("olu: dirilis istegi ya da scroll okumasi suruyor")
		_begin_own_revival(skill_id, entry)
		return true


	_cancel_region_aim()


	match int(entry.get("target", 0)):
		SKILL_TARGET_SELF:
			_start_at_target(skill_id, entry, my_id)
			return true

		SKILL_TARGET_FRIEND_WITHME:
			if not _has_record(target):
				_start_at_target(skill_id, entry, my_id)
				return true
			if _may_help_id(target):
				return _start_at_range_checked(skill_id, entry, target)

		SKILL_TARGET_FRIEND_ONLY:
			if skill_id == KoFriendsPage.TELEPORT_SKILL:
				return _use_teleport_scroll(skill_id, entry, target)
			if _has_record(target) and _may_help_id(target):
				return _start_at_range_checked(skill_id, entry, target)




		SKILL_TARGET_PARTY:
			var selected: = -1 if _party_window == null\
			else _party_window.selected_member_id()

			if KoSkillRules.is_party_member_warp(int(entry.get("type1", 0)), SKILL_TARGET_PARTY):
				return _start_party_warp(skill_id, entry, target, selected)
			var party_target: = target if _has_record(target) or target == my_id else -1
			if selected < 0 and target < 0:
				party_target = my_id
			if party_target >= 0 and (party_target == my_id or _is_party_member(party_target)):
				return _start_at_range_checked(skill_id, entry, party_target)
			if selected >= 0:
				_start_at_target(skill_id, entry, selected)
				return true

		SKILL_TARGET_NPC_ONLY:
			if npcs.has(target) and not _is_avatar_dead(target):
				return _start_at_range_checked(skill_id, entry, target)



		SKILL_TARGET_PARTY_ALL, SKILL_TARGET_CLAN_ALL:
			_start_at_pos(skill_id, entry, _position)
			return true

		SKILL_TARGET_ENEMY_ONLY:
			if _has_record(target) and _is_hostile_id(target):
				return _start_at_range_checked(skill_id, entry, target)
			return _skill_reject("dusman hedef yok")

		SKILL_TARGET_ALL:
			if _has_record(target):
				return _start_at_range_checked(skill_id, entry, target)

		SKILL_TARGET_AREA:
			_start_at_pos(skill_id, entry, _position)
			return true



		SKILL_TARGET_AREA_ENEMY, SKILL_TARGET_AREA_FRIEND, SKILL_TARGET_AREA_ALL:
			_begin_region_aim(skill_id)
			return true

		SKILL_TARGET_DEAD_FRIEND_ONLY:
			if _has_record(target) and _may_help_id(target)\
			and _is_avatar_dead(target):
				return _start_at_range_checked(skill_id, entry, target)

	return _skill_reject("hedef turu dali eslesmedi")










func _chr_position(id: int) -> Vector3:
	var avatar: = _avatar_of(id)
	if avatar != null:
		return KoWorld.to_world(avatar.global_position)
	return _ground_position(_record_of(id).get("position", _position))

func _ground_position(at: Vector3) -> Vector3:
	if _terrain == null:
		return at
	return Vector3(at.x, _terrain.height_at(at.x, at.z), at.z)


const TELEPORT_SCROLL_NO_TARGET: = "Select a party member or use Teleport in the friend list."






func _use_teleport_scroll(skill_id: int, entry: Dictionary, target: int) -> bool:
	if target >= 0 and target != my_id and _is_party_member(target):
		return _teleport_to_party_member(target)
	if _has_record(target) and _may_help_id(target):
		return _start_at_range_checked(skill_id, entry, target)
	var selected: = -1 if _party_window == null else _party_window.selected_member_id()
	if selected >= 0 and selected != my_id and _is_party_member(selected):
		return _teleport_to_party_member(selected)
	_system_message(TELEPORT_SCROLL_NO_TARGET, NOTICE_COLOR)
	return _skill_reject("teleport scroll: party uyesi / dost hedef yok")


func _teleport_to_party_member(id: int) -> bool:
	var member_name: = str(_party_member(id).get("name", ""))
	if member_name.is_empty():
		_system_message(TELEPORT_SCROLL_NO_TARGET, NOTICE_COLOR)
		return _skill_reject("teleport scroll: uyenin adi yok")
	return _friend_teleport(member_name)


func _has_record(id: int) -> bool:
	return id >= 0 and (npcs.has(id) or users.has(id))


func _is_avatar_dead(id: int) -> bool:
	var avatar: = _avatar_of(id)
	return avatar is KoCharacter and (avatar as KoCharacter).is_dying()




func _start_party_warp(skill_id: int, entry: Dictionary, target: int, selected: int) -> bool:
	var world_is_other_member: = target >= 0 and target != my_id and _has_record(target)\
	and _is_party_member(target)
	var candidate: = KoSkillRules.party_warp_candidate(target, world_is_other_member, selected)


	var refusal: = KoSkillRules.party_warp_target_refusal(party_members.size() >= 2, 
		candidate >= 0, candidate == my_id, candidate >= 0 and _is_party_member(candidate))
	if refusal != KoSkillRules.WARP_NONE:
		_system_message(GameData.text(IDS_SKILL_FAIL_NO_PARTY
			if refusal == KoSkillRules.WARP_NO_PARTY else IDS_PARTY_PROMOTE_NO_TARGET), NOTICE_COLOR)
		return _skill_reject("parti isinlanmasi reddi %d" % refusal)



	var skill_range: = int(entry.get("range", 0))
	var reaches: = false
	var record: Dictionary = users.get(candidate, {})
	if record.has("position"):
		var delta: = _chr_position(candidate) - _position
		reaches = KoSkillRules.within_flat_range(delta.x, delta.z, float(skill_range))
	else:
		reaches = KoSkillRules.reaches_beyond_sight(skill_range)

	if not reaches:
		_system_message(GameData.text(IDS_SKILL_FAIL_SOFAR), NOTICE_COLOR)
		return _skill_reject("parti isinlanmasi menzil disi")

	_start_at_target(skill_id, entry, candidate)
	return true



func _start_at_range_checked(skill_id: int, entry: Dictionary, 
		target: int) -> bool:

	if _event_skill_refused(skill_id, target):
		return _skill_reject("olay modulu reddi")

	var record: Dictionary = npcs.get(target, users.get(target, {}))
	if record.has("position") and not _skill_in_range(skill_id, entry, 
			_chr_position(target), 
			_avatar_radius(_player) + 1.0
				+ _avatar_radius(_avatar_of(target))):
		return _skill_reject("menzil disi (%.1f m)"
			%(_chr_position(target) - _position).length())

	_start_at_target(skill_id, entry, target)
	return true


func _start_at_target(skill_id: int, entry: Dictionary, target: int) -> void :


	if int(entry.get("anim_start", -1)) < 0:
		_non_action_casting = true
		_non_action_cast_time = int(entry.get("cast_time", 0)) / 10.0
		_non_action_magic_id = skill_id
		_non_action_magic_target = target
		_play_cast_fx(skill_id, entry, my_id)
		_set_skill_cooldown(skill_id, entry)
		return


	_stand_up()

	var cast_time: = int(entry.get("cast_time", 0))
	var tables: = GameData.skill_tables(skill_id)



	if cast_time == 0 and tables.has(1):
		if not _has_record(target):
			return

		_face_selected(target)
		_magic_target = target
		_queue_combo(_player, skill_id)
		_system_message(GameData.text(IDS_SKILL_USE) % entry.get("name", ""), 
			NOTICE_COLOR)
		send_magic(Op.MAGIC_EFFECTING, skill_id, target, Vector3.ZERO, 
			[1, 1, 0, 0, 0, 0])
		_set_skill_cooldown(skill_id, entry)
		return


	if cast_time == 0:
		_system_message(GameData.text(IDS_SKILL_USE) % entry.get("name", ""), 
			NOTICE_COLOR)
		send_magic(Op.MAGIC_EFFECTING, skill_id, target)
		_set_skill_cooldown(skill_id, entry)
		return




	_magic_id = skill_id
	_casting_time = 0.0
	_magic_auto_shot = _auto_shot_press
	_arrow_chain_read = KoSkillRules.read_joins_arrow_chain(GameData.skill_tables(skill_id).has(2), _arrow_window)
	_arrow_read_start = _now() if GameData.skill_tables(skill_id).has(2) else -1.0
	_magic_target = target
	_play_cast_fx(skill_id, entry, my_id)

	if target >= 0 and target != my_id:
		_face_selected(target)
		_target_select(target)


	if _player is KoCharacter:
		(_player as KoCharacter).target_id = target
	_command_move_stop()

	if _player is KoCharacter:
		_begin_cast(my_id, _player as KoCharacter, skill_id, entry, _read_seconds(entry, _attack_delta))

	send_magic(Op.MAGIC_CASTING, skill_id, target)


	if int(entry.get("target", 0)) == SKILL_TARGET_ENEMY_ONLY:
		_play_battle_music()



func _start_at_pos(skill_id: int, entry: Dictionary, point: Vector3) -> void :
	if int(entry.get("anim_start", -1)) < 0:
		_non_action_casting = true
		_non_action_cast_time = int(entry.get("cast_time", 0)) / 10.0
		_non_action_magic_id = skill_id
		_non_action_magic_target = -1
		_magic_target_pos = point
		_play_cast_fx(skill_id, entry, my_id)
		_set_skill_cooldown(skill_id, entry)
		return

	_stand_up()
	_magic_target_pos = point

	var cast_time: = int(entry.get("cast_time", 0))
	if cast_time == 0:
		_system_message(GameData.text(IDS_SKILL_USE) % entry.get("name", ""), 
			NOTICE_COLOR)
		send_magic(Op.MAGIC_EFFECTING, skill_id, -1, point)
		_genie_group_support_cast(skill_id)
		_set_skill_cooldown(skill_id, entry)
		return

	_magic_id = skill_id
	_casting_time = 0.0
	_magic_auto_shot = _auto_shot_press
	_arrow_chain_read = KoSkillRules.read_joins_arrow_chain(GameData.skill_tables(skill_id).has(2), _arrow_window)
	_arrow_read_start = _now() if GameData.skill_tables(skill_id).has(2) else -1.0
	_magic_target = -1
	_play_cast_fx(skill_id, entry, my_id)


	_clear_target()
	if _player is KoCharacter:
		(_player as KoCharacter).target_id = -1
	_command_move_stop()

	if _player is KoCharacter:
		_begin_cast(my_id, _player as KoCharacter, skill_id, entry, _read_seconds(entry, _attack_delta))






	send_magic(Op.MAGIC_CASTING, skill_id, -1, point)


	if int(entry.get("target", 0)) == SKILL_TARGET_ENEMY_ONLY:
		_play_battle_music()




func _queue_combo(avatar: Node3D, skill_id: int) -> void :
	if not avatar is KoCharacter:
		return

	var row: = GameData.skill_type(skill_id, 1)
	var character: = avatar as KoCharacter
	var at_enemy: = _aims_at_enemy(GameData.skill(skill_id))
	for index in maxi(int(row.get("combo_count", 1)), 1):
		var animation: = int(row.get("act%d" % index, -1))
		if animation >= 0:
			animation = character.skill_motion(GameData.skill_animation(skill_id, animation, 
				character.hand_class(true), character.hand_class(false)), at_enemy)
		if animation >= 0:
			character.queue_animation(animation, index == 0)



func _face_avatar(avatar: KoCharacter, target: int) -> void :


	var target_position: = _position
	if target != my_id:
		var target_avatar: = _avatar_of(target)
		if target_avatar == null or target_avatar == avatar:
			return
		target_position = KoWorld.to_world(target_avatar.position)

	var heading: Vector3 = target_position\
	- KoWorld.to_world(avatar.position)
	heading.y = 0.0
	if heading.length_squared() > 0.0001:
		avatar.rotate_to(KoWorld.yaw_to_scene(
			KoWorld.yaw_from_direction(heading)))




func _process_casting(delta: float) -> void :
	if _magic_id <= 0:
		return

	var entry: = GameData.skill(_magic_id)
	if entry.is_empty():
		_magic_id = -1
		return


	if _magic_target >= 0 and _magic_target != my_id and _has_record(_magic_target):
		_face_selected(_magic_target)


	var needed: = _read_seconds(entry, _attack_delta)
	var casting: = _player is KoCharacter\
	and (_player as KoCharacter).action_state\
	== KoCharacter.ActionState.SPELLMAGIC


	var moving_three_arrow: = _magic_id == 107515 and GameData.skill_tables(_magic_id).has(2)
	if KoSkillRules.read_done(_casting_time, needed, delta,
			GameData.skill_tables(_magic_id).has(2)) and casting and (not _moving or moving_three_arrow):
		_success_cast(entry)
	elif not casting or (_moving and not moving_three_arrow):
		if _debug_skill and _player is KoCharacter:
			_write("BUYU bozuldu okuma_durusu=%s hareket=%s gecen=%.2f animasyon=%d" % [
				str(casting), str(_moving), _casting_time, 
				(_player as KoCharacter)._current_animation])
		_fail_cast()



static func _read_seconds(entry: Dictionary, attack_delta: float) -> float:
	return int(entry.get("cast_time", 0)) / 10.0 * attack_delta



func _success_cast(entry: Dictionary) -> void :
	var skill_id: = _magic_id
	var target: = _magic_target
	_magic_id = -1
	_casting_time = 0.0



	_set_cast_tail(skill_id, entry)

	var no_gap: = _cast_leaves_no_gap(skill_id, entry)

	var flying_fx: = int(entry.get("flying_fx", 0))
	if flying_fx == 0:

		_skill_delay = KoSkillRules.gap_after_cast(no_gap, false)
		_arrow_window = 0.0
		_move_tap_window = KoSkillRules.move_tap_window_after( not _cast_tail_locks)
		send_magic(Op.MAGIC_EFFECTING, skill_id, target, _magic_target_pos)

		_genie_group_support_cast(skill_id)
		_set_skill_cooldown(skill_id, entry)

		_sent_casts.add(skill_id, target, _now())

		_sent_casts.owe_mana_of_last(int(entry.get("mp", 0)))




		if _player is KoCharacter:
			_end_cast(my_id, _player as KoCharacter, _is_read_heal(skill_id, entry), 
				_cast_animation(skill_id, entry, _player as KoCharacter, false), "bitis")
		_play_second_self_fx(skill_id, entry)
		return




	var archery: = GameData.skill_tables(skill_id).has(2)
	_skill_delay = KoSkillRules.gap_after_cast(no_gap, archery)


	_arrow_window = KoSkillRules.ARROW_STEP_WINDOW if archery else 0.0

	if archery:
		_arrow_taken_back = -1
	_move_tap_window = KoSkillRules.move_tap_window_after( not _cast_tail_locks)
	var arrows: = 1
	if archery:
		arrows = maxi(int(GameData.skill_type(skill_id, 2).get("arrows", 1)), 1)
	var idx: = _add_flying_idx(skill_id, arrows)
	send_magic(Op.MAGIC_FLYING, skill_id, target, _magic_target_pos, 
		[int(_magic_target_pos.x), int(_magic_target_pos.y), 
		int(_magic_target_pos.z), idx, 0, 0])
	_set_skill_cooldown(skill_id, entry)


	if archery:
		_sent_casts.add(skill_id, target, _now())

		_sent_casts.owe_mana_of_last(int(entry.get("mp", 0)))



	if _player is KoCharacter:
		_end_cast(my_id, _player as KoCharacter, _is_read_heal(skill_id, entry), 
			_cast_animation(skill_id, entry, _player as KoCharacter, false), "atis")
	_stop_cast_fx(entry, my_id)
	_play_second_self_fx(skill_id, entry)
	_launch_flying(skill_id, entry, my_id, target, _magic_target_pos, idx)



var _flying_skills: Dictionary = {}



func _add_flying_idx(skill_id: int, count: int = 1) -> int:
	if count > 1:
		var last: = 0
		for key in _flying_skills:
			last = maxi(last, int(key))
		var first: = 1 if _flying_skills.is_empty() else last + 1
		for i in count:
			_flying_skills[first + i] = skill_id
		return first
	var idx: = 0
	while _flying_skills.has(idx):
		idx += 1
	_flying_skills[idx] = skill_id
	return idx




func _on_flying_missed(source_id: int, target_id: int, idx: int) -> void :

	if source_id == my_id or (target_id == my_id and npcs.has(source_id)):
		_flying_skills.erase(idx)






func _launch_flying(skill_id: int, entry: Dictionary, source: int, 
		target: int, point: Vector3, idx: int) -> void :
	if _fx == null:
		return
	var fx_id: = int(entry.get("flying_fx", 0))
	var spart1: = int(entry.get("self_part1", 0)) % 1000
	if GameData.skill_tables(skill_id).has(2):
		_flying_type2(skill_id, entry, source, target, idx)
		return

	if _fx_character(target, false) == null:
		var shooter: = _fx_character(source, false)
		if point == Vector3.INF:
			if shooter == null:
				return
			point = _fx.char_position(shooter) + _fx.char_direction(shooter)
		_fx.trigger_skill_at(skill_id, source, spart1, fx_id, point, idx, KoFx.MOVE_DIR_FIXEDTARGET)
	else:
		_fx.trigger_skill(skill_id, source, spart1, fx_id, target, 0, idx, KoFx.MOVE_DIR_FLEXABLETARGET)






func _flying_type2(skill_id: int, entry: Dictionary, source: int, target: int, idx: int) -> void :
	var shooter: = _fx_character(source, false)
	if shooter == null:
		return
	var type2: = GameData.skill_type(skill_id, 2)
	var success_type: = int(type2.get("success_type", 0))
	var fx_id: = int(entry.get("flying_fx", 0))
	var spart1: = int(entry.get("self_part1", 0)) % 1000


	if shooter is KoCharacter and not _unseen(source)\
	and (shooter as KoCharacter).hand_class(false) / 10 == GameData.ITEM_CLASS_BOW / 10:
		SoundMgr.play_once_and_release(SOUND_THROW_ARROW, _fx.char_position(shooter))

	var shooter_position: = _fx.char_position(shooter)
	var victim: = _fx_character(target, false)
	var target_position: = Vector3.ZERO
	if victim == null:
		target_position = shooter_position + _fx.char_direction(shooter)
		_fx.trigger_skill_at(skill_id, source, spart1, fx_id, target_position + shooter_position, idx, success_type)
	else:
		var box: = _fx.char_min_max(victim)
		target_position = box[0] + (box[1] - box[0]) * 0.5
		if success_type == KoFx.MOVE_DIR_FIXEDTARGET:
			_fx.trigger_skill_at(skill_id, source, spart1, fx_id, target_position, idx, KoFx.MOVE_DIR_FIXEDTARGET)
		else:
			_fx.trigger_skill(skill_id, source, spart1, fx_id, target, int(entry.get("target_part", 0)), idx, 
				success_type)

	var offset: = target_position - shooter_position
	var next: = idx + 1
	for step in range(1, (int(type2.get("arrows", 1)) - 1) / 2 + 1):
		for side: int in [-1, 1]:
			if victim != null and success_type != KoFx.MOVE_DIR_FIXEDTARGET:

				_fx.trigger_skill(skill_id, source, spart1, fx_id, target, int(entry.get("target_part", 0)), 
					next, success_type)
			else:

				_fx.trigger_skill_at(skill_id, source, spart1, fx_id, 
					KoD3D.rotation_y(KoSkillRules.side_arrow_angle(step, side)) * offset
					+ shooter_position, next, 
					KoFx.MOVE_DIR_FIXEDTARGET if victim != null else success_type)
			next += 1



func _fx_kept_ids() -> Dictionary:
	var kept: = {my_id: true}
	if target_id >= 0:
		kept[target_id] = true
	for member: Dictionary in party_members:
		kept[int(member["id"])] = true
	return kept


func _fx_character(id: int, alive_only: bool) -> Node3D:
	var avatar: Node3D = _player if id == my_id else _avatar_of(id)
	if avatar == null:
		return null
	if alive_only and avatar is KoCharacter and (avatar as KoCharacter).is_dead():
		return null
	return avatar





func _fx_flying_collision(source: int, target: int, position: Vector3, direction: Vector3, 
		velocity: float, dt: float) -> Dictionary:
	var to_me: = 1 if my_id == source else 2

	var step: = velocity * dt
	var next: = position + direction * step
	if to_me == 2 and _player != null\
	and (position - KoWorld.to_world(_player.position)).length() < 16.0:
		var mine = _body_hit_point(KoWorld.to_scene(position), KoWorld.to_scene(next), _player)
		if mine != null:
			return {"target": my_id, "point": KoWorld.to_world(mine)}



	for id: int in users:
		var avatar: = _avatar_of(id)
		if avatar == null or (position - KoWorld.to_world(avatar.position)).length() > 16.0:
			continue
		if to_me == 1 and not _is_hostile_id(id):
			continue


		if _unseen(id):
			continue
		var hit = _body_hit_point(KoWorld.to_scene(position), KoWorld.to_scene(next), avatar)
		if hit != null:
			return {"target": id, "point": KoWorld.to_world(hit)}

	var reach: = position + direction * (step * 1.2)
	var source_npc: = npcs.has(source)
	for id: int in npcs:
		var avatar: = _avatar_of(id)
		if avatar == null or (position - KoWorld.to_world(avatar.position)).length() > 16.0:
			continue
		if to_me == 1 and not _is_hostile_id(id):
			continue
		if source_npc and to_me == 2 and not _is_hostile_between(source, id):
			continue
		if id == target and avatar.has_meta("shape_id"):
			var box: = _fx.char_shape_box(avatar)
			if not box.is_empty() and (position - (box[0] + (box[1] - box[0]) * 0.5)).length()\
			<= step * 1.2:
				return {"target": id, "point": position, "keep_position": true}
		var hit = _body_hit_point(KoWorld.to_scene(position), KoWorld.to_scene(reach), avatar)
		if hit != null:
			return {"target": id, "point": KoWorld.to_world(hit)}



	if _objects != null and _object_blocks_skill(target):
		var hit: = _objects.collision.check_collision(position, direction, step)
		if hit["hit"]:
			return {"target": -1, "point": hit["point"] if hit["has_point"] else position}


	var height_now: = position.y - _terrain.height_at(position.x, position.z)
	var height_next: = next.y - _terrain.height_at(next.x, next.z)
	if height_now <= 0.0 or height_now * height_next <= 0.0:
		return {"target": -1, "point": Vector3(position.x, 
			_terrain.height_at(position.x, position.z) + 0.1, position.z)}
	return {}







func _on_flying_hit(owner_id: int, idx: int, target_id: int, point: Vector3) -> void :

	if dead or not _flying_skills.has(idx):
		return
	var skill_id: = int(_flying_skills[idx])
	var at: = [int(point.x), int(point.y), int(point.z)]
	if _debug_skill:
		_write("INIS beceri=%d ok=%d hedef=%d nokta=(%.1f, %.1f, %.1f)"
			%[skill_id, idx, target_id, point.x, point.y, point.z])
	var effecting: = [0, 0, 0, idx, 0, 0] if target_id >= 0 else [at[0], at[1], at[2], idx, 0, 0]
	send_magic(Op.MAGIC_EFFECTING, skill_id, target_id, Vector3.ZERO, effecting, owner_id)
	send_magic(Op.MAGIC_FAIL, skill_id, target_id, Vector3.ZERO, 
		[at[0], at[1], at[2], Op.SKILLMAGIC_FAIL_KILLFLYING, idx, 0], owner_id)
	if owner_id != my_id and target_id != my_id:
		_flying_skills.erase(idx)



func _tick_non_action(delta: float) -> void :

	if not _non_action_casting or dead:
		return

	_non_action_cast_time -= delta
	if _non_action_cast_time > 0.0:
		return

	var skill_id: = _non_action_magic_id
	var target: = _non_action_magic_target
	_non_action_casting = false
	_non_action_cast_time = 0.0
	_non_action_magic_id = 0
	_non_action_magic_target = -1

	var entry: = GameData.skill(skill_id)
	if entry.is_empty():
		return

	send_magic(Op.MAGIC_EFFECTING, skill_id, target, 
		_magic_target_pos if target < 0 else Vector3.ZERO)
	_genie_group_support_cast(skill_id)
	_system_message(GameData.text(IDS_SKILL_USE) % entry.get("name", ""), 
		NOTICE_COLOR)




func _fail_cast(quiet: = false) -> void :
	var skill_id: = _magic_id
	_magic_id = -1
	_casting_time = 0.0


	if skill_id <= 0 or dead:
		return





	if _in_spell_stance():
		(_player as KoCharacter).force_basic()

	var entry: = GameData.skill(skill_id)
	if not entry.is_empty():
		_stop_cast_fx(entry, my_id)



	if GameData.skill_tables(skill_id).has(4):
		_genie_support_answer(skill_id, _magic_target, KoGenieRules.SUPPORT_BROKEN)


	_own_cast_fail_echoes.append([skill_id, quiet, _now()])


	send_magic(Op.MAGIC_FAIL, skill_id, my_id, Vector3.ZERO, 
		[0, 0, 0, Op.SKILLMAGIC_FAIL_CASTING, 0, 0])




func _recv_skill_data(reader: PacketReader) -> void :

	match reader.u8():
		Op.SKILL_DATA_LOAD:

			pass
		Op.SKILL_DATA_AUTO_LOOT_STATE:

			var state: = KoAutoLootRules.read_state(reader)
			var server_on: = bool(state["on"])
			var keep_local_on: = _auto_loot_window != null and _auto_loot_window.on and not server_on
			print("[AUTO_LOOT_TRACE] STATE_RECEIVED server_on=", server_on, " local_ui_on=", (_auto_loot_window.on if _auto_loot_window != null else false), " free=", state["free"], " seconds=", state["seconds"])
			if keep_local_on:
				# Keep the user's local auto-loot switch enabled when the server refuses it.
				# This tests client-side state only; pickup may still require server authorization.
				auto_loot = true
				print("[AUTO_LOOT_TRACE] LOCAL_STATE_OVERRIDE enabled=true")
			else:
				auto_loot = server_on
			_set_auto_loot_right(bool(state["free"]), int(state["seconds"]))
			_show_auto_loot()
			return
		Op.SKILL_DATA_PREMIUM_COUPON:
			_recv_premium_coupon(reader)
			return
		Op.SKILL_DATA_PREMIUM_CHAR_ASK:
			_recv_premium_char_ask()
			return
		Op.SKILL_DATA_LOOT_FILTER:
			loot_skip = KoLootFilterRules.sanitize(reader.u16())
			_show_auto_loot()
			return
		Op.SKILL_DATA_GENIE_SETTINGS_V2:
			_recv_genie_settings(reader)
			return
		Op.SKILL_DATA_GENIE_SETTINGS:

			return
		Op.SKILL_DATA_GENIE_STATE:
			_recv_genie_state(reader)
			return
		_:
			return






	skill_bar.clear()
	var fitted_any: = false
	for _i in Op.MAX_SKILL_SHORTCUTS:
		var skill_id: = reader.u32()
		if skill_id != 0 and skill_id < USABLE_SKILL_ID_MIN:
			var fitted: = KoSkillRules.fitted_skill(skill_id, my_class, _genie_need_skill_of)
			fitted_any = fitted_any or fitted != skill_id
			skill_id = fitted
		if skill_id != 0 and skill_id < USABLE_SKILL_ID_MIN\
		and (_skill_tree_window == null or not _skill_tree_window.has_skill(skill_id)):
			skill_id = 0
		if skill_id != 0 and GameData.skill(skill_id).is_empty():
			skill_id = 0
		skill_bar.append(skill_id)

	if _hotkey_bar != null:
		_hotkey_bar.set_slots(skill_bar)
		_hotkey_bar.set_page(0)
	if fitted_any:
		send_skill_data_save()


	for pair in _pending_set_skills:
		if _hotkey_bar != null:
			_hotkey_bar.set_skill(int(pair[0]), int(pair[1]))
	if not _pending_set_skills.is_empty():
		_pending_set_skills.clear()
		skill_bar = _hotkey_bar.slots.duplicate()

	var names: = PackedStringArray()
	for index in Op.MAX_SKILL_SHORTCUTS:
		if index < skill_bar.size() and skill_bar[index] > 0:
			names.append("%d %s" % [index + 1, 
				GameData.skill(skill_bar[index]).get("name", skill_bar[index])])
	_write("Kisayollar: " + (", ".join(names) if names.size() > 0 else "bos"))




	if _pending_learn >= 0 and _skill_tree_window != null:
		var tree_slot: = _pending_learn
		_pending_learn = -1
		var picked: = _skill_tree_window.skill_at(tree_slot)
		if picked > 0:
			_on_skill_picked(picked)

	if _pending_drag.size() == 2:
		var drag: = _pending_drag.duplicate()
		_pending_drag.clear()
		_test_drag_skill(drag[0], drag[1])

	if not _pending_skills.is_empty():
		_skill_test_base = Time.get_ticks_msec()





func _tick_skill_tests() -> void :
	if _skill_test_base < 0 or _hotkey_bar == null:
		return

	var elapsed: = (Time.get_ticks_msec() - _skill_test_base) / 1000.0
	for index in range(_pending_skills.size() - 1, -1, -1):
		var pending: Dictionary = _pending_skills[index]
		if elapsed < float(pending["delay"]):
			continue

		_pending_skills.remove_at(index)
		if bool(pending.get("key", false)):


			for pressed in [true, false]:
				var key: = InputEventKey.new()
				key.keycode = KEY_1 + int(pending["slot"])
				key.physical_keycode = key.keycode
				key.pressed = pressed
				Input.parse_input_event(key)
		else:
			_hotkey_bar.use_slot(int(pending["slot"]))



func _test_drag_skill(tree_slot: int, hotkey_slot: int) -> void :
	if _skill_tree_window == null or _hotkey_bar == null:
		return

	if not _skill_tree_window.visible:
		_toggle_window("skill")
	await get_tree().process_frame

	var skill_id: = _skill_tree_window.skill_at(tree_slot)
	var icon: = _skill_tree_window.icon_for_skill(skill_id)
	var target: = _hotkey_bar.slot_rect(hotkey_slot)
	if icon == null or target.size == Vector2.ZERO:
		_write("Surukleme testi: ikon ya da yuva bulunamadi.")
		return

	var from: = icon.get_global_rect().get_center()
	var to: = target.get_center()

	await _drag_mouse(from, to)
	_write("Surukleme: beceri %d -> yuva %d (sonuc %d)"
		%[skill_id, hotkey_slot, _hotkey_bar.skill_at(hotkey_slot)])


func _drag_mouse(from: Vector2, to: Vector2, 
		button: = MOUSE_BUTTON_LEFT) -> void :
	Input.warp_mouse(from)
	var press: = InputEventMouseButton.new()
	press.button_index = button
	press.pressed = true
	press.position = from
	press.global_position = from
	Input.parse_input_event(press)
	await get_tree().process_frame



	for step in 4:
		var point: = from.lerp(to, float(step + 1) / 4.0)
		Input.warp_mouse(point)

		var motion: = InputEventMouseMotion.new()
		motion.button_mask = MOUSE_BUTTON_MASK_RIGHT\
		if button == MOUSE_BUTTON_RIGHT else MOUSE_BUTTON_MASK_LEFT
		motion.position = point
		motion.global_position = point
		motion.relative = point - from
		Input.parse_input_event(motion)
		await get_tree().process_frame

	var release: = InputEventMouseButton.new()
	release.button_index = button
	release.pressed = false
	release.position = to
	release.global_position = to
	Input.parse_input_event(release)
	await get_tree().process_frame












const ACT_FLAGS: = ["--tap", "--rtap", "--hold", "--swipe", "--pinch", "--key", 
	"--toggle", "--cursor"]
var _pending_acts: Array[Dictionary] = []

var _act_delay: = 2.0



var _pending_exit: = ""
var _exit_test_delay: = 0.0

func _run_acts(acts: Array[Dictionary]) -> void :
	for act in acts:
		await get_tree().create_timer(_act_delay).timeout
		var parts: PackedStringArray = str(act["arg"]).split(",", false)
		match act["kind"]:
			"tap":
				await _act_click(_act_point(parts[0]), parts.has("dbl"))
			"rtap":
				await _act_click(_act_point(parts[0]), parts.has("dbl"), MOUSE_BUTTON_RIGHT)
			"hold":
				var seconds: = 0.7
				for part in parts.slice(1):
					if part.is_valid_float():
						seconds = float(part)
				await _act_hold(_act_point(parts[0]), seconds)
			"swipe":

				if parts.size() >= 2:
					await _drag_mouse(_act_point(parts[0]), _act_point(parts[1]), 
						MOUSE_BUTTON_RIGHT if parts.has("right") else MOUSE_BUTTON_LEFT)
			"pinch":
				await _act_pinch(float(parts[0]))
			"toggle":

				_on_command(parts[0])
			"cursor":

				var at: = _act_point(parts[0])
				Input.warp_mouse(at)
				_act_motion(at)
			"key":


				var keycode: = OS.find_keycode_from_string(parts[0])
				var hold: = float(parts[1]) if parts.size() > 1\
				and parts[1].is_valid_float() else 0.0
				for pressed in [true, false]:
					var key: = InputEventKey.new()
					key.keycode = keycode
					key.physical_keycode = keycode
					key.pressed = pressed

					if pressed and parts[0].length() == 1:
						key.unicode = parts[0].unicode_at(0)
					Input.parse_input_event(key)
					if pressed and hold > 0.0:
						await get_tree().create_timer(hold).timeout
				await get_tree().process_frame
		await get_tree().process_frame
		var page_slots: Array[int] = []
		if _hotkey_bar != null:
			for slot in _hotkey_bar.page_size:
				page_slots.append(_hotkey_bar.skill_at(slot))
		_write("ACT %s %s -> alan=%d okuma=%d hedef=%d can=%d/%d saldiri=%s konum=(%.1f,%.1f) yaw=%.2f kam=%.2f/%.2f sayfa=%d kurulu=%d/%d yuvalar=%s sag_el=%d canta0=%d yuru=%s kosu=%s otur=%s yaziyor=%s sersem=%s ben=%d/%d puan=%s" % [
			act["kind"], act["arg"], _region_state, _magic_id, 
			target_id, target_hp, target_max_hp, str(attacking), 
			_position.x, _position.z, _yaw, _camera_yaw, _camera_distance, 
			-1 if _hotkey_bar == null else _hotkey_bar.page, 
			-1 if _hotkey_bar == null else _hotkey_bar.armed_page, 
			-1 if _hotkey_bar == null else _hotkey_bar.armed_slot, 
			str(page_slots), _equipped_id(Op.SLOT_HAND_RIGHT), 
			0 if inventory.is_empty() else int(inventory[0].get("id", 0)), 
			str(_target_or_pos_move), str(running), 
			str(sitting), str(_is_typing()), str(_stunned), 
			hp, max_hp, str(skill_points)])
		if _target_bar != null:
			_write("ACT hedef cubugu: " + _target_bar.debug_state())
		if _target_symbol != null:
			_write("ACT nesne hedefi: %d halka=%s konum=%s olcek=%s" % [_object_target_id, str(_target_symbol.visible), 
				str(KoWorld.to_world(_target_symbol.position)), str(_target_symbol.scale)])
		if _trade_window != null:
			var offered: Array = []
			var received: Array = []
			for pair: Array in [[_trade_window.my_items, offered], 
					[_trade_window.other_items, received]]:
				for item: Dictionary in pair[0]:
					if not item.is_empty():
						pair[1].append("%d x%d" % [int(item["id"]), int(item.get("count", 0))])
			_write("ACT takas: durum=%d kese=%d benim_altin=%d karsi_altin=%d bekleme=%s sunulan=%s karsinin=%s miktar_kutusu=%s altin_kutusu=%s" % [
				_per_trade_state, gold, _trade_window.money_my, _trade_window.money_other, 
				str(KoUiManager.wait_from_server), str(offered), str(received), 
				str(_countable_edit != null and _countable_edit.visible), 
				str(_trade_edit_dialog != null and _trade_edit_dialog.visible)])
		if _merchant_window != null and _merchant_buy_window != null:
			var stall: Array = []
			for listing in _merchant_window.listings:
				if listing != null:
					stall.append("%d x%d @%d" % [int(listing["id"]), 
						int(listing["count"]), int(listing["price"])])
			var buying: Array = []
			for listing: Dictionary in _merchant_buy_window.listings:
				if not listing.is_empty():
					buying.append("%d x%d" % [int(listing["id"]), int(listing.get("count", 0))])
			_write("ACT tezgah: durum=%d kese=%d kurulan=%s alinan=%s satici_alt=%s alici_alt=%s" % [
				_merchant_state, gold, str(stall), str(buying), 
				"-" if _merchant_window.child_ui == null else str(_merchant_window.child_ui.name), 
				"-" if _merchant_buy_window.child_ui == null else str(_merchant_buy_window.child_ui.name)])
		if not _whisper_windows.is_empty():

			var talks: Array = []
			for key in _whisper_order:
				var talk: KoWhisperWindow = _whisper_windows[key]
				talks.append("%s:%s%s" % [talk.target, "kutu" if talk.is_open() else "cubuk", 
					"*" if talk.has_unread() else ""])
			_write("ACT pm: %s yaziyor=%s" % [str(talks), str(_whisper_typing())])
		if _gender_change_window != null and _gender_change_window.visible:
			var preview: = _gender_change_window.preview.character
			_write("ACT gender: secilen=%d yuz=%d sac=%d liste=%s bekliyor=%s onizleme=%d" % [
				_gender_change_window.selected_race(), _gender_change_window.face, _gender_change_window.hair, 
				str(_gender_change_window.targets), str(_gender_change_window.waiting), 
				0 if preview == null else preview.look_id])


func _tick_target_name_test() -> void :
	if _pending_target_name == "" or not in_world:
		return
	for id: int in users:
		if str(users[id].get("name", "")) == _pending_target_name and users[id].has("position"):
			_target_select(id)
			if target_id == id:
				var there: Vector3 = users[id]["position"]
				_write("Test hedefi: %s (id %d, %.1f m)" % [_pending_target_name, id, 
					Vector2(there.x - _position.x, there.z - _position.z).length()])
				_pending_target_name = ""
			return



func _tick_trade_name_test() -> void :
	if _pending_trade_name == "" or not in_world:
		return


	if _now() - _trade_name_try_time < 1.0:
		return
	_trade_name_try_time = _now()
	for id: int in users:
		if str(users[id].get("name", "")) == _pending_trade_name:
			_target_select(id)
			_request_trade_with_target()
			if _per_trading():
				_pending_trade_name = ""
				_write("Takas istegi gonderildi: %s (id %d)" % [users[id]["name"], id])
			return

func _act_point(token: String) -> Vector2:
	var view: = get_viewport().get_visible_rect().size
	if token == "target":
		return _act_layer_to_window(_act_project(
			npcs.get(target_id, users.get(target_id, {}))))
	if token == "npc" or token == "past":
		var best: = -1
		var best_distance: = INF
		for id in npcs:
			if _is_avatar_dead(id) or not npcs[id].has("position"):
				continue
			var distance: = (_ground_position(npcs[id]["position"])
				- _position).length()
			if distance < best_distance and _screen_distance(npcs[id], view * 0.5) >= 0.0:
				best_distance = distance
				best = id
		if token == "past" and best >= 0:

			var body: Vector3 = _ground_position(npcs[best]["position"])
			var away: = (body - _position) * Vector3(1.0, 0.0, 1.0)
			return _act_layer_to_window(_act_project(
				{"position": body + away.normalized() * 5.0}))
		return _act_layer_to_window(_act_project(npcs.get(best, {})))
	if token == "ground":

		return _act_viewport_to_window(view * 0.5 + Vector2(0.0, -100.0))
	if token.begins_with("slot:") and _hotkey_bar != null:
		return _act_layer_to_window(
			_hotkey_bar.slot_rect(int(token.substr(5))).get_center())
	if token.begins_with("tree:") and _skill_tree_window != null:
		var icon: = _skill_tree_window.icon_for_skill(
			_skill_tree_window.skill_at(int(token.substr(5))))
		return _act_layer_to_window(icon.get_global_rect().get_center())\
		if icon != null else Vector2.ZERO
	if token.begins_with("bag:") and _inventory_window != null:
		return _act_layer_to_window(_inventory_window.slot_rect(
			KoInventory.AREA_BAG, int(token.substr(4))).get_center())
	if token.begins_with("user:"):

		for id: int in users:
			if str(users[id].get("name", "")) == token.substr(5):
				return _act_layer_to_window(_act_project(users[id]))
		return Vector2.ZERO
	if token.begins_with("menu:"):

		var row: BaseButton = _player_menu.row_button(int(token.substr(5)))\
		if _player_menu != null and _player_menu.visible else null
		return _act_layer_to_window(row.get_global_rect().get_center()) if row != null else Vector2.ZERO
	if token.begins_with("pm:"):

		var pm: KoWhisperWindow = _whisper_windows.get(token.substr(3).to_lower())
		if pm == null or not pm.visible:
			return Vector2.ZERO
		var pm_rect: = pm.get_global_rect()
		return _act_layer_to_window(Vector2(pm_rect.get_center().x, 
			pm_rect.position.y + 11.0 if pm.is_open() else pm_rect.get_center().y))
	if token.begins_with("sign:"):

		var ids: = merchants.keys()
		ids.sort()
		for id: int in ids:
			var sign: KoMerchantSign = merchants[id].get("sign")
			if id != my_id and sign != null and sign.visible:
				return _act_layer_to_window(sign.slot_rect(int(token.substr(5))).get_center())
		return Vector2.ZERO
	if token.begins_with("equip:") and _inventory_window != null:
		return _act_layer_to_window(_inventory_window.slot_rect(
			KoInventory.AREA_EQUIP, int(token.substr(6))).get_center())
	if token.begins_with("msgbox:"):

		var box: KoMessageBox = null if _messages == null else _messages.focus_box()
		var button: Node = null if box == null else UifLoader.find_node(box.form, token.substr(7))
		return _act_layer_to_window((button as Control).get_global_rect().get_center())\
		if button is Control else Vector2.ZERO
	if token.begins_with("win:"):

		var fields: = token.split(":")
		var window: = _ui.window_layer.find_child(fields[1], true, false) as KoWindow\
		if fields.size() == 3 else null
		var node: Node = null if window == null else UifLoader.find_node(window.form, fields[2])
		return _act_layer_to_window((node as Control).get_global_rect().get_center())\
		if node is Control else Vector2.ZERO
	if token.begins_with("shopmsg:"):

		var box: KoWindow = null if _shop_window == null else _shop_window.child_ui
		var node: Node = null if box == null else UifLoader.find_node(box.form, token.substr(8))
		return _act_layer_to_window((node as Control).get_global_rect().get_center())\
		if node is Control else Vector2.ZERO
	if token.begins_with("anvilmsg:") or token.begins_with("ringmsg:"):

		var owner_window: KoWindow = _ring_upgrade_window if token.begins_with("ringmsg:")\
		else _item_upgrade_window
		var box: KoWindow = null if owner_window == null else owner_window.child_ui
		var node: Node = null if box == null else UifLoader.find_node(box.form, token.get_slice(":", 1))
		return _act_layer_to_window((node as Control).get_global_rect().get_center())\
		if node is Control else Vector2.ZERO
	if token.begins_with("ptrade:") or token.begins_with("msell:")\
	or token.begins_with("mbuy:") or token.begins_with("shop:")\
	or token.begins_with("anvil:") or token.begins_with("ware:")\
	or token.begins_with("ring:"):





		var fields: = token.split(":")
		var window: KoWindow = {"ptrade": _trade_window, "msell": _merchant_window, 
			"mbuy": _merchant_buy_window, "shop": _shop_window, 
			"anvil": _item_upgrade_window, "ware": _warehouse_window, 
			"ring": _ring_upgrade_window}.get(fields[0])
		if window == null or fields.size() != 3:
			return Vector2.ZERO
		return _act_layer_to_window(
			window.call("slot_rect", fields[1], int(fields[2])).get_center())
	var xy: = token.split(":")
	return Vector2(float(xy[0]), float(xy[1])) if xy.size() == 2 else Vector2.ZERO



func _act_layer_to_window(point: Vector2) -> Vector2:
	return _act_viewport_to_window(point * _ui.ui_scale)


func _act_viewport_to_window(point: Vector2) -> Vector2:
	return KoTouchControls.viewport_to_window(get_viewport(), point)


func _act_project(entry: Dictionary) -> Vector2:
	if not entry.has("position"):
		return Vector2.ZERO
	var world: Vector3 = entry["position"]
	world.y = _terrain.height_at(world.x, world.z) + 0.9
	return _world_to_design(KoWorld.to_scene(world))

func _act_click(at: Vector2, double_click: bool, 
		button: = MOUSE_BUTTON_LEFT) -> void :
	Input.warp_mouse(at)
	_act_motion(at)
	await get_tree().process_frame
	var hovered: = get_viewport().gui_get_hovered_control()
	_write("ACT nokta (%.0f,%.0f) ustundeki=%s" % [at.x, at.y, 
		"-" if hovered == null else str(hovered.get_path())])
	_act_button(at, true, double_click, button)
	await get_tree().process_frame
	_act_button(at, false, false, button)
	await get_tree().process_frame

func _act_hold(at: Vector2, seconds: float) -> void :
	Input.warp_mouse(at)
	_act_motion(at)
	await get_tree().process_frame
	var hovered: = get_viewport().gui_get_hovered_control()
	_write("ACT nokta (%.0f,%.0f) ustundeki=%s" % [at.x, at.y, 
		"-" if hovered == null else str(hovered.get_path())])
	_act_button(at, true)
	await get_tree().create_timer(seconds).timeout
	_act_button(at, false)
	await get_tree().process_frame

func _act_button(at: Vector2, pressed: bool, double_click: = false, 
		index: = MOUSE_BUTTON_LEFT) -> void :
	var button: = InputEventMouseButton.new()
	button.button_index = index
	button.pressed = pressed
	button.double_click = double_click
	button.position = at
	button.global_position = at
	var mask: = MOUSE_BUTTON_MASK_RIGHT if index == MOUSE_BUTTON_RIGHT\
	else MOUSE_BUTTON_MASK_LEFT
	button.button_mask = mask if pressed else 0
	Input.parse_input_event(button)

func _act_motion(at: Vector2) -> void :
	var motion: = InputEventMouseMotion.new()
	motion.position = at
	motion.global_position = at
	Input.parse_input_event(motion)




func _act_pinch(pixels: float) -> void :
	var size: = get_viewport().get_visible_rect().size
	var center: = _act_viewport_to_window(Vector2(size.x * 0.75, size.y * 0.5))
	var starts: = [center + Vector2(-60.0, 0.0), center + Vector2(60.0, 0.0)]
	for finger in 2:
		var touch: = InputEventScreenTouch.new()
		touch.index = finger
		touch.position = starts[finger]
		touch.pressed = true
		Input.parse_input_event(touch)
	await get_tree().process_frame

	const STEPS: = 6
	for step in STEPS:
		var shift: = pixels * 0.5 * float(step + 1) / STEPS
		for finger in 2:
			var drag: = InputEventScreenDrag.new()
			drag.index = finger
			var direction: = -1.0 if finger == 0 else 1.0
			drag.position = starts[finger] + Vector2(direction * shift, 0.0)
			Input.parse_input_event(drag)
		await get_tree().process_frame

	for finger in 2:
		var touch: = InputEventScreenTouch.new()
		touch.index = finger
		touch.position = starts[finger] + Vector2((-1.0 if finger == 0 else 1.0) * pixels * 0.5, 0.0)
		touch.pressed = false
		Input.parse_input_event(touch)
	await get_tree().process_frame


func send_skill_data_load() -> void :
	var writer: = PacketWriter.new(Op.WIZ_SKILLDATA)
	writer.u8(Op.SKILL_DATA_LOAD)
	Net.send(writer)





var auto_loot: = false
var loot_skip: = KoLootFilterRules.TAKE_ALL


var auto_loot_free: = false
var auto_loot_end_msec: = 0
var _auto_loot_window: KoAutoLootWindow

var _auto_loot_save_in: = -1.0

func _build_auto_loot_ui(screen: Vector2) -> void :
	_auto_loot_window = KoAutoLootWindow.create(Session.nation)
	if _auto_loot_window == null:
		return
	_auto_loot_window.settings_changed.connect( func() -> void :
		print("[AUTO_LOOT_TRACE] UI_CHANGE ui_on=", _auto_loot_window.on, " server_on=", auto_loot, " save_in_before=", _auto_loot_save_in, " free=", auto_loot_free, " premium_allowed=", premium_features_allowed())
		_auto_loot_save_in = KoLootFilterRules.SAVE_DELAY)

	_auto_loot_window.visibility_changed.connect( func() -> void :
		if not _auto_loot_window.visible:
			_flush_auto_loot())
	_auto_loot_window.set_state(auto_loot, loot_skip)
	_add_hud_window(_auto_loot_window, 0, _centered(screen, _auto_loot_window))
	_show_auto_loot_right()


func _command_toggle_auto_loot() -> void :
	if _auto_loot_window != null:
		_auto_loot_window.toggle()


func _command_toggle_drop_search() -> void :
	if _drop_search_window == null:
		return
	if _drop_search_window.visible:
		_drop_search_window.close()
	else:
		_drop_search_window.open()


func _command_toggle_event_schedule() -> void :
	if _event_schedule_window == null:
		return
	if _event_schedule_window.visible:
		_event_schedule_window.close()
	else:
		_event_schedule_window.open()





func _event_list_position(box: Vector2) -> Vector2:
	var area: = _hud_rect()
	if _mobile_hud != null and _mobile_hud.active:
		return KoEventCountdownList.below_spot(_mobile_hud.event_list_anchor(), area, box)
	var obstacles: Array[Rect2] = []
	for child in _ui.window_layer.get_children():
		if child is KoWindow and (child as KoWindow).visible and (child as KoWindow).ui_style & HIDE_UNABLE:
			obstacles.append((child as KoWindow).get_rect())
	if _hotkey_bar != null:
		obstacles.append_array(_hotkey_bar.touch_rects())
	if _mobile_hud != null:
		obstacles.append(_mobile_hud.switch_rect())
	return KoEventCountdownList.bottom_right_spot(area, box, obstacles)


func _event_list_font_px() -> int:
	var line: Control = null if _chat_window == null else _chat_window.help_line()
	return KoEventCountdownList.DEFAULT_FONT_PX if line == null else line.get_theme_font_size("font_size")


func _show_auto_loot() -> void :
	if _auto_loot_window != null and _auto_loot_save_in < 0.0:
		_auto_loot_window.set_state(auto_loot, loot_skip)


func _tick_auto_loot(delta: float) -> void :
	if _auto_loot_save_in < 0.0:
		return
	_auto_loot_save_in -= delta
	if _auto_loot_save_in < 0.0:
		_send_auto_loot_changes()


func _flush_auto_loot() -> void :
	if _auto_loot_save_in >= 0.0:
		_auto_loot_save_in = -1.0
		_send_auto_loot_changes()




func _auto_loot_refuse_without_premium() -> void :
	print("[AUTO_LOOT_TRACE] PREMIUM_GUARD ui_exists=", _auto_loot_window != null, " ui_on=", (_auto_loot_window.on if _auto_loot_window != null else false), " server_on=", auto_loot, " free=", auto_loot_free, " premium_allowed=", premium_features_allowed())
	if _auto_loot_window == null or not _auto_loot_window.on or auto_loot or premium_features_allowed():
		return
	_auto_loot_window.set_state(false, _auto_loot_window.skip)
	_system_message(KoPremiumFeatureRules.notice(), ERROR_COLOR)


func _send_auto_loot_changes() -> void :
	print("[AUTO_LOOT_TRACE] SAVE_FLUSH ui_on=", (_auto_loot_window.on if _auto_loot_window != null else false), " local_on=", auto_loot, " skip_ui=", (_auto_loot_window.skip if _auto_loot_window != null else -1), " skip_local=", loot_skip)
	if _auto_loot_window.on != auto_loot:
		auto_loot = _auto_loot_window.on
		send_auto_loot_set(auto_loot)
	if _auto_loot_window.skip != loot_skip:
		loot_skip = _auto_loot_window.skip
		send_loot_filter_set(loot_skip)


func send_auto_loot_set(on: bool) -> void :
	print("[AUTO_LOOT_TRACE] SEND_SET on=", on, " server_on_before=", auto_loot, " free=", auto_loot_free, " premium_allowed=", premium_features_allowed())
	var writer: = PacketWriter.new(Op.WIZ_SKILLDATA)
	writer.u8(Op.SKILL_DATA_AUTO_LOOT_SET)
	writer.u8(1 if on else 0)
	send_premium_feature(writer)


func send_loot_filter_set(skip: int) -> void :
	var writer: = PacketWriter.new(Op.WIZ_SKILLDATA)
	writer.u8(Op.SKILL_DATA_LOOT_FILTER_SET)
	writer.u16(skip)
	Net.send(writer)


func send_skill_data_save() -> void :
	var writer: = PacketWriter.new(Op.WIZ_SKILLDATA)
	writer.u8(Op.SKILL_DATA_SAVE)
	for index in Op.MAX_SKILL_SHORTCUTS:
		writer.u32(skill_bar[index] if index < skill_bar.size() else 0)
	Net.send(writer)


func send_skill_point(tree: int) -> void :
	var writer: = PacketWriter.new(Op.WIZ_SKILLPT_CHANGE)
	writer.u8(tree)
	Net.send(writer)





func _on_skill_point(tree: int) -> bool:
	if skill_points.size() < 9:
		return false

	if skill_points[0] <= 0:
		_system_message(GameData.text(IDS_SKILL_POINT_EXTRA_NOT_EXIST), 
			ERROR_COLOR)
		return false


	if tree <= 4:
		_system_message(GameData.text(IDS_SKILL_POINT_NOT_YET), ERROR_COLOR)
		return false



	if my_class in BASE_CLASSES:
		_system_message(
			GameData.text(IDS_SKILL_POINT_BEFORE_CLASS_CHANGE), ERROR_COLOR)
		return false


	if tree == 8 and my_class in FIRST_JOB_CLASSES:
		_system_message(GameData.text(IDS_SKILL_POINT_NOT_YET), ERROR_COLOR)
		return false



	if not KoSkillRules.can_add_tree_point(tree, skill_points[tree], my_level):
		_system_message(GameData.text(IDS_SKILL_UP_INVALID), ERROR_COLOR)
		return false

	skill_points[0] -= 1
	skill_points[tree] += 1
	send_skill_point(tree)
	_update_skill_tree(true)
	return true




func _on_skill_picked(skill_id: int) -> void :
	if _refused_as_passive(skill_id):
		return
	if _hotkey_bar == null:
		return

	var slot: = _hotkey_bar.first_free_slot()
	if slot >= 0:
		_hotkey_bar.set_skill(slot, skill_id)
		_on_hotkey_slots_changed()



func _on_hotkey_slots_changed() -> void :
	skill_bar = _hotkey_bar.slots.duplicate()
	send_skill_data_save()





func _on_buff_cancel(skill_id: int, icon: Control) -> void :

	if KoTransformRules.is_opener(skill_id):
		send_cancel_transformation()
		return
	if GameData.skill(skill_id).is_empty() or not _is_positive_magic(skill_id):
		return
	if GameData.skill_tables(skill_id).has(3) and _buff_bar != null:
		_buff_bar.expire_icon(icon)
	send_magic(Op.MAGIC_CANCEL, skill_id, my_id)


func _is_positive_magic(skill_id: int) -> bool:
	if GameData.skill(skill_id).is_empty():
		return true
	var tables: = GameData.skill_tables(skill_id)
	if tables.has(3):
		var type3: = GameData.skill_type(skill_id, 3)
		if type3.is_empty():
			return true
		var key: = Op.DURATION_EXPIRED_DAMAGE
		if int(type3.get("start_damage", 0)) > 0\
		or (int(type3.get("start_damage", 0)) == 0
				and int(type3.get("dura_damage", 0)) > 0):
			key = Op.DURATION_EXPIRED_HEAL
		key += int(type3.get("dd_type", 0))
		return key == Op.DURATION_EXPIRED_HEAL

	if tables.has(9):
		return true
	if tables.has(4):
		var type4: = GameData.skill_type(skill_id, 4)
		if type4.is_empty():
			return true
		match int(type4.get("buff_type", 0)):
			Op.BUFF_MAGIC_POWER:
				return int(type4.get("magic_attack", 0)) > 100
			Op.BUFF_EXP, Op.BUFF_LOYALTY, Op.BUFF_NOAH_BONUS:
				return int(type4.get("exp_pct", 0)) > 100
			Op.BUFF_WEAPON_DAMAGE:
				return int(type4.get("attack", 0)) > 0
			Op.BUFF_WEAPON_AC:
				return int(type4.get("ac", 0)) > 0

			Op.BUFF_MAX_HP:
				return KoSkillRules.is_positive_max_pool_buff(int(type4.get("max_hp", 0)), 
					int(type4.get("max_hp_pct", 100)), int(type4.get("max_mp", 0)), 
					int(type4.get("max_mp_pct", 100)))
			Op.BUFF_AC:
				return int(type4.get("ac", 0)) > 0
			Op.BUFF_RESIZE:
				return true

			Op.BUFF_HIT_RATE:
				return KoSkillRules.is_positive_hit_rate_buff(int(GameData.skill(skill_id).get("target", 0)))
			Op.BUFF_ATTACK:
				return int(type4.get("attack", 0)) > 100
			Op.BUFF_ATTACK_SPEED:
				return int(type4.get("attack_speed", 0)) > 100
			Op.BUFF_SPEED, Op.BUFF_SPEED2:
				return int(type4.get("move_speed", 0)) > 100

			Op.BUFF_ATTACK_SPEED_ARMOR, Op.BUFF_MANA_ABSORB:
				return true
			Op.BUFF_ABILITY:
				for stat_name in ["str", "sta", "dex", "intel", "map"]:
					if int(type4.get(stat_name, 0)) > 0:
						return true
			Op.BUFF_RESIST:
				for resist_name in RESIST_ORDER:
					if int(type4.get("resist_" + resist_name, 0)) > 0:
						return true
	return false






func _update_skill_tree(keep_tab: bool = false) -> void :
	if _skill_tree_window != null:
		_skill_tree_window.update_tree(skill_points, my_class, my_level, keep_tab)







const ATTACH_DUAL: = 0
const ATTACH_HAND_RIGHT: = 1
const ATTACH_HAND_LEFT: = 2
const ATTACH_TWOHAND_RIGHT: = 3
const ATTACH_TWOHAND_LEFT: = 4
const ATTACH_UPPER: = 5
const ATTACH_LOWER: = 6
const ATTACH_HEAD: = 7
const ATTACH_ARM: = 8
const ATTACH_FOOT: = 9
const ATTACH_EAR: = 10
const ATTACH_NECK: = 11
const ATTACH_FINGER: = 12
const ATTACH_CLOAK: = 13
const ATTACH_BELT: = 14


const ATTACH_FIXED_SLOT: = {
	ATTACH_HAND_RIGHT: Op.SLOT_HAND_RIGHT, ATTACH_HAND_LEFT: Op.SLOT_HAND_LEFT, 
	ATTACH_HEAD: Op.SLOT_HEAD, ATTACH_NECK: Op.SLOT_NECK, 
	ATTACH_UPPER: Op.SLOT_BREAST, ATTACH_CLOAK: Op.SLOT_SHOULDER, 
	ATTACH_BELT: Op.SLOT_WAIST, ATTACH_LOWER: Op.SLOT_LEG, 
	ATTACH_ARM: Op.SLOT_GLOVE, ATTACH_FOOT: Op.SLOT_FOOT, 
}



const USABLE_SKILL_ID_MIN: = 450000



const IDS_MSG_VALID_CLASSNRACE_INVALID_RACE: = 3018
const IDS_MSG_VALID_CLASSNRACE_LOW_CHA: = 3019
const IDS_MSG_VALID_CLASSNRACE_LOW_DEX: = 3020
const IDS_MSG_VALID_CLASSNRACE_LOW_INT: = 3021
const IDS_MSG_VALID_CLASSNRACE_LOW_POWER: = 3023
const IDS_MSG_VALID_CLASSNRACE_LOW_RANK: = 3024
const IDS_MSG_VALID_CLASSNRACE_LOW_STR: = 3025
const IDS_MSG_VALID_CLASSNRACE_LOW_TITLE: = 3026
const IDS_MSG_VALID_CLASSNRACE_INVALID_CLASS: = 3028



const EQUIP_FAIL_COLOR: = Color8(255, 59, 59)
const EQUIP_FAIL_DEX_COLOR: = Color8(255, 16, 16)



const EQUIP_STAT_CHECKS: = [
	["need_str", "str", IDS_MSG_VALID_CLASSNRACE_LOW_POWER], 
	["need_sta", "sta", IDS_MSG_VALID_CLASSNRACE_LOW_STR], 
	["need_dex", "dex", IDS_MSG_VALID_CLASSNRACE_LOW_DEX], 
	["need_intel", "intel", IDS_MSG_VALID_CLASSNRACE_LOW_INT], 
	["need_cha", "cha", IDS_MSG_VALID_CLASSNRACE_LOW_CHA], 
]








func _is_valid_race_and_class(item_id: int) -> bool:
	var failure: = _equip_failure(item_id)
	if failure == 0:
		return true

	_system_message(GameData.text(failure), 
		EQUIP_FAIL_DEX_COLOR if failure == IDS_MSG_VALID_CLASSNRACE_LOW_DEX
		else EQUIP_FAIL_COLOR)
	if _debug_skill:
		_write("KUSANMA red esya=%d ileti=%d" % [item_id, failure])
	return false


func _equip_failure(item_id: int) -> int:
	var needs: = GameData.equip_requirements(item_id)
	if needs.is_empty():
		return IDS_MSG_VALID_CLASSNRACE_INVALID_RACE

	var need_race: int = needs["need_race"]
	if need_race != 0 and need_race != my_race:
		return IDS_MSG_VALID_CLASSNRACE_INVALID_RACE
	if not GameData.class_satisfies_need(my_class, needs["need_class"], 
			needs["class"]):
		return IDS_MSG_VALID_CLASSNRACE_INVALID_CLASS
	if my_rank < int(needs["need_rank"]):
		return IDS_MSG_VALID_CLASSNRACE_LOW_RANK
	if my_title < int(needs["need_title"]):
		return IDS_MSG_VALID_CLASSNRACE_LOW_TITLE

	for check in EQUIP_STAT_CHECKS:
		if int(stats.get(check[1], 0)) < int(needs[check[0]]):
			return check[2]
	return 0


const ITEM_POS_SONGPYUN: = 17





func _item_type_known(item_id: int) -> bool:
	var entry = GameData.item(item_id)
	if entry == null:
		return false
	var attach: = int(entry.get("attach", -1))
	return attach >= ATTACH_DUAL and attach <= ITEM_POS_SONGPYUN



func _item_is_plug(item_id: int) -> bool:
	var entry = GameData.item(item_id)
	if entry == null:
		return false
	var attach: = int(entry.get("attach", -1))
	return attach >= ATTACH_DUAL and attach <= ATTACH_TWOHAND_LEFT



const INV_TO_ARM_INVALID: = -2
const INV_TO_ARM_NO_TARGET: = -1






func _valid_inv_to_arm(item_id: int, slot: int) -> int:
	if not _item_type_known(item_id) or not _is_valid_race_and_class(item_id):
		return INV_TO_ARM_INVALID

	var attach: = int(GameData.item(item_id).get("attach", -1))
	var valid: = false
	match slot:
		Op.SLOT_HAND_RIGHT:
			return _hand_target(attach, ATTACH_HAND_RIGHT, 
				ATTACH_TWOHAND_RIGHT, ATTACH_TWOHAND_LEFT, 
				Op.SLOT_HAND_RIGHT, Op.SLOT_HAND_LEFT)
		Op.SLOT_HAND_LEFT:
			return _hand_target(attach, ATTACH_HAND_LEFT, 
				ATTACH_TWOHAND_LEFT, ATTACH_TWOHAND_RIGHT, 
				Op.SLOT_HAND_LEFT, Op.SLOT_HAND_RIGHT)
		Op.SLOT_EAR_RIGHT, Op.SLOT_EAR_LEFT:
			valid = attach == ATTACH_EAR
		Op.SLOT_RING_RIGHT, Op.SLOT_RING_LEFT:
			valid = attach == ATTACH_FINGER
		var fixed:
			valid = int(ATTACH_FIXED_SLOT.get(attach, -1)) == fixed
	return INV_TO_ARM_NO_TARGET if valid else INV_TO_ARM_INVALID







func _hand_target(attach: int, one_hand: int, two_hand: int, 
		other_two_hand: int, this_slot: int, other_slot: int) -> int:
	var this_full: = _equipped_id(this_slot) > 0
	var other_id: = _equipped_id(other_slot)

	var blocked: = false
	if attach == ATTACH_DUAL or attach == one_hand:
		var other = GameData.item(other_id)
		blocked = other != null and int(other.get("attach", -1)) == other_two_hand
	elif attach == two_hand:
		blocked = other_id > 0
	else:
		return INV_TO_ARM_INVALID

	if blocked:
		return INV_TO_ARM_INVALID if this_full else other_slot
	return this_slot if this_full else INV_TO_ARM_NO_TARGET





func _valid_arm_to_arm(item_id: int, slot: int) -> bool:
	if not _item_type_known(item_id) or not _is_valid_race_and_class(item_id):
		return false

	var attach: = int(GameData.item(item_id).get("attach", -1))
	match slot:
		Op.SLOT_EAR_RIGHT, Op.SLOT_EAR_LEFT:
			return attach == ATTACH_EAR
		Op.SLOT_HAND_RIGHT, Op.SLOT_HAND_LEFT:
			return attach == ATTACH_DUAL
		Op.SLOT_RING_RIGHT, Op.SLOT_RING_LEFT:
			return attach == ATTACH_FINGER
	return false







func _arm_destination(bag_index: int) -> int:
	if bag_index < 0 or bag_index >= inventory.size():
		return -1
	var item_id: = int(inventory[bag_index].get("id", 0))
	if not _item_type_known(item_id) or not _is_valid_race_and_class(item_id):
		return -1

	var right_full: = _equipped_id(Op.SLOT_HAND_RIGHT) > 0
	var left_full: = _equipped_id(Op.SLOT_HAND_LEFT) > 0

	match int(GameData.item(item_id).get("attach", -1)):
		ATTACH_DUAL:
			if right_full and left_full:
				return Op.SLOT_HAND_RIGHT
			if not right_full:
				return Op.SLOT_HAND_RIGHT
			var right = GameData.item(_equipped_id(Op.SLOT_HAND_RIGHT))
			if right != null and int(right.get("attach", -1)) == ATTACH_TWOHAND_RIGHT:
				return Op.SLOT_HAND_RIGHT
			return Op.SLOT_HAND_LEFT
		ATTACH_TWOHAND_RIGHT:
			return -1 if right_full and left_full else Op.SLOT_HAND_RIGHT
		ATTACH_TWOHAND_LEFT:
			return -1 if right_full and left_full else Op.SLOT_HAND_LEFT
		ATTACH_EAR:
			if _equipped_id(Op.SLOT_EAR_RIGHT) <= 0:
				return Op.SLOT_EAR_RIGHT
			if _equipped_id(Op.SLOT_EAR_LEFT) <= 0:
				return Op.SLOT_EAR_LEFT
			return Op.SLOT_EAR_RIGHT
		ATTACH_FINGER:
			if _equipped_id(Op.SLOT_RING_RIGHT) <= 0:
				return Op.SLOT_RING_RIGHT
			if _equipped_id(Op.SLOT_RING_LEFT) <= 0:
				return Op.SLOT_RING_LEFT
			return Op.SLOT_RING_RIGHT
		var attach:
			return int(ATTACH_FIXED_SLOT.get(attach, -1))







func _on_inventory_right_clicked(area: String, index: int) -> void :

	if area == KoInventory.AREA_MBAG:
		_magic_bag_right_clicked(index)
		return
	if area == KoInventory.AREA_BAG:


		if index >= 0 and index < inventory.size()\
		and KoWithdrawnItemRules.is_withdrawn(int(inventory[index].get("id", 0))):
			_system_message(KoWithdrawnItemRules.NOTICE_HELD, ERROR_COLOR)
			return


		if index >= 0 and index < inventory.size()\
		and KoPusItemRules.is_retired(int(inventory[index].get("id", 0))):
			_system_message(KoPusItemRules.RETIRED_NOTICE, ERROR_COLOR)
			return

		if index >= 0 and index < inventory.size()\
		and KoMagicBagRules.is_active(int(inventory[index].get("id", 0))):
			_system_message(KoMagicBagRules.status_text(magic_bag_until, _magic_bag_now()), NOTICE_COLOR)
			return

		if index >= 0 and index < inventory.size()\
		and KoMagicBagRules.is_coupon(int(inventory[index].get("id", 0))):
			_magic_bag_ask(KoMagicBagRules.open_request())
			return

		if index >= 0 and index < inventory.size()\
		and KoPremiumCouponRules.is_coupon(int(inventory[index].get("id", 0))):
			_premium_coupon_ask(KoPremiumCouponRules.open_request(int(inventory[index].get("id", 0))))
			return

		if index >= 0 and index < inventory.size()\
		and KoGenderChangeRules.is_scroll(int(inventory[index].get("id", 0))):
			if not _gender_change_leaving:
				send_gender_change_open()
			return


		if index >= 0 and index < inventory.size()\
		and KoSelithItemRules.is_selith_item(int(inventory[index].get("id", 0))):
			_system_message(KoSelithItemRules.HINT, NOTICE_COLOR)
			return
		var effect: = _usable_item_skill(index)
		if effect > 0 and _hotkey_bar != null:
			var slot: = _hotkey_bar.first_free_slot()
			if slot >= 0:
				_hotkey_bar.set_skill(slot, effect)
				_on_hotkey_slots_changed()
				return

	var slots: = _inventory_slots(area)
	if index >= 0 and index < slots.size():
		SoundMgr.play_item_sound(int(slots[index].get("id", 0)))
	_inv_ops_something(area, index, "", -1)




func _usable_item_skill(bag_index: int) -> int:
	if bag_index < 0 or bag_index >= inventory.size():
		return 0
	var entry = GameData.item(int(inventory[bag_index].get("id", 0)))
	if entry == null:
		return 0
	var effect: = int(entry.get("effect1", 0))
	if effect < USABLE_SKILL_ID_MIN or GameData.skill(effect).is_empty():
		return 0
	return effect




func _on_hotkey_item_dropped(slot: int, bag_index: int) -> void :
	var effect: = _usable_item_skill(bag_index)
	if effect <= 0 or _hotkey_bar == null:
		return
	_hotkey_bar.set_skill(slot, effect)
	_on_hotkey_slots_changed()




var _pending_item_move: Dictionary = {}

var _pending_item_remove: Dictionary = {}

var _pending_repair: Dictionary = {}


func _inventory_slots(area: String) -> Array:
	if area == KoInventory.AREA_MBAG:
		return _magic_bag_slots()
	return equipped if area == KoInventory.AREA_EQUIP else inventory



func _first_empty_bag_slot() -> int:
	for index in inventory.size():
		if int(inventory[index].get("id", 0)) == 0:
			return index
	return -1



func _set_server_wait(value: bool) -> void :
	KoUiManager.wait_from_server = value








func _inv_ops_something(from_area: String, from_index: int, to_area: String, 
		to_index: int) -> bool:

	if from_area == KoInventory.AREA_MBAG or to_area == KoInventory.AREA_MBAG:
		return _magic_bag_move(from_area, from_index, to_area, to_index)
	var source_slots: = _inventory_slots(from_area)
	if from_index < 0 or from_index >= source_slots.size():
		return false
	var item_id: = int(source_slots[from_index].get("id", 0))
	if item_id <= 0:
		return false

	var from_bag: = from_area == KoInventory.AREA_BAG
	var to_arm: = to_area == KoInventory.AREA_EQUIP
	var dest: = to_index
	if to_area == KoInventory.AREA_USER or to_area == "":
		if from_bag:
			dest = _arm_destination(from_index)
			to_arm = true
		elif to_area == "":
			dest = _first_empty_bag_slot()
		else:
			return false
		if dest < 0:
			return false
	elif not to_arm and to_area != KoInventory.AREA_BAG:
		return false

	var target: = {}
	var direction: = 0
	if not from_bag and to_arm:


		if not _valid_arm_to_arm(item_id, dest):
			return false
		var occupant: = _equipped_id(dest)
		if occupant > 0:
			if not _valid_arm_to_arm(occupant, from_index):
				return false
			target = {"start": [KoInventory.AREA_EQUIP, dest], 
				"end": [KoInventory.AREA_EQUIP, from_index]}
		direction = Op.ITEM_MOVE_SLOT_SLOT
	elif not from_bag:


		if int(inventory[dest].get("id", 0)) > 0:
			dest = _first_empty_bag_slot()
			if dest < 0:
				return false
		direction = Op.ITEM_MOVE_SLOT_INVEN
	elif to_arm:


		var displaced: = _valid_inv_to_arm(item_id, dest)
		if displaced == INV_TO_ARM_INVALID:
			return false
		if _equipped_id(dest) > 0 and dest != Op.SLOT_HAND_RIGHT\
		and dest != Op.SLOT_HAND_LEFT:
			displaced = dest
		if displaced >= 0:
			target = {"start": [KoInventory.AREA_EQUIP, displaced], 
				"end": [KoInventory.AREA_BAG, from_index]}
		direction = Op.ITEM_MOVE_INVEN_SLOT
	else:

		if int(inventory[dest].get("id", 0)) > 0:
			target = {"start": [KoInventory.AREA_BAG, dest], 
				"end": [KoInventory.AREA_BAG, from_index]}
		direction = Op.ITEM_MOVE_INVEN_INVEN

	var move: = {"source": {"item": source_slots[from_index], 
		"start": [from_area, from_index], 
		"end": [KoInventory.AREA_EQUIP if to_arm else KoInventory.AREA_BAG, dest]}}
	if not target.is_empty():
		target["item"] = _inventory_slots(target["start"][0])[target["start"][1]]
		move["target"] = target
	_pending_item_move = move
	_set_server_wait(true)


	var writer: = PacketWriter.new(Op.WIZ_ITEM_MOVE)
	writer.u8(direction)
	writer.u32(item_id)
	writer.u8(from_index)
	writer.u8(dest)
	Net.send(writer)



	for part in move.values():
		_inventory_slots(part["start"][0])[part["start"][1]] = _empty_item_slot()
	for part in move.values():
		_inventory_slots(part["end"][0])[part["end"][1]] = part["item"]
	_update_inventory_window()
	return true







func _on_item_upgrade_open() -> void :
	_open_upgrade_window(_item_upgrade_window, _pending_anvil, "Ors")


func _on_ring_upgrade_open() -> void :
	_open_upgrade_window(_ring_upgrade_window, _pending_ring, "Taki")

func _open_upgrade_window(window: KoItemUpgradeWindow, pending: Array[int], label: String) -> void :
	if window == null or _upgrade_select_window == null:
		return

	window.open(_upgrade_select_window.npc_id, inventory, gold)



	if pending.size() >= 1:
		var slots: = pending.duplicate()
		pending.clear()

		for bag_slot in slots:
			window.right_click_slot(bag_slot)

		_write("%s: esya %d, %d malzeme" % [label, 
			int(inventory[slots[0]].get("id", 0)), slots.size() - 1])
		window.confirm_upgrade()


func _recv_item_upgrade(reader: PacketReader) -> void :
	match reader.u8():
		Op.ITEM_UPGRADE_REQ:

			if _upgrade_select_window != null:
				_upgrade_select_window.open(reader.i16())

			if not _pending_anvil.is_empty():
				_on_item_upgrade_open()
			elif not _pending_ring.is_empty():
				_on_ring_upgrade_open()
		Op.ITEM_UPGRADE_PROCESS:
			_recv_item_upgrade_result(reader, _item_upgrade_window)
		Op.ITEM_UPGRADE_ACCESSORIES:

			_recv_item_upgrade_result(reader, _ring_upgrade_window)






func _recv_item_upgrade_result(reader: PacketReader, window: KoItemUpgradeWindow) -> void :
	var result: = reader.i8()
	var item_id: = reader.i32()
	var item_pos: = reader.i8()
	var required: Array = []
	for _index in KoItemUpgradeWindow.REQUIRED_SLOTS:
		required.append([reader.i32(), reader.i8()])


	if window != null:
		window.cancel_icon_drop()

	if result == Op.ITEM_UPGRADE_RESULT_FAILED or result == Op.ITEM_UPGRADE_RESULT_SUCCEEDED:

		_fx.own_anvil_result()


		if window != null:
			window.note_carried_out()
			window.clear_requirements()
		for entry in required:
			var used: int = entry[1]
			if used < 0 or used >= INVENTORY_SLOT_COUNT:
				continue
			var slot: Dictionary = inventory[used]
			if int(slot.get("id", 0)) <= 0 or int(slot["id"]) != int(entry[0]):
				continue
			slot["count"] = int(slot.get("count", 0)) - 1
			if int(slot["count"]) <= 0:
				inventory[used] = _empty_item_slot()


	if _debug_skill:
		_write("ORS sonuc=%d esya=%d yuva=%d pencere=%s" % [result, item_id, item_pos, 
			"yok" if window == null else String(window.name)])
	if _apply_item_upgrade_result(result, item_id, item_pos, window) and window != null:
		window.update_gold(gold)
	_update_inventory()





func _apply_item_upgrade_result(result: int, item_id: int, item_pos: int, 
		window: KoItemUpgradeWindow) -> bool:
	var window_open: = window != null and window.visible
	match result:
		Op.ITEM_UPGRADE_RESULT_FAILED:
			if item_pos < 0 or item_pos >= INVENTORY_SLOT_COUNT:
				return false
			inventory[item_pos] = _empty_item_slot()
			if window_open:
				window.copy_inventory(inventory)
				window.play_result(false)
			_system_message(GameData.text(IDS_UPGRADE_FAILED), UPGRADE_FAIL_COLOR)
		Op.ITEM_UPGRADE_RESULT_SUCCEEDED:
			if item_pos < 0 or item_pos >= INVENTORY_SLOT_COUNT:
				return false
			if window_open:
				window.play_result(true)
			_system_message(GameData.text(IDS_UPGRADE_SUCCEEDED), UPGRADE_SUCCESS_COLOR)
			if not GameData.item_shown(item_id):
				return false
			var upgraded: Dictionary = inventory[item_pos]
			if int(upgraded.get("id", 0)) > 0:
				upgraded["id"] = item_id
				upgraded["durability"] = GameData.item_max_durability(item_id)
			if window_open:
				window.copy_inventory(inventory)
				window.show_upgraded(item_pos)
		Op.ITEM_UPGRADE_RESULT_TRADING, Op.ITEM_UPGRADE_RESULT_NEED_COINS, \
		Op.ITEM_UPGRADE_RESULT_NO_MATCH, Op.ITEM_UPGRADE_RESULT_SCROLL_CLASS:
			if window_open:
				window.reset_upgrade_inventory()
			_system_message(GameData.text(UPGRADE_RESULT_TEXTS[result]), UPGRADE_FAIL_COLOR)
		_:


			if window_open:
				window.reset_upgrade_inventory()
			_system_message(GameData.text(IDS_UPGRADE_CANNOT_PERFORM), UPGRADE_FAIL_COLOR)
	return true


const UPGRADE_FAIL_COLOR: = Color(1.0, 0.0, 1.0)
const UPGRADE_SUCCESS_COLOR: = Color(128.0 / 255.0, 128.0 / 255.0, 1.0)





func _send_item_upgrade(npc_id: int, item_id: int, item_pos: int, materials: Array, 
		sub_opcode: int) -> void :
	if _debug_skill:
		_write("ORS gonder alt=%d esya=%d yuva=%d malzeme=%s" % [sub_opcode, item_id, item_pos, 
			str(materials.filter( func(entry: Array) -> bool: return int(entry[1]) >= 0))])
	var writer: = PacketWriter.new(Op.WIZ_ITEM_UPGRADE)
	writer.u8(sub_opcode)
	writer.u16(npc_id)
	writer.u32(item_id)
	writer.u8(item_pos)

	for entry in materials:
		writer.u32(int(entry[0]))
		writer.u8(int(entry[1]) & 255)

	Net.send(writer)







func _on_repair_open() -> void :

	if _per_trading() or _merchant_locked():
		return
	if _npc_event_window != null:
		_npc_event_window.close()
	if (_shop_window != null and _shop_window.visible)\
	or (_inventory_window != null and _inventory_window.visible):
		return
	if _skill_tree_window != null and _skill_tree_window.visible:
		_skill_tree_window.close()
	if _inventory_window != null:
		_inventory_window.open_repair()


	if _pending_repair_slot >= 0:
		var slot_index: = _pending_repair_slot
		_pending_repair_slot = -1
		var slots: Array = inventory if _pending_repair_in_bag else equipped
		var area: = KoInventory.AREA_BAG if _pending_repair_in_bag else KoInventory.AREA_EQUIP
		var cost: = 0
		var durability: = 0
		if slot_index < slots.size():
			durability = int(slots[slot_index].get("durability", 0))
			cost = GameData.repair_cost(int(slots[slot_index].get("id", 0)), durability, premium_effective_type())
		_write("Tamir: %s yuva %d, ucret %d, dayaniklilik %d" % ["canta" if _pending_repair_in_bag else "kusanma", 
			slot_index, cost, durability])
		_on_repair_requested(area, slot_index)



func _on_repair_requested(area: String, index: int) -> void :
	var slots: Array = inventory if area == KoInventory.AREA_BAG else equipped
	if index < 0 or index >= slots.size():
		return

	var slot: Dictionary = slots[index]
	var item_id: int = slot.get("id", 0)
	var durability: = int(slot.get("durability", 0))


	if item_id <= 0 or not GameData.needs_repair(item_id, durability):
		return

	var cost: = GameData.repair_cost(item_id, durability, premium_effective_type())
	if cost > gold:
		_system_message(GameData.text(IDS_REPAIR_LACK_GOLD), 
			Color(1.0, 0.0, 1.0))
		return

	_send_item_repair(area, index, item_id)


func _send_item_repair(area: String, index: int, item_id: int) -> void :
	_pending_repair = {"area": area, "index": index}


	var writer: = PacketWriter.new(Op.WIZ_ITEM_REPAIR)
	writer.u8(1 if area == KoInventory.AREA_EQUIP else 2)
	writer.u8(index)
	writer.u32(item_id)
	Net.send(writer)



	_set_server_wait(true)
	Cursor.set_cursor(Cursor.Id.NOW_REPAIR, true)






func _recv_item_repair(reader: PacketReader) -> void :
	var success: = reader.u8() == 1
	var total_gold: = reader.u32()

	if _pending_repair.is_empty():
		return

	if success:
		var slots: = _inventory_slots(_pending_repair["area"])
		var index: int = _pending_repair["index"]

		slots[index]["durability"] = GameData.item_max_durability(
			int(slots[index].get("id", 0)))

		if _pending_repair["area"] == KoInventory.AREA_EQUIP and _player is KoCharacter:
			(_player as KoCharacter).set_durability(index, 
				int(slots[index]["durability"]))

		SoundMgr.play_repair_sound()



	gold = total_gold
	_update_inventory()
	_set_server_wait(false)
	Cursor.set_cursor(Cursor.Id.PRE_REPAIR, true)



func send_item_remove(area: String, index: int) -> void :
	var equip: = area == KoInventory.AREA_EQUIP
	var slots: Array = equipped if equip else inventory
	if index < 0 or index >= slots.size():
		return

	var item_id: int = slots[index].get("id", 0)
	if item_id <= 0:
		return

	_pending_item_remove = {"area": area, "index": index}
	_set_server_wait(true)

	var writer: = PacketWriter.new(Op.WIZ_ITEM_REMOVE)
	writer.u8(1 if equip else 2)
	writer.u8(index)
	writer.u32(item_id)
	Net.send(writer)




func _recv_item_remove(reader: PacketReader) -> void :
	var removal: = _pending_item_remove
	_pending_item_remove = {}
	_set_server_wait(false)

	if reader.u8() == 1 and not removal.is_empty():
		var equip: bool = removal["area"] == KoInventory.AREA_EQUIP
		var slots: Array = equipped if equip else inventory
		var index: = int(removal["index"])
		if index >= 0 and index < slots.size():
			slots[index] = {"id": 0, "count": 0, "durability": 0}
			if equip:
				_refresh_player_equipment()
	_update_inventory()







func _recv_item_move(reader: PacketReader) -> void :


	var result: = reader.u8()

	var move: = _pending_item_move
	_pending_item_move = {}
	_set_server_wait(false)

	if not move.is_empty():
		if result == 1:
			_my_plug_move_sounds(move)
			_refresh_player_equipment()
		else:


			for part in move.values():
				_inventory_slots(part["end"][0])[part["end"][1]] = _empty_item_slot()
			for part in move.values():
				_inventory_slots(part["start"][0])[part["start"][1]] = part["item"]
			_update_inventory_window()

	_refresh_skill_usability()
func _recv_ability_totals(reader: PacketReader) -> void :
	attack = reader.i16()
	defense = reader.i16()
	max_hp = reader.i16()
	max_mp = reader.i16()
	for stat_name in STAT_ORDER:
		stat_bonuses[stat_name] = reader.i16()
	for resist_name in RESIST_ORDER:
		resists[resist_name] = reader.i16()
	_buff_attack = reader.i16()
	_buff_ac = reader.i16()
	for resist_name in RESIST_ORDER:
		_buff_resists[resist_name] = reader.i16()
	hp = mini(hp, max_hp)
	mp = mini(mp, max_mp)
	_update_state_bar()
	if _debug_skill:
		_write("TOPLAMLAR saldiri=%d(%+d) savunma=%d(%+d) stat=%s direnc=%s" % [attack, _buff_attack, 
			defense, _buff_ac, str(stat_bonuses), str(resists)])





func _my_plug_move_sounds(move: Dictionary) -> void :
	for part in move.values():
		if part["start"][0] == KoInventory.AREA_EQUIP\
		and _item_is_plug(int(part["item"].get("id", 0))):
			_my_plug_set(0)
	for part in move.values():
		var item_id: = int(part["item"].get("id", 0))
		if part["end"][0] == KoInventory.AREA_EQUIP and _item_is_plug(item_id):
			_my_plug_set(item_id)





func _recv_item_count_change(reader: PacketReader) -> void :
	var count: = reader.i16()

	for _index in count:
		var district: = reader.u8()
		var slot_index: = reader.u8()
		var item_id: = reader.u32()
		var amount: = reader.u32()
		var change_type: = reader.u8()
		var durability: = reader.u16()

		_apply_item_count_change(district, slot_index, item_id, amount, 
			durability)


		if change_type == ITEM_COUNT_CHANGE_NEW:
			var entry = GameData.item(item_id)
			if entry != null:
				var received: = _system_message.bind(GameData.text(IDS_ITEM_RECEIVED)
					%GameData.item_trade_name(item_id), Color(1.0, 1.0, 0.0))

				if not _event_modules.defers(-1, received):
					received.call()

	_update_inventory()
	_update_shop()









static func item_slot_after_count_change(current: Dictionary, amount: int, durability: int, 
		empty: Dictionary) -> Dictionary:
	if amount == 0:
		return empty
	current["count"] = amount
	current["durability"] = durability
	return current

func _apply_item_count_change(district: int, slot_index: int, item_id: int, 
		amount: int, durability: int) -> void :
	var slots: Array
	match district:
		0:
			slots = equipped
		1:
			slots = inventory
		_:
			return
	if slot_index < 0 or slot_index >= slots.size():
		return

	var current: Dictionary = slots[slot_index]

	var known: = GameData.item_shown(item_id)
	var occupied: = int(current.get("id", 0)) > 0
	if occupied and int(current["id"]) == item_id:
		slots[slot_index] = item_slot_after_count_change(current, amount, durability, _empty_item_slot())
		return

	if occupied:
		slots[slot_index] = _empty_item_slot()
	if not known:
		return
	var created: = _empty_item_slot()
	created.merge({"id": item_id, "count": amount, "durability": durability}, true)
	slots[slot_index] = created









func _recv_server_change(reader: PacketReader) -> void :
	var host: = reader.text2()
	var port: = reader.i16()
	Session.zone_init = reader.u8()
	Session.zone_cur = reader.u8()
	Session.victory_nation = reader.u8()
	_write("Sunucu degisimi: %s:%d" % [host, port])



	_open_bundle_id = 0
	if _dropped_item_window != null:
		_dropped_item_window.close()

	_changing_server = true
	Net.disconnect_now()
	OS.delay_msec(SERVER_CHANGE_DELAY_MS)
	Net.connect_to_game(host, port)


const IDS_FMT_CONNECT_ERROR: = 2905

const SERVER_CHANGE_DELAY_MS: = 2000

var _changing_server: = false



func _on_game_connected(server_version: int) -> void :
	if not _changing_server:
		return
	_changing_server = false


	if server_version != Settings.CLIENT_VERSION:
		_ask("exit", Settings.version_message(server_version), KoMessageBox.MB_OK)


	var writer: = PacketWriter.new(Op.WIZ_SEL_CHAR)
	writer.text2(Session.account)
	writer.text2(my_name)
	writer.u8(Session.zone_init)
	writer.u8(Session.zone_cur)
	Net.send(writer)
	_clear_type4()
	if _fx != null:
		_fx.clear_all()



func _on_connection_failed(_failed_target: Net.Target, code: int) -> void :
	if not _changing_server:
		return
	_changing_server = false
	_ask("exit", GameData.text(IDS_FMT_CONNECT_ERROR) % ["Current Zone", code], 
		KoMessageBox.MB_OK)




func _recv_character_select(reader: PacketReader) -> void :
	var position: = _position
	var zone: = Session.zone_id
	if reader.u8() == 1:
		zone = reader.u8()
		var x: = float(reader.u16()) / 10.0
		var z: = float(reader.u16()) / 10.0
		var y: = float(reader.i16()) / 10.0
		Session.victory_nation = reader.u8()
		Session.zone_cur = zone
		position = Vector3(x, y, z)
		_position = position



	if dead:
		dead = false
		if _player is KoCharacter:
			(_player as KoCharacter).revive()
		_init_player_position(position)
		_regenerate_player_collision()
		_regene_sent = false
		if _player is KoCharacter:
			(_player as KoCharacter).time_after_death = 0.0
		_clear_type4(true)
		_play_regen_fx()

	if not await _init_zone(zone, position):
		return

	var writer: = PacketWriter.new(Op.WIZ_GAMESTART)
	writer.u8(Op.GAMESTART_LOADING)
	Net.send(writer)


func _recv_zone_change(reader: PacketReader) -> void :
	match reader.u8():
		Op.ZONE_CHANGE_TELEPORT:
			_zone_teleport(reader)
		Op.ZONE_CHANGE_LOADED:


			_send_zone_change(Op.ZONE_CHANGE_LOADED)




func _zone_teleport(reader: PacketReader) -> void :
	var zone: = reader.u8()
	reader.u8()
	var x: = float(reader.u16()) / 10.0
	var z: = float(reader.u16()) / 10.0
	var y: = float(reader.i16()) / 10.0
	var victory: = reader.u8()


	_sent_casts.forget_mana()



	_merchant_finalize()
	_siege_finalize()


	Session.victory_nation = victory


	var party_before: = party_members.size()
	_regene_sent = false
	if _player is KoCharacter:
		(_player as KoCharacter).time_after_death = 0.0



	if dead:
		_clear_type4(true)
		dead = false
		if _player is KoCharacter:
			(_player as KoCharacter).revive()
		_play_regen_fx()

	var reloaded: = Session.zone_id != zone

	if not await _init_zone(zone, Vector3(x, y, z)):
		return

	_write("Bolge %d: (%.1f, %.1f)" % [zone, x, z])
	if _debug_skill:
		_write(("BOLGE yeni=%d yukleme=%s muzik=durdu hiz=taban kanal=%d "
			+ "parti=%d->%d surekli=%s yakinlastirma=%.1f y=%.1f (gelen %.1f)")
			%[zone, str(reloaded), Op.CHAT_NORMAL, party_before, party_members.size(), 
				str(_move_continuous), 0.0 if _state_bar == null
				else _state_bar.minimap_zoom(), _position.y, y])
	_send_zone_change(Op.ZONE_CHANGE_LOADING)






const IDS_STORE_NO_RUNTIME: = 13400
const IDS_STORE_UNAVAILABLE: = 13401
const IDS_STORE_INVENTORY_FULL: = 13402
const IDS_STORE_ITEMS_WAITING: = 13403
const IDS_STORE_NO_BALANCE: = 13404





func _web_window_may_open(window: KoWebPageWindow, unavailable_text: int, available: bool) -> bool:
	if window == null:
		return false
	if window.visible:
		window.close()
		return false
	if _per_trading() or _merchant_locked():
		return false
	if not available or not Platform.web_available():
		_ask("", GameData.text(unavailable_text), KoMessageBox.MB_OK)
		return false
	return true


func _command_toggle_shopping_mall() -> void :
	if not _web_window_may_open(_shopping_mall_window, IDS_STORE_NO_RUNTIME, true):
		return

	if _shopping_mall_window.can_reuse_page():
		_shopping_mall_window.reopen()
		return
	_send_shopping_mall(Op.SHOPPING_MALL_OPEN)


const IDS_GUIDE_UNAVAILABLE: = 13758


func _command_toggle_guide() -> void :
	if _web_window_may_open(_guide_window, IDS_GUIDE_UNAVAILABLE, not KoGuideWindow.base_url().is_empty()):
		_guide_window.open_guide()





func _recv_guide(reader: PacketReader) -> void :
	if reader.u8() != Op.GUIDE_OPEN_FIRST or _guide_window == null:
		return
	if not _guide_window.open_first():
		_write("Rehber: ilk giris teklifi geldi, sayfa gosterilemiyor; acilmadi.")
		return
	var writer: = PacketWriter.new(Op.WIZ_GUIDE)
	writer.u8(Op.GUIDE_SHOWN)
	Net.send(writer)
	_write("Rehber: ilk giris, Rehber sekmesinde acildi.")


func _send_shopping_mall(sub: int) -> void :
	var writer: = PacketWriter.new(Op.WIZ_SHOPPING_MALL)
	writer.u8(sub)
	Net.send(writer)


func send_shopping_mall_buy(item_num: int) -> void :
	var writer: = PacketWriter.new(Op.WIZ_SHOPPING_MALL)
	writer.u8(Op.SHOPPING_MALL_BUY)
	writer.u32(item_num)
	Net.send(writer)



func _recv_shopping_mall(reader: PacketReader) -> void :
	var sub: = reader.u8()
	var result: = reader.u8()
	match sub:
		Op.SHOPPING_MALL_OPEN:
			var length: = reader.i16()
			var url: = KoText.decode(reader.bytes(length)) if length > 0 else ""
			if result != Op.SHOPPING_MALL_OK or url.is_empty():
				_system_message(GameData.text(IDS_STORE_UNAVAILABLE), ERROR_COLOR)
				return



			if _per_trading() or _merchant_locked():
				return
			if _shopping_mall_window != null:
				_shopping_mall_window.open_store(url)
		Op.SHOPPING_MALL_DELIVER:
			reader.i16()
			var remaining: = reader.i16()
			if result == Op.SHOPPING_MALL_INVENTORY_FULL:
				_system_message(GameData.text(IDS_STORE_INVENTORY_FULL), ERROR_COLOR)
			elif result != Op.SHOPPING_MALL_OK and result != Op.SHOPPING_MALL_BUSY:
				_system_message(GameData.text(IDS_STORE_UNAVAILABLE), ERROR_COLOR)
			if remaining > 0:
				_system_message(GameData.text(IDS_STORE_ITEMS_WAITING) % remaining, NOTICE_COLOR)
		Op.SHOPPING_MALL_BUY:
			var bought: = reader.i32()
			var balance: = reader.i32()
			if not _mall_buy_test_done:
				_write("Magaza alimi: sonuc=%d urun=%d bakiye=%d" % [result, bought, balance])
				_mall_buy_next()
			if result == Op.SHOPPING_MALL_INVENTORY_FULL:
				_system_message(GameData.text(IDS_STORE_INVENTORY_FULL), ERROR_COLOR)
			elif result == Op.SHOPPING_MALL_NO_BALANCE:
				_system_message(GameData.text(IDS_STORE_NO_BALANCE), ERROR_COLOR)
			elif result != Op.SHOPPING_MALL_OK and result != Op.SHOPPING_MALL_BUSY:
				_system_message(GameData.text(IDS_STORE_UNAVAILABLE), ERROR_COLOR)
			if _shopping_mall_window != null:
				_shopping_mall_window.on_buy_result(result)


var _mall_buy_test_done: = true

func _mall_buy_next() -> void :
	if _pending_mall_buys.is_empty():
		_mall_buy_test_done = true
		return
	_mall_buy_test_done = false
	send_shopping_mall_buy(_pending_mall_buys.pop_front())



func _notification(what: int) -> void :
	if what == NOTIFICATION_APPLICATION_FOCUS_IN:
		_window_focused = true
		for page_window: KoWebPageWindow in [_shopping_mall_window, _guide_window]:
			if page_window != null:
				page_window.restore_web_focus()
	elif what == NOTIFICATION_APPLICATION_FOCUS_OUT:
		_window_focused = false
	elif what == NOTIFICATION_WM_MOUSE_ENTER:
		_mouse_in_window = true
	elif what == NOTIFICATION_WM_MOUSE_EXIT:
		_mouse_in_window = false

		_edge_exit_hold = Platform.is_web() and not Cursor.looking()
	elif what == NOTIFICATION_WM_CLOSE_REQUEST:
		_on_window_close_request()





func _on_window_close_request() -> void :
	if not Input.is_key_pressed(KEY_ALT):
		_request_exit()
		return
	if _exit_timer != -1.0:
		_chat_message(GameData.text(IDS_CANNOT_EXIT_DURING_A_BATTLE), EXIT_MESSAGE_COLOR)
		_exit_type = ExitType.QUIT
		return
	Net.disconnect_now()
	_quit_game()


func _request_exit() -> void :
	if _exit_menu != null:
		_exit_menu.set_ui_visible(true)


func _open_cmd_edit(command_name: String) -> void :
	if _cmd_edit_window == null or _cmd_edit_window.visible:
		return
	_ui.set_focused(_cmd_edit_window)
	_cmd_edit_window.open(command_name)


const ROGUE_MINIMAP_ZOOM: = 3.0








func _init_zone(zone: int, position: Vector3) -> bool:


	_event_modules.on_zone_changed(zone)
	SoundMgr.stop_music()
	_send_speed_check(true)

	if Session.zone_id != zone:
		if _chat_window != null:
			_chat_window.set_channel(Op.CHAT_NORMAL)
		_clear_party_members()
		_move_continuous = true
		_toggle_move_continuous()
		_clear_type4(true)
		if _fx != null:
			_fx.clear_all()
		_clear_world()
		Session.zone_id = zone
		if not await _load_zone():
			return false
		if _state_bar != null:
			_state_bar.set_zoom(ROGUE_MINIMAP_ZOOM
				if GameData.represent_class(my_class) == GameData.REPRESENT_ROGUE
				else KoStateBar.ZOOM_DEFAULT)

	_init_player_position(position)
	_regenerate_player_collision()
	_clear_world()
	return true



func _clear_world() -> void :
	users.clear()
	npcs.clear()
	_pending_bodies.clear()
	_drop_orphan_avatars()
	_clear_target()

	for id in _corpses.keys():
		_free_corpse(id)
	for id in _harpy_bans.keys():
		_end_harpy_ban(id)
	for id in _item_boxes.keys():
		_remove_item_box(id)
	for id in merchants.keys():
		_remove_merchant(id)

func _send_zone_change(sub: int) -> void :
	var writer: = PacketWriter.new(Op.WIZ_ZONE_CHANGE)
	writer.u8(sub)
	Net.send(writer)



func send_object_event(event_id: int, npc_id: int = 0) -> void :
	var writer: = PacketWriter.new(Op.WIZ_OBJECT_EVENT)
	writer.i16(event_id)
	writer.i16(npc_id)
	Net.send(writer)


func _recv_warp_list(reader: PacketReader) -> void :
	var kind: = reader.u8()
	if kind == 2:
		_warp_message(reader)
		return

	if kind != 1 or _warp_window == null:
		return

	var count: = reader.i16()
	if count == 0:

		return

	var list: Array = []
	for _index in count:
		var info: = {
			"id": reader.i16(), 
			"name": reader.text2(), 
			"announce": reader.text2(), 
			"zone": reader.i16(), 
			"max_user": reader.i16(), 
			"gold": reader.u32(), 
		}
		var x: = float(reader.i16()) / 10.0
		var z: = float(reader.i16()) / 10.0
		var y: = float(reader.i16()) / 10.0
		info["position"] = Vector3(x, y, z)
		list.append(info)

	_warp_window.open(list)


	if _pending_warp >= 0:
		var choice: = _pending_warp
		_pending_warp = -1
		if choice < list.size():
			_warp_window.close()
			_write("Isinlaniyor: %s (bolge %d)" % [list[choice]["name"], 
				list[choice]["zone"]])
			send_warp_select(list[choice])



func send_warp_select(info: Dictionary) -> void :


	if str(info.get("name", "")) == "":
		return
	_warp_destination = str(info.get("name", ""))

	var cost: int = info.get("gold", 0)
	if gold < cost:
		_system_message(GameData.text(IDS_TELEPORT_TO_X_NEED_Y_COINS)
			%[info.get("name", ""), cost], ERROR_COLOR)
		return

	var writer: = PacketWriter.new(Op.WIZ_WARP_LIST)
	writer.i16(int(info.get("id", 0)))
	Net.send(writer)


func _warp_message(reader: PacketReader) -> void :
	var code: = reader.u8()
	var message: = ""

	match code:
		Op.WARP_ERROR_SUCCESS:
			message = GameData.text(IDS_WARP_ARRIVED_AT) % _warp_destination
		Op.WARP_ERROR_MIN_LEVEL:
			message = GameData.text(IDS_WARP_MIN_LEVEL) % reader.u8()
		Op.WARP_ERROR_NOT_DURING_CSW:
			message = GameData.text(IDS_WARP_NOT_DURING_CSW)
		Op.WARP_ERROR_NOT_DURING_WAR:
			message = GameData.text(IDS_WARP_NOT_DURING_WAR)
		Op.WARP_ERROR_NEED_LOYALTY:
			message = GameData.text(IDS_WARP_NEED_LOYALTY)
		Op.WARP_ERROR_WRONG_LEVEL_DLW:
			_ask("", GameData.text(IDS_WARP_LEVEL_30_TO_50), KoMessageBox.MB_OK)
			return
		Op.WARP_ERROR_DO_NOT_QUALIFY:
			_ask("", GameData.text(IDS_WARP_DO_NOT_QUALIFY), KoMessageBox.MB_OK)
			return

	if message != "":
		_system_message(message, NOTICE_COLOR)









func _recv_item_bundle_drop(reader: PacketReader) -> void :
	var id: = reader.i16()
	var bundle: = reader.u32()

	# Ayni entity ID'si NPC ve corpse tablolarinda birlikte bulunabilir.
	# Bundle bilgisini her iki kayda da yaz ki _record_of() eski kaydi secmesin.
	var found_record := false
	if npcs.has(id):
		var npc_entry: Dictionary = npcs[id]
		npc_entry["bundle"] = bundle
		found_record = true
	if _corpses.has(id):
		var corpse_entry: Dictionary = _corpses[id]["record"]
		corpse_entry["bundle"] = bundle
		found_record = true
	var entry: Dictionary = _record_of(id) if found_record else {}
	if _tracker_loot_move_mode == "return":
		_command_move_stop()
		_tracker_loot_move_mode = ""
		_tracker_loot_returning = false
	_write("Ganimet dustu: %s (yigin %d)" % [entry.get("name", "kayit bekleniyor"), bundle])
	_tracker_loot_register_drop(bundle, id)







func _add_item_box(id: int) -> void :
	_remove_item_box(id)

	var box: = KoStaticObjects.build_shape(ITEM_BOX_SHAPE)
	if box == null:
		return

	var entry: = _record_of(id)
	var origin: Vector3 = entry.get("position", _position)
	var angle: = float(id % 628) * 0.01

	var radius: = _avatar_radius(_avatar_of(id))

	var world: = origin
	world.x += sin(angle) * (radius + ITEM_BOX_MARGIN)
	world.z += cos(angle) * (radius + ITEM_BOX_MARGIN)
	world.y = _terrain.height_at(world.x, world.z)

	box.position = KoWorld.to_scene(world)
	box.rotation.y = KoWorld.yaw_to_scene(angle)
	add_child(box)
	_item_boxes[id] = box

func _remove_item_box(id: int) -> void :
	if _item_boxes.has(id):
		(_item_boxes[id] as Node).queue_free()
		_item_boxes.erase(id)



func _tracker_loot_find_bundle(bundle_id: int, preferred_mob_id: int = -1) -> Dictionary:
	if bundle_id <= 0:
		return {}

	# Once komutta gelen ID'yi dene; NPC/corpse kayitlarinin ikisini de kontrol et.
	if preferred_mob_id > 0:
		if _corpses.has(preferred_mob_id):
			var preferred_corpse: Dictionary = _corpses[preferred_mob_id]["record"]
			if int(preferred_corpse.get("bundle", 0)) == bundle_id:
				return {"mob_id": preferred_mob_id, "record": preferred_corpse}
		if npcs.has(preferred_mob_id):
			var preferred_npc: Dictionary = npcs[preferred_mob_id]
			if int(preferred_npc.get("bundle", 0)) == bundle_id:
				return {"mob_id": preferred_mob_id, "record": preferred_npc}

	# Mob kaydi yenilenmis veya NPC/ceset tablolari arasinda tasinmis olabilir.
	# Bundle ID eslesmesi, artik gecerli olmayan mob ID'sinden daha guvenilirdir.
	for raw_id in _corpses:
		var corpse_id: int = int(raw_id)
		var corpse_record: Dictionary = _corpses[raw_id]["record"]
		if int(corpse_record.get("bundle", 0)) == bundle_id:
			return {"mob_id": corpse_id, "record": corpse_record}
	for raw_id in npcs:
		var npc_id: int = int(raw_id)
		var npc_record: Dictionary = npcs[raw_id]
		if int(npc_record.get("bundle", 0)) == bundle_id:
			return {"mob_id": npc_id, "record": npc_record}
	return {}


func _loot_is_within_pickup_range(dx: float, dz: float) -> bool:
	return dx * dx + dz * dz <= LOOT_PICKUP_RANGE * LOOT_PICKUP_RANGE


func _loot_is_within_approach_range(dx: float, dz: float) -> bool:
	return dx * dx + dz * dz <= LOOT_APPROACH_STOP_RANGE * LOOT_APPROACH_STOP_RANGE


func send_bundle_open(id: int, tracker_ignore_client_range: bool = false, tracker_bundle_id: int = 0) -> void :
	var entry: Dictionary = _record_of(id)
	if tracker_bundle_id > 0:
		var loot_match: Dictionary = _tracker_loot_find_bundle(tracker_bundle_id, id)
		if loot_match.is_empty():
			return
		id = int(loot_match.get("mob_id", id))
		entry = loot_match.get("record", {})
	var bundle: int = int(entry.get("bundle", 0))
	if bundle <= 0:
		return




	var loot_position: Vector3 = _ground_position(entry.get("position", _chr_position(id))) if tracker_bundle_id > 0 else _chr_position(id)
	var offset: = loot_position - _position
	if not tracker_ignore_client_range and not _loot_is_within_pickup_range(offset.x, offset.z):
		_system_message(GameData.text(IDS_TOO_FAR_FROM_OBJECT), ERROR_COLOR)
		return

	var writer: = PacketWriter.new(Op.WIZ_BUNDLE_OPEN_REQ)
	writer.u32(bundle)
	Net.send(writer)



	_open_bundle_id = bundle
	if _dropped_item_window != null:
		_dropped_item_window.await_answer()









func _recv_bundle_open(reader: PacketReader) -> void :
	if _dropped_item_window == null:
		return

	var contents: Array = []
	for _index in KoDroppedItemWindow.SLOT_COUNT:
		var item_id: = reader.u32()
		var amount: = reader.i16()

		var known: = item_id != 0 and _item_type_known(item_id)
		contents.append({"id": item_id, "count": amount, 
			"durability": GameData.item_max_durability(item_id)} if known else {})
	var box: = reader.u32()
	var result: = reader.u8()
	if not KoLootBoxRules.is_answer_for_latest(box, _open_bundle_id):
		return

	if result != KoLootBoxRules.OPEN_OPENED:
		_tracker_loot_on_open_result(box, false)
		_open_bundle_id = 0
		_dropped_item_window.close()
		var text_id: = KoLootBoxRules.open_result_text(result)
		if text_id != 0:
			_system_message(GameData.text(text_id), ERROR_COLOR)
		return

	_dropped_item_window.open(_open_bundle_id, contents)
	_tracker_loot_on_open_result(box, true)


	if _loot_test:
		get_tree().create_timer(KoLootBoxRules.CLIENT_TAKE_WAIT_SECONDS).timeout.connect(_loot_test_take)




func _tick_loot_test() -> void:
	# --loot, Tracker'in yaklastirma kuyrugundaki hazir kutuyu oyun istemcisinin
	# normal acma/toplama akisina verir. Tracker burada paket gondermez.
	if not _loot_test or not _tracker_loot_enabled or _tracker_loot_queue.is_empty():
		return
	if _tracker_loot_pending_open > 0 or _open_bundle_id > 0:
		return
	var current: Dictionary = _tracker_loot_queue[0]
	if str(current.get("state", "")) != "loot_test_ready":
		return
	var bundle_id := int(current.get("bundle_id", 0))
	var mob_id := int(current.get("mob_id", 0))
	var loot_match := _tracker_loot_find_bundle(bundle_id, mob_id)
	if loot_match.is_empty():
		return
	mob_id = int(loot_match.get("mob_id", mob_id))
	var loot_record: Dictionary = loot_match.get("record", {})
	var loot_position: Vector3 = _ground_position(loot_record.get("position", _chr_position(mob_id)))
	var offset: Vector3 = loot_position - _position
	offset.y = 0.0
	if not _loot_is_within_pickup_range(offset.x, offset.z):
		current["state"] = "approaching"
		return
	current["mob_id"] = mob_id
	current["state"] = "opening"
	current["open_attempts"] = int(current.get("open_attempts", 0)) + 1
	_open_bundle_id = 0
	_write("LOOT_TEST_OPEN bundle=%d mob=%d distance=%.2f attempt=%d" % [
		bundle_id, mob_id, offset.length(), int(current["open_attempts"])
	])
	send_bundle_open(mob_id, false, bundle_id)
	if _open_bundle_id == bundle_id:
		_tracker_loot_pending_open = bundle_id
		_tracker_loot_pending_open_since = _now()
	else:
		if int(current.get("open_attempts", 0)) >= 2:
			current["state"] = "failed"
		else:
			current["state"] = "approaching"


func _loot_test_take() -> void :
	if _dropped_item_window == null:
		return
	while _dropped_item_window.answered and not _dropped_item_window.may_request():
		await get_tree().process_frame
	for index in _dropped_item_window.items.size():
		var item_id: int = int(_dropped_item_window.items[index].get("id", 0))
		if item_id > 0:
			_write("Ganimet aliniyor: %s" % GameData.item_trade_name(item_id))
			_dropped_item_window.request(index)


func send_item_get(item_id: int) -> void :
	if _dropped_item_window == null or _dropped_item_window.bundle_id <= 0:
		return

	var writer: = PacketWriter.new(Op.WIZ_ITEM_GET)
	writer.u32(_dropped_item_window.bundle_id)
	writer.u32(item_id)
	Net.send(writer)











func _recv_item_get(reader: PacketReader) -> void :
	var result: = reader.u8()

	var slot_index: = 0
	var item_id: = 0
	var amount: = 0
	var total_gold: = 0
	var taker: = ""

	if result in [1, 2, 5]:
		slot_index = reader.u8()
		item_id = reader.u32()
		if result != 2:
			amount = reader.i16()
		total_gold = reader.u32()


	if result == 3 or result == 4:
		item_id = reader.u32()
		taker = reader.text2()
	if result == 0 or result == 7:
		item_id = reader.u32()
	var box: = reader.u32()

	if _dropped_item_window == null:
		return
	var window: = _dropped_item_window

	match result:
		0:
			if _first_empty_bag_slot() < 0:
				_system_message(GameData.text(IDS_INV_ITEM_FULL), LOOT_COLOR)
			window.answer_take(box, item_id, false)
			_refresh_skill_usability()
			return
		1:
			if item_id != GameData.ITEM_GOLD:
				window.answer_take(box, item_id, true)


				if not GameData.item_shown(item_id) or slot_index >= INVENTORY_SLOT_COUNT:
					return
				_add_dropped_to_inventory(slot_index, item_id, amount)
				if GameData.item(item_id) != null:
					_system_message(GameData.text(IDS_ITEM_GET_BY_RULE)
						%GameData.item_trade_name(item_id), LOOT_COLOR)
			else:
				_system_message(GameData.text(IDS_DROPPED_NOAH_GET)
					%(total_gold - gold), LOOT_COLOR)
				gold = total_gold
				_update_inventory_window()
				if window.answer_take(box, item_id, true) < 0:
					return
				SoundMgr.play_gold_sound()
			_update_inventory()
		2:


			if total_gold != gold:
				_system_message(GameData.text(IDS_DROPPED_NOAH_GET)
					%(total_gold - gold), LOOT_COLOR)
			gold = total_gold
			_update_inventory_window()
			if window.remove_item(box, GameData.ITEM_GOLD) < 0:
				return
			SoundMgr.play_gold_sound()
			_refresh_skill_usability()
		3:


			if GameData.item(item_id) != null:
				_system_message(GameData.text(IDS_PARTY_ITEM_GET)
					%[taker, GameData.item_trade_name(item_id)], LOOT_COLOR)
			if window.remove_item(box, item_id) < 0:
				return
			SoundMgr.play_item_sound(item_id)
			_refresh_skill_usability()
			return
		4:
			var turn_line: = party_loot_turn_line(item_id, taker)
			if not turn_line.is_empty():
				_system_message(turn_line, LOOT_COLOR)
			window.answer_take(box, item_id, true)
			_refresh_skill_usability()
			return
		5:
			window.remove_item(box, item_id)
			if item_id == GameData.ITEM_GOLD or slot_index >= INVENTORY_SLOT_COUNT:
				return
			_add_dropped_to_inventory(slot_index, item_id, amount)
			if GameData.item(item_id) == null:
				return
			_system_message(GameData.text(IDS_ITEM_GET_BY_RULE)
				%GameData.item_trade_name(item_id), LOOT_COLOR)
			_update_inventory()
		7:
			_system_message(GameData.text(IDS_INV_ITEM_FULL), ERROR_COLOR)
			window.answer_take(box, item_id, false)

	if not window.has_items():
		window.leave_dropped_state()





static func party_loot_turn_line(item_id: int, taker: String) -> String:
	if taker.is_empty() or GameData.item(item_id) == null:
		return ""
	return GameData.text(IDS_PARTY_LOOT_TURN) % [taker, GameData.item_trade_name(item_id)]







func _add_dropped_to_inventory(slot_index: int, item_id: int, amount: int) -> void :
	var current: Dictionary = inventory[slot_index]
	if int(current.get("id", 0)) > 0 and int(current["id"]) == item_id:
		current["count"] = amount
		SoundMgr.play_item_sound(item_id)
		return




	var created: = _empty_item_slot()
	created.merge({"id": item_id, "count": amount, 
		"durability": GameData.item_max_durability(item_id)}, true)
	inventory[slot_index] = created
	SoundMgr.play_item_sound(item_id)




const LOOK_CHANGE_SLOTS: = [Op.SLOT_HEAD, Op.SLOT_BREAST, Op.SLOT_LEG, 
	Op.SLOT_GLOVE, Op.SLOT_FOOT, Op.SLOT_HAND_RIGHT, Op.SLOT_HAND_LEFT]





func _recv_user_look_change(reader: PacketReader) -> void :
	var id: = reader.i16()
	var slot: = reader.u8()
	var item_id: = reader.u32()
	var durability: = reader.i16()

	var entry: Dictionary = users.get(id, {})
	if entry.is_empty() or not entry.has("items"):
		return
	if item_id != 0 and (GameData.item(item_id) == null
			or GameData.item_extension(item_id).is_empty()):
		return




	var look_index: int = Op.LOOK_SLOTS.find(slot)
	if look_index < 0 or look_index >= entry["items"].size():
		return

	entry["items"][look_index] = {"id": item_id, "durability": durability}
	if _player_inspect != null and _player_inspect.visible and _player_inspect.player_id == id:
		_player_inspect.refresh_look(entry["items"])

	if not slot in LOOK_CHANGE_SLOTS:
		return

	var avatar: Node3D = _user_avatars.get(id)
	if not avatar is KoCharacter:
		return



	if int(entry.get("transform_id", 0)) > 0:
		return

	var character: = avatar as KoCharacter





	if _debug_skill:
		_write("GORUNUM id=%d yuva=%d esya=%d" % [id, slot, item_id])



	var plug_position: int = LOOK_INDEX_TO_PLUG.get(look_index, -1)
	if plug_position >= 0:
		if character.set_part_item(slot, item_id, int(entry.get("race", 0))):
			_apply_weapon_fx(character, plug_position, item_id)
		character.set_durability(slot, durability if item_id > 0 else 0)
		character.set_hands(_look_item(entry["items"], 6), 
			_look_item(entry["items"], 7))

		if _player is Node3D and character.position.distance_to(
				(_player as Node3D).position) < SOUND_RANGE_TO_SET:
			character.set_sound_plug(item_id)
		return






	character.set_part_item(slot, item_id, int(entry.get("race", 0)))
	if item_id > 0:
		character.set_durability(slot, durability)




const LOOK_INDEX_TO_PLUG: = {
	6: KoCharacter.PLUG_POS_RIGHTHAND, 
	7: KoCharacter.PLUG_POS_LEFTHAND, 
}




func _apply_look_durability(character: KoCharacter, items: Array) -> void :
	for index in mini(items.size(), Op.LOOK_SLOTS.size()):
		character.set_durability(Op.LOOK_SLOTS[index], 
			int(items[index].get("durability", 0)))






func _equip_armor(character: KoCharacter, items: Array, race: int) -> void :
	character.wear_items(items, race)



const REGION_LIST_MAX: = 1000






func _recv_region_list(reader: PacketReader, request_opcode: int) -> void :
	var is_npc: = request_opcode == Op.WIZ_REQ_NPCIN
	var known: Dictionary = npcs if is_npc else users

	var count: = reader.i16()
	if count == 0:
		return
	if count < 0 or count >= REGION_LIST_MAX:
		_report_debug_string(("영역정보 요청 오류 - NPC 갯수 %d" if is_npc
			else "영역 요청 오류 - 플레이어 갯수 %d") % count)
		return

	var received: Dictionary = {}
	for _i in count:
		var id: = reader.i16()
		if not is_npc and id == my_id:
			continue
		received[id] = true

	var removed: Array[int] = []
	var dead_users: Array[int] = []
	if received.is_empty():
		removed.assign(known.keys())
	else:
		for id: int in known.keys():
			if received.has(id):
				received.erase(id)
				continue
			var avatar: = _built_avatar_of(id)
			if avatar is KoCharacter and (avatar as KoCharacter).is_dying():
				if not is_npc:
					dead_users.append(id)
				continue
			removed.append(id)





	for id in dead_users:
		_remove_merchant(id)
		_corpse_add_user(id)



	for id in removed:
		known.erase(id)
		if is_npc:
			_remove_item_box(id)
		else:
			_remove_merchant(id)
		_drop_orphan_avatar(id)

	var wanted: Array[int] = []
	wanted.assign(received.keys())
	wanted.sort()

	if _debug_skill and ( not removed.is_empty() or not wanted.is_empty()):
		_write("BOLGE %s liste=%d silinen=%s istenen=%s" % [
			"npc" if is_npc else "oyuncu", count, str(removed), str(wanted)])

	if not wanted.is_empty():
		_request_entity_info(request_opcode, wanted)



func _report_debug_string(text: String) -> void :
	if text == "":
		return
	_write(text)
	var bytes: = text.to_utf8_buffer()
	var writer: = PacketWriter.new(Op.WIZ_DEBUG_STRING_PACKET)
	writer.i16(bytes.size())
	writer.raw(bytes)
	Net.send(writer)





func _request_entity_info(request_opcode: int, ids: Array[int]) -> void :
	if _debug_skill:
		_write("ISTEK %s %s" % [
			"npc" if request_opcode == Op.WIZ_REQ_NPCIN else "oyuncu", str(ids)])

	var writer: = PacketWriter.new(request_opcode)
	writer.i16(ids.size())
	for id in ids:
		writer.i16(id)
	Net.send(writer)



func _recv_user_in_list(reader: PacketReader) -> void :
	var count: = reader.i16()
	if count == 0:
		return
	if count < 0 or count >= REGION_LIST_MAX:
		_report_debug_string("영역정보 받기 오류 - 플레이어 갯수 %d" % count)
		return
	for _i in count:
		_user_in(reader, false)


func _recv_npc_in_list(reader: PacketReader) -> void :
	var count: = reader.i16()
	if count == 0:
		return
	if count < 0 or count >= REGION_LIST_MAX:
		_report_debug_string("영역정보 받기오류 - NPC 갯수 %d" % count)
		return
	for _i in count:
		_npc_in(reader)



func _recv_user_in_out(reader: PacketReader) -> void :
	match reader.u8():
		Op.USER_IN, Op.USER_WARP:
			_user_in(reader, false)
		Op.USER_REGENE:
			_user_in(reader, true)
		Op.USER_OUT:
			_user_out(reader.i16())





func _user_in(reader: PacketReader, with_fx: bool) -> void :
	var id: = reader.i16()
	var record: = EntityReader.read_user(reader)
	if not _make_room_for_user_in(id):
		return
	if with_fx and int(record.get("authority", Op.AUTHORITY_USER)) != Op.AUTHORITY_MANAGER:
		record["regen_fx"] = true
	record["operator_hidden"] = KoOperatorVisibilityRules.record_says_hidden(
		int(record.get("authority", Op.AUTHORITY_USER)) == Op.AUTHORITY_MANAGER, 
		int(record.get("abnormal_type", KoCharacter.ABNORMAL_NORMAL)))
	users[id] = record
	if int(record.get("invisibility", 0)) != 0:
		_stealth_view_ids[id] = true
	_clan_symbols.told(int(record["knights"]), int(record["mark_version"]))
	_admit_body(id)

	if record["merchant_open"]:
		_set_merchant(id, record)
func _make_room_for_user_in(id: int) -> bool:


	if id == my_id or _harpy_bans.has(id):
		return false
	if not users.has(id):
		return true
	var old: Node3D = _user_avatars.get(id)
	if not (old is KoCharacter and (old as KoCharacter).is_dying()):
		return false
	if _debug_skill:
		_write("USERIN olu kopya id=%d -> ceset, yeni govde kurulur" % id)
	_remove_merchant(id)
	_corpse_add_user(id)
	return true



func _user_out(id: int) -> void :
	_merchant_on_seller_gone(id)
	if not users.has(id):
		return
	_remove_merchant(id)
	var avatar: Node3D = _user_avatars.get(id)
	if avatar is KoCharacter and (avatar as KoCharacter).is_dying():
		_corpse_add_user(id)
		return
	users.erase(id)
	_drop_orphan_avatar(id)
func _recv_npc_in_out(reader: PacketReader) -> void :
	if reader.u8() == Op.NPC_IN:
		_npc_in(reader)
	else:
		_npc_out(reader.i16())



func _npc_out(id: int) -> void :
	if not _corpses.has(id):
		_remove_item_box(id)
	npcs.erase(id)
	_drop_orphan_avatar(id)



func _npc_in(reader: PacketReader) -> void :
	var id: = reader.i16()
	var record: = EntityReader.read_npc(reader)
	if npcs.has(id):
		_revive_npc_in_place(id, record["position"])
		return
	npcs[id] = record
	_admit_body(id)





func _revive_npc_in_place(id: int, at: Vector3) -> void :
	if _debug_skill:
		_write("NPCIN ayni kimlik id=%d olmekte=%s yigin=%d" % [id, str(_is_avatar_dead(id)), 
			int(npcs[id].get("bundle", 0))])
	npcs[id]["bundle"] = 0
	_remove_item_box(id)
	var avatar: Node3D = _npc_avatars.get(id)
	if avatar is KoCharacter:
		(avatar as KoCharacter).revive()
		(avatar as KoCharacter).force_basic()
	if avatar != null:
		var spot: = at
		spot.y = maxf(_terrain.height_at(spot.x, spot.z), _nearest_shape_height(spot))
		avatar.position = KoWorld.to_scene(spot)
		KoRemoteMotion.force_height(npcs[id], spot.y)



func _dying_npc_count() -> int:
	var count: = 0
	for id in npcs:
		if _is_avatar_dead(id):
			count += 1
	return count



func _recv_move(reader: PacketReader) -> void :
	var id: = reader.i16()
	var x: = reader.coord()
	var z: = reader.coord()
	var y: = reader.coord_y()
	var speed: = reader.i16() / 10.0
	var flag: = reader.u8()




	if flag == MOVE_FLAG_TELEPORT:
		if id == my_id:
			_init_player_position(Vector3(x, y, z))
			return
		var entry: = _alive_record(id)
		if entry.is_empty():
			_request_entity_info(Op.WIZ_REQ_USERIN, [id])
			return
		var avatar: = _built_avatar_of(id)
		if avatar is KoCharacter and (avatar as KoCharacter).is_dying():
			return
		_apply_remote_move(entry, id, Vector3(x, y, z), speed, flag)
		return


	if id == my_id:
		return


	if not users.has(id):
		return
	var body: = _built_avatar_of(id)
	if body is KoCharacter and (body as KoCharacter).is_dead():
		return

	_apply_remote_move(users[id], id, Vector3(x, y, z), speed, flag)
func _alive_record(id: int) -> Dictionary:
	var entry: Dictionary = users.get(id, npcs.get(id, {}))
	if entry.is_empty():
		return entry
	var avatar: = _built_avatar_of(id)
	if avatar is KoCharacter and (avatar as KoCharacter).is_dead():
		return {}
	return entry


const MOVE_FLAG_STOP: = 0
const MOVE_FLAG_CONTINUE: = 2
const MOVE_FLAG_TELEPORT: = 255





func _apply_remote_move(entry: Dictionary, id: int, position: Vector3, 
		speed: float, flag: int) -> void :
	if _pending_bodies.has(id):
		KoRemoteMotion.place(entry, position)
		return
	var avatar: = _ensure_avatar(id)
	if avatar == null:
		return




	if flag == MOVE_FLAG_TELEPORT:
		KoRemoteMotion.move_to(entry, position, position, 0.0, MOVE_FLAG_STOP, false)
		KoRemoteMotion.force_height(entry, position.y)
		avatar.position = KoWorld.to_scene(position)
		return

	if _watch_move and entry.has("items"):
		_watch_packet(id, flag)

	KoRemoteMotion.move_to(entry, KoWorld.to_world(avatar.position), position, 
		speed, flag, avatar.has_meta("shape_id"))


func _recv_npc_move(reader: PacketReader) -> void :
	var id: = reader.i16()
	var x: = reader.coord()
	var z: = reader.coord()
	reader.coord_y()
	var speed: = reader.i16() / 10.0






	if not npcs.has(id):
		_request_entity_info(Op.WIZ_REQ_NPCIN, [id])
		return



	_apply_remote_move(npcs[id], id, Vector3(x, _terrain.height_at(x, z), z), speed, 
		MOVE_FLAG_CONTINUE if speed > 0.0 else MOVE_FLAG_STOP)





func _on_character_select_requested() -> void :
	if _exit_timer != -1.0:
		_chat_message(GameData.text(IDS_CANNOT_EXIT_DURING_A_BATTLE), 
			EXIT_MESSAGE_COLOR)
		_exit_type = ExitType.CHR_SELECT
		if _debug_skill:
			_write("CIKIS savasta engellendi (secim), sayac=%.1f" % _exit_timer)
		return

	if _messages != null:
		_messages.post(GameData.text(IDS_CONNECTING_PLEASE_WAIT))
	_return_to_character_select()


func _on_quit_requested() -> void :
	if _exit_timer != -1.0:
		_chat_message(GameData.text(IDS_CANNOT_EXIT_DURING_A_BATTLE), 
			EXIT_MESSAGE_COLOR)
		_exit_type = ExitType.QUIT
		if _debug_skill:
			_write("CIKIS savasta engellendi (kapanis), sayac=%.1f" % _exit_timer)
		return

	_quit_game()






const GENDER_CHANGE_LEAVE_BOX: = "gender_change_leave"


func send_gender_change_open() -> void :
	Net.send(KoGenderChangeRules.open_request())


func send_gender_change_confirm(race: int, face: int, hair: int) -> void :
	Net.send(KoGenderChangeRules.confirm_request(race, face, hair))




func _recv_gender_change(reader: PacketReader) -> void :
	var sub: = reader.u8()
	match sub:
		KoGenderChangeRules.OPEN:
			var offer: = KoGenderChangeRules.read_open(reader)
			var verdict: = int(offer["verdict"])
			_write("Gender Change: OPEN sonuc=%d irk=%d sinif=%d yuz=%d sac=%d hedefler=%s" % [verdict, offer["race"], 
				offer["class"], offer["face"], offer["hair"], str(offer["targets"])])
			if KoGenderChangeRules.opens_window(verdict):
				if _gender_change_window != null and not _gender_change_leaving:
					_gender_change_window.show_offer(offer)
				return
			_ask("", KoGenderChangeRules.refusal_text(verdict), KoMessageBox.MB_OK)
		KoGenderChangeRules.FAILED:
			var result: = reader.u8()
			_write("Gender Change: FAILED sonuc=%d" % result)
			_ask("", KoGenderChangeRules.failure_text(result), KoMessageBox.MB_OK)
		KoGenderChangeRules.CONFIRM:
			var verdict: = reader.u8()
			_write("Gender Change: CONFIRM sonuc=%d" % verdict)
			if _gender_change_window != null:
				_gender_change_window.answered()
				_gender_change_window.close()
			if verdict == KoGenderChangeRules.VERDICT_OK:
				_gender_change_leaving = true
				_ask(GENDER_CHANGE_LEAVE_BOX, KoGenderChangeRules.TEXT_ACCEPTED, KoMessageBox.MB_OK)
				return
			_ask("", KoGenderChangeRules.refusal_text(verdict), KoMessageBox.MB_OK)



func send_commander_mount() -> void :
	Net.send(KoCommanderMountRules.mount_request())


func _recv_system_line(reader: PacketReader) -> void :
	var text: = KoSystemLineRules.read(reader)
	if text != "":
		_system_message(text, NOTICE_COLOR)

	if text == KoSystemLineRules.text_of(KoSystemLineRules.LINE_OUT_OF_REACH):
		_genie_out_of_area_at = _now()



func _recv_commander_mount(reader: PacketReader) -> void :
	var verdict: = reader.u8()
	_write("Commander Mount: karar=%d" % verdict)
	var text: = KoCommanderMountRules.refusal_text(verdict)
	if text != "":
		_system_message(text, NOTICE_COLOR)








const PREMIUM_HUD_REFRESH: = 30.0


var _premium_box_height: = 0.0
var _premium_hud_refresh_in: = 0.0


var _premium_heard: = false

const PREMIUM_EXTEND_MIN_SECONDS: = 3600


func _recv_premium(reader: PacketReader) -> void :
	var premium: = KoPremiumRules.read_premium(reader)
	var old_type: = premium_type
	var old_seconds: = premium_remaining_seconds()
	var new_type: = int(premium["type"])
	var new_seconds: = int(premium["seconds"])
	_set_premium(new_type, new_seconds)
	_write("Premium: tur=%d saniye=%d" % [premium_type, premium_remaining_seconds()])
	var granted: = premium_type != KoPremiumRules.NONE and (premium_type != old_type
		or new_seconds >= old_seconds + PREMIUM_EXTEND_MIN_SECONDS)
	if _premium_heard and granted:
		_system_message(premium_hud_text(), NOTICE_COLOR)
	_premium_heard = true

func _set_premium(type: int, seconds: int) -> void :
	premium_type = KoPremiumRules.sanitize(type)
	premium_end_msec = 0
	if premium_type != KoPremiumRules.NONE and seconds > 0:
		premium_end_msec = Time.get_ticks_msec() + seconds * 1000
	_refresh_premium_hud()

	_show_auto_loot_right()


func premium_remaining_seconds() -> int:
	if premium_type == KoPremiumRules.NONE or premium_end_msec <= 0:
		return 0
	return maxi(0, (premium_end_msec - Time.get_ticks_msec() + 999) / 1000)


func premium_effective_type() -> int:
	return premium_type if premium_remaining_seconds() > 0 else KoPremiumRules.NONE


func premium_hud_text() -> String:
	return KoPremiumRules.hud_text(premium_type, premium_remaining_seconds())

func _refresh_premium_hud() -> void :
	_premium_hud_refresh_in = PREMIUM_HUD_REFRESH
	if _buff_bar != null:
		var seconds: = premium_remaining_seconds()
		_buff_bar.set_premium(KoPremiumRules.box_text(premium_type, seconds), KoPremiumRules.remaining_text(seconds), 
			premium_box_height(), Session.nation)


func premium_box_height() -> float:
	var row: = Rect2() if _state_bar == null else _state_bar.top_buttons_rect()
	if row.size.y > 0.0:
		_premium_box_height = row.size.y
	return _premium_box_height if _premium_box_height > 0.0 else KoBuffBar.ICON_SIZE

func _tick_premium_hud(delta: float) -> void :
	_premium_hud_refresh_in -= delta
	if _premium_hud_refresh_in <= 0.0:
		_refresh_premium_hud()
		_show_auto_loot_right()






func _word_wrap_latest(action: String) -> void :
	if _messages != null and _messages.latest != null and _messages.latest.behaviour == action:
		_messages.latest.set_word_wrap(true)

func _set_auto_loot_right(free: bool, seconds: int) -> void :
	auto_loot_free = free
	auto_loot_end_msec = Time.get_ticks_msec() + seconds * 1000 if seconds > 0 else 0
	_show_auto_loot_right()


func auto_loot_seconds_left() -> int:
	if auto_loot_end_msec <= 0:
		return 0
	return maxi(0, (auto_loot_end_msec - Time.get_ticks_msec() + 999) / 1000)

func _show_auto_loot_right() -> void :


	var seconds: = auto_loot_seconds_left() if premium_features_allowed() else 0
	var status: = KoAutoLootRules.status_text(auto_loot_free, seconds)
	if _auto_loot_window != null:
		_auto_loot_window.set_right_text(status)
	if _state_bar != null:
		_state_bar.set_auto_loot_tip(KoAutoLootRules.TIP % status)




func premium_features_allowed() -> bool:
	return KoPremiumFeatureRules.allowed(premium_effective_type(), auto_loot_free)


func send_premium_feature(writer: PacketWriter) -> void :
	Net.send(writer)


func _premium_feature_refused() -> bool:
	if premium_features_allowed():
		return false
	_system_message(KoPremiumFeatureRules.notice(), ERROR_COLOR)
	return true






const PREMIUM_CHAR_BOX: = "premium_char"

var _premium_char_confirm_open: = false

var _premium_char_asked: = false

func _recv_premium_char_ask() -> void :
	if _premium_char_asked:
		return
	_premium_char_asked = true
	_premium_char_confirm_open = true
	_ask(PREMIUM_CHAR_BOX, KoPremiumFeatureRules.CHAR_ASK, KoMessageBox.MB_YESNO)
	_word_wrap_latest(PREMIUM_CHAR_BOX)

func _premium_char_confirmed() -> void :
	if not _premium_char_confirm_open:
		return
	_premium_char_confirm_open = false
	send_premium_char_claim(KoPremiumFeatureRules.claim_request())


func send_premium_char_claim(writer: PacketWriter) -> void :
	Net.send(writer)







const PREMIUM_COUPON_BOX: = "premium_coupon"

const PREMIUM_COUPON_ANSWER_WAIT_MSEC: = 5000
var _premium_coupon_asked_msec: = -1

var _premium_coupon_confirm_item: = 0

func _premium_coupon_ask(writer: PacketWriter) -> void :
	var now: = Time.get_ticks_msec()
	if _premium_coupon_asked_msec >= 0 and now - _premium_coupon_asked_msec < PREMIUM_COUPON_ANSWER_WAIT_MSEC:
		return
	_premium_coupon_asked_msec = now
	send_premium_coupon(writer)


func send_premium_coupon(writer: PacketWriter) -> void :
	Net.send(writer)

func _premium_coupon_confirmed() -> void :
	var item_num: = _premium_coupon_confirm_item
	if item_num == 0:
		return
	_premium_coupon_confirm_item = 0
	_premium_coupon_ask(KoPremiumCouponRules.activate_request(item_num))


func _recv_premium_coupon(reader: PacketReader) -> void :
	_premium_coupon_asked_msec = -1
	var answer: = KoPremiumCouponRules.read_answer(reader)
	var asked: = int(answer["asked"])
	var verdict: = int(answer["verdict"])
	var item_num: = int(answer["item"])
	var active_type: = int(answer["active_type"])
	_write("Premium Item: sorulan=%d karar=%d esya=%d acik tur=%d kalan=%d" % [asked, verdict, item_num, active_type, 
		int(answer["seconds"])])
	if verdict != KoPremiumCouponRules.VERDICT_OK:

		_system_message(KoPremiumCouponRules.refusal_text(verdict, active_type, item_num), ERROR_COLOR)
		return
	if asked == Op.SKILL_DATA_PREMIUM_COUPON_OPEN and KoPremiumCouponRules.is_coupon(item_num):
		_premium_coupon_confirm_item = item_num
		_ask(PREMIUM_COUPON_BOX, KoPremiumCouponRules.confirm_text(item_num, active_type), KoMessageBox.MB_YESNO)
		_word_wrap_latest(PREMIUM_COUPON_BOX)








const MAGIC_BAG_ACTIVATE_BOX: = "magic_bag_activate"

const MAGIC_BAG_ANSWER_WAIT_MSEC: = 5000
var _magic_bag_asked_msec: = -1

var _magic_bag_confirm_open: = false

var magic_bag: Array = []
var magic_bag_until: = 0

var _magic_bag_clock_offset: = 0

var _pending_magic_bag: Dictionary = {}


func _magic_bag_slots() -> Array:
	if magic_bag.size() != KoMagicBagRules.SLOTS:
		magic_bag.clear()
		for index in KoMagicBagRules.SLOTS:
			magic_bag.append(KoMagicBagRules.empty_slot())
	return magic_bag


func send_magic_bag(writer: PacketWriter) -> void :
	Net.send(writer)


func _magic_bag_ask(writer: PacketWriter) -> void :
	var now: = Time.get_ticks_msec()
	if _magic_bag_asked_msec >= 0 and now - _magic_bag_asked_msec < MAGIC_BAG_ANSWER_WAIT_MSEC:
		return
	_magic_bag_asked_msec = now
	send_magic_bag(writer)

func _magic_bag_activate_confirmed() -> void :
	if not _magic_bag_confirm_open:
		return
	_magic_bag_confirm_open = false
	_magic_bag_ask(KoMagicBagRules.activate_request())


func _magic_bag_now() -> int:
	return int(Time.get_unix_time_from_system()) + _magic_bag_clock_offset


func _magic_bag_expired() -> bool:
	return magic_bag_until > 0 and not KoMagicBagRules.is_open(magic_bag_until, _magic_bag_now())

func _magic_bag_set_time(until: int, server_now: int) -> void :
	magic_bag_until = until
	_magic_bag_clock_offset = server_now - int(Time.get_unix_time_from_system())
	if _inventory_window != null:
		_inventory_window.set_magic_bag_time(until, server_now)

func _update_magic_bag_window() -> void :
	if _inventory_window != null:
		_inventory_window.set_magic_bag_slots(_magic_bag_slots())


func _magic_bag_right_clicked(index: int) -> void :
	var slots: = _magic_bag_slots()
	if index < 0 or index >= slots.size() or int(slots[index].get("id", 0)) <= 0:
		return
	SoundMgr.play_item_sound(int(slots[index].get("id", 0)))
	var dest: = _first_empty_bag_slot()
	if dest >= 0:
		_magic_bag_move(KoInventory.AREA_MBAG, index, KoInventory.AREA_BAG, dest)


static func _magic_bag_sub(from_area: String, to_area: String) -> int:
	if from_area == KoInventory.AREA_BAG and to_area == KoInventory.AREA_MBAG:
		return KoMagicBagRules.PUT
	if from_area == KoInventory.AREA_MBAG and to_area == KoInventory.AREA_BAG:
		return KoMagicBagRules.GET
	if from_area == KoInventory.AREA_MBAG and to_area == KoInventory.AREA_MBAG:
		return KoMagicBagRules.MOVE
	return -1



func _magic_bag_move(from_area: String, from_index: int, to_area: String, to_index: int) -> bool:
	var sub: = _magic_bag_sub(from_area, to_area)
	if sub < 0 or magic_bag_until <= 0:
		return false
	var source_slots: = _inventory_slots(from_area)
	var target_slots: = _inventory_slots(to_area)
	if from_index < 0 or from_index >= source_slots.size() or to_index < 0 or to_index >= target_slots.size():
		return false
	if from_area == to_area and from_index == to_index:
		return false
	var item_id: = int(source_slots[from_index].get("id", 0))
	if item_id <= 0:
		return false
	if _magic_bag_expired():
		_system_message(KoMagicBagRules.EXPIRED, ERROR_COLOR)
		return false

	var entering: = item_id if from_area == KoInventory.AREA_BAG else (
		int(target_slots[to_index].get("id", 0)) if to_area == KoInventory.AREA_BAG else 0)
	var coupon_notice: = KoMagicBagRules.refusal_notice(entering, KoItemLockRules.Action.MAGIC_BAG_PUT)
	if coupon_notice != "":
		_system_message(coupon_notice, ERROR_COLOR)
		return false
	if not _pending_magic_bag.is_empty() or KoUiManager.wait_from_server:
		return false

	_pending_magic_bag = {"sub": sub, "source": from_index, "target": to_index, "item": item_id, 
		"before": [[from_area, from_index, source_slots[from_index]], [to_area, to_index, target_slots[to_index]]]}
	_set_server_wait(true)
	send_magic_bag(KoMagicBagRules.move_request(sub, from_index, to_index, item_id))
	_magic_bag_swap(from_area, from_index, to_area, to_index)
	return true


func _magic_bag_swap(from_area: String, from_index: int, to_area: String, to_index: int) -> void :
	var source_slots: = _inventory_slots(from_area)
	var target_slots: = _inventory_slots(to_area)
	var moved: Dictionary = source_slots[from_index]
	source_slots[from_index] = target_slots[to_index]
	target_slots[to_index] = moved
	_update_inventory()
	_update_magic_bag_window()






func _recv_magic_bag(reader: PacketReader) -> void :
	var sub: = reader.u8()
	match sub:
		KoMagicBagRules.OPEN, KoMagicBagRules.ACTIVATE:
			_magic_bag_asked_msec = -1
			var answer: = KoMagicBagRules.read_answer(reader)
			var verdict: = int(answer["verdict"])
			var until: = int(answer["until"])
			var server_now: = int(answer["now"])
			_write("Magic Bag: %s karar=%d until=%d now=%d" % ["OPEN" if sub == KoMagicBagRules.OPEN else "ACTIVATE", 
				verdict, until, server_now])
			if verdict != KoMagicBagRules.VERDICT_OK:
				_system_message(KoMagicBagRules.refusal_text(verdict), ERROR_COLOR)
				return
			_magic_bag_set_time(until, server_now)
			if sub == KoMagicBagRules.OPEN:
				_magic_bag_confirm_open = true
				_ask(MAGIC_BAG_ACTIVATE_BOX, KoMagicBagRules.confirm_text(until, server_now), KoMessageBox.MB_YESNO)
				return
			_system_message(KoMagicBagRules.DAYS_LEFT % KoMagicBagRules.days_left(until, server_now), NOTICE_COLOR)
			_system_message(KoMagicBagRules.OPEN_HINT, NOTICE_COLOR)
			if _inventory_window != null:
				_inventory_window.show_magic_bag(true)
		KoMagicBagRules.PUT, KoMagicBagRules.GET, KoMagicBagRules.MOVE:
			_recv_magic_bag_move(sub, KoMagicBagRules.read_move(reader))
		KoMagicBagRules.PLACED:


			var placed: Variant = KoMagicBagRules.read_placed(reader)
			if placed == null:
				_write("Magic Bag: PLACED kisa, yok sayildi")
				return
			var fields_placed: Dictionary = placed
			var placed_id: = int(fields_placed["item"])
			_system_message(KoMagicBagRules.placed_text(GameData.item_trade_name(placed_id)
				if GameData.item(placed_id) != null else str(placed_id)), LOOT_COLOR)
		KoMagicBagRules.STATE:
			var state: Variant = KoMagicBagRules.read_state(reader)
			if state == null:
				_write("Magic Bag: STATE kisa, yok sayildi")
				return
			var fields: Dictionary = state
			magic_bag = fields["slots"]
			_magic_bag_set_time(int(fields["until"]), int(fields["now"]))
			_update_magic_bag_window()
			_write("Magic Bag: STATE until=%d now=%d" % [magic_bag_until, int(fields["now"])])



func _recv_magic_bag_move(sub: int, answer: Dictionary) -> void :
	var pending: = _pending_magic_bag
	_pending_magic_bag = {}
	_set_server_wait(false)
	var verdict: = int(answer["verdict"])
	var source: = int(answer["source"])
	var target: = int(answer["target"])
	_write("Magic Bag: tasima alt=%d karar=%d %d -> %d esya=%d" % [sub, verdict, source, target, int(answer["item"])])
	var same: = ( not pending.is_empty() and int(pending["sub"]) == sub and int(pending["source"]) == source
		and int(pending["target"]) == target and int(pending["item"]) == int(answer["item"]))
	if verdict == KoMagicBagRules.VERDICT_OK and same:
		return
	if not pending.is_empty():
		for part: Array in pending["before"]:
			_inventory_slots(str(part[0]))[int(part[1])] = part[2]
		_update_inventory()
		_update_magic_bag_window()
	if verdict != KoMagicBagRules.VERDICT_OK:
		_system_message(KoMagicBagRules.refusal_text(verdict), ERROR_COLOR)
		return
	var from_area: = KoInventory.AREA_BAG if sub == KoMagicBagRules.PUT else KoInventory.AREA_MBAG
	var to_area: = KoInventory.AREA_BAG if sub == KoMagicBagRules.GET else KoInventory.AREA_MBAG
	if (source < _inventory_slots(from_area).size() and target < _inventory_slots(to_area).size()
			and not (from_area == to_area and source == target)):
		_magic_bag_swap(from_area, source, to_area, target)





func _recv_authority_change(reader: PacketReader) -> void :
	if reader.u8() != Op.COMMAND_AUTHORITY:
		return
	var id: = reader.i16()
	var duty: = reader.u8()
	if id == my_id:
		knights_duty = duty
	elif users.has(id):
		users[id]["fame"] = duty
		_refresh_chief_mark(id)

func _return_to_character_select() -> void :
	_clear_target_pointer()
	in_world = false
	Session.returning_to_select = true
	get_tree().change_scene_to_file(CHARSELECT_SCENE)











func _open_options() -> void :
	if _exit_timer != -1.0:
		_chat_message(GameData.text(IDS_CANNOT_EXIT_DURING_A_BATTLE), 
			EXIT_MESSAGE_COLOR)
		_exit_type = ExitType.QUIT
		return
	if _option_window != null and is_instance_valid(_option_window):
		return
	_option_window = KoOptionWindow.open(self)
	_option_window.closed.connect(_on_option_closed)

func _on_option_closed(options_changed: bool) -> void :
	_option_window = null
	if options_changed:
		_ask("option_exit", GameData.text(IDS_CONFIRM_EXECUTE_OPTION), 
			KoMessageBox.MB_YESNO)



func _recv_knights_cape(reader: PacketReader) -> void :
	var clan_id: = reader.i16()
	reader.u8()
	var cape_id: = reader.i16()
	_apply_cape_to_knights(clan_id, cape_id)






func _apply_cape_to_knights(clan_id: int, cape_id: int) -> void :
	if clan_id <= 0:
		return

	if knights_id == clan_id:
		my_cape = cape_id
		if _player is KoCharacter:
			_reapply_cape(_player as KoCharacter, my_race, cape_id)
		_my_plug_set(0)

	for id in users:
		var entry: Dictionary = users[id]
		if int(entry.get("knights", 0)) != clan_id:
			continue

		entry["cape"] = cape_id
		var avatar: = _built_avatar_of(id)
		if avatar is KoCharacter:
			_reapply_cape(avatar as KoCharacter, int(entry.get("race", 0)), 
				cape_id)



func _reapply_cape(character: KoCharacter, race: int, cape_id: int) -> void :
	character.attach_cape(race, cape_id)

	if character == _player and _inventory_model != null:
		_inventory_model.set_cape(race, cape_id)


const IDS_CAPE_BOUGHT: = 10303
const IDS_CAPE_BUY_FAILED: = 10304
const IDS_CAPE_NOT_CHIEF: = 10305
const IDS_CAPE_NO_KNIGHTS: = 10306
const IDS_CAPE_INVALID: = 10307
const IDS_CAPE_LOW_GRADE: = 10308
const IDS_CAPE_NOT_ENOUGH_COINS: = 10309

const IDS_CAPE_NOT_KNIGHTS: = 13755
const IDS_CAPE_ADMIN_LOCKED: = 13756



const CAPE_RESULT_TEXTS: = {
	Op.CAPE_RESULT_SUCCESS: IDS_CAPE_BOUGHT, 
	Op.CAPE_RESULT_NOT_CHIEF: IDS_CAPE_NOT_CHIEF, 
	Op.CAPE_RESULT_NO_KNIGHTS: IDS_CAPE_NO_KNIGHTS, 
	Op.CAPE_RESULT_INVALID_CAPE: IDS_CAPE_INVALID, 
	Op.CAPE_RESULT_LOW_GRADE: IDS_CAPE_LOW_GRADE, 
	Op.CAPE_RESULT_NOT_ENOUGH_GOLD: IDS_CAPE_NOT_ENOUGH_COINS, 
	Op.CAPE_RESULT_NOT_KNIGHTS: IDS_CAPE_NOT_KNIGHTS, 
	Op.CAPE_RESULT_ADMIN_LOCKED: IDS_CAPE_ADMIN_LOCKED, 
}



func _recv_cape(reader: PacketReader) -> void :
	match reader.u8():
		Op.CAPE_NPC_OPEN:


			_siege_npc_id = reader.i16()
			_siege_menu_cape.set_ui_visible(true)
			_apply_pending_siege_entry(KoSiegeMenu.KIND_CAPE)
			if _pending_cape_buy >= 0:

				_on_siege_menu_selected(KoSiegeMenu.KIND_CAPE, 0)
				_on_cape_purchase(_pending_cape_buy)
				_pending_cape_buy = -1
		Op.CAPE_BUY:
			_recv_cape_buy(reader)




func _recv_cape_buy(reader: PacketReader) -> void :
	var result: = reader.u8()
	var cape_id: = reader.i16()

	_pending_cape_id = -1
	var text_id: int = CAPE_RESULT_TEXTS.get(result, IDS_CAPE_BUY_FAILED)
	_system_message(GameData.text(text_id), 
		NOTICE_COLOR if result == Op.CAPE_RESULT_SUCCESS else ERROR_COLOR)

	if result != Op.CAPE_RESULT_SUCCESS:
		return

	_apply_cape_to_knights(knights_id, cape_id)
	if _cape_shop != null and _cape_shop.visible:
		_cape_shop.close()



func send_cape_buy(cape_id: int) -> void :
	if cape_id < 0:
		return
	var writer: = PacketWriter.new(Op.WIZ_CAPE)
	writer.u8(Op.CAPE_BUY)
	writer.i16(cape_id)
	Net.send(writer)




func _on_cape_preview(cape_id: int) -> void :
	if _inventory_model != null:
		_inventory_model.set_cape(my_race, cape_id)



func _on_cape_purchase(cape_id: int) -> void :
	if knights_duty != Op.KNIGHTS_DUTY_CHIEF:
		_system_message(GameData.text(IDS_CAPE_NOT_CHIEF), ERROR_COLOR)
		return

	var row: = GameData.cloak(cape_id)
	if row.is_empty():
		_system_message(GameData.text(IDS_CAPE_INVALID), ERROR_COLOR)
		return

	_pending_cape_id = cape_id
	_ask("cape_buy", GameData.text(KoCapeShop.IDS_CAPE_FMT_PRICE)
		%int(row.get("price", 0)), KoMessageBox.MB_YESNO)








func _make_folded(role: String, node_name: String, 
		on_pressed: Callable) -> KoWindow:
	var folded: = KoWindow.make(KoWindow, Session.nation, role, node_name)
	if folded == null:
		return null

	var button: = UifLoader.find_node(folded.form, "btn_on")
	if button is BaseButton:
		(button as BaseButton).pressed.connect(on_pressed)

	_add_hud_window(folded, FOCUS_UNABLE | HIDE_UNABLE, Vector2.ZERO)
	folded.hide_no_sound()
	return folded



func _toggle_chat_fold() -> void :
	_swap_folded(_chat_window, _chat_folded)


func _toggle_message_fold() -> void :
	_swap_folded(_message_window, _message_folded)




func _build_gm_pm_watch() -> void :
	if _gm_pm_window != null or _ui == null or my_authority != Op.AUTHORITY_MANAGER:
		return
	_gm_pm_window = KoGmPmWatchWindow.create(Session.nation)
	if _gm_pm_window == null:
		return
	_gm_pm_window.fold_requested.connect(_toggle_gm_pm_fold)
	_gm_pm_window.set_extra_height(_gm_pm_extra_height(_gm_pm_top(), _gm_pm_left()))
	_add_hud_window(_gm_pm_window, FOCUS_UNABLE | HIDE_UNABLE, _gm_pm_position())
	_gm_pm_window.set_ui_visible(true)
	_gm_pm_folded = _make_folded("msg_output2", "GmPmWatchFolded", _toggle_gm_pm_fold)
	if _gm_pm_folded != null:
		KoGmPmWatchWindow.retitle(_gm_pm_folded.form)
	_follow_folded(_gm_pm_window, _gm_pm_folded)


	if not get_window().size_changed.is_connected(_place_gm_pm_window_later):
		get_window().size_changed.connect(_place_gm_pm_window_later)
	if _mobile_hud != null and not _mobile_hud.switch_requested.is_connected(_place_gm_pm_window_later):
		_mobile_hud.switch_requested.connect(_place_gm_pm_window_later)
	_watch_gm_pm_limits()





func _watch_gm_pm_limits() -> void :
	_gm_pm_window.moved.connect(_refit_gm_pm_window_later)
	for other: KoWindow in [_hotkey_bar, _command_bar, _chat_window, _message_window, _chat_folded, _message_folded]:
		if other != null:
			other.visibility_changed.connect(_refit_gm_pm_window_later)
			other.moved.connect(_refit_gm_pm_window_later)
	if _hotkey_bar != null:
		_hotkey_bar.fan_placed.connect(_refit_gm_pm_window_later)



func _gm_pm_position() -> Vector2:
	var hud: = _hud_rect()
	return Vector2(_gm_pm_left(), clampf(_gm_pm_top(), 0.0, maxf(hud.size.y - _gm_pm_window.size.y, 0.0)))


func _gm_pm_left() -> float:
	return _hud_rect().size.x - _gm_pm_window.size.x - _hud_right_reserve()




func _gm_pm_top() -> float:
	var hud: = _hud_rect()
	if _mobile_hud != null and _mobile_hud.active:
		var plan: = KoMobileHud.layout(_ui.design_size(), hud)
		var block: Rect2 = plan["top_right"]
		return block.end.y + float(plan["scale"]) * KoMobileHud.BUFF_GAP - hud.position.y
	if _party_window != null:
		return _party_window.size.y
	return 0.0





func _gm_pm_extra_height(top: float, left: float) -> float:
	if _mobile_hud != null and _mobile_hud.active:
		return 0.0
	var hud: = _hud_rect()
	var base: = _gm_pm_window.size.y - _gm_pm_window.extra_height
	var obstacles: Array[Rect2] = []
	if _hotkey_bar != null and _hotkey_bar.visible:
		if _hotkey_bar.fan:
			obstacles.append_array(_hotkey_bar.touch_rects())
		else:
			obstacles.append(_hotkey_bar.get_rect())
	for other: KoWindow in [_command_bar, _chat_window, _message_window, _chat_folded, _message_folded]:
		if other != null and other.visible:
			obstacles.append(other.get_rect())
	var local: Array[Rect2] = []
	for rect in obstacles:
		local.append(Rect2(rect.position - hud.position, rect.size))
	return KoGmPmWatchRules.pc_height(base, _gm_pm_window.body_height(), top, left, _gm_pm_window.size.x, hud.size.y, 
		local) - base


func _place_gm_pm_window() -> void :
	if _gm_pm_window != null and _ui != null:
		_gm_pm_window.set_extra_height(_gm_pm_extra_height(_gm_pm_top(), _gm_pm_left()))
		_gm_pm_window.position = _gm_pm_position() + _hud_rect().position



var _gm_pm_refit_pending: = false

func _refit_gm_pm_window_later() -> void :
	if _gm_pm_refit_pending:
		return
	_gm_pm_refit_pending = true
	_refit_gm_pm_window.call_deferred()



func _refit_gm_pm_window() -> void :
	_gm_pm_refit_pending = false
	if _gm_pm_window == null:
		return
	var at: = _gm_pm_window.position - _hud_rect().position
	_gm_pm_window.set_extra_height(_gm_pm_extra_height(at.y, at.x))

func _place_gm_pm_window_later() -> void :
	_place_gm_pm_window.call_deferred()

func _toggle_gm_pm_fold() -> void :
	_swap_folded(_gm_pm_window, _gm_pm_folded)



func _recv_gm_pm_watch(reader: PacketReader) -> void :
	if _gm_pm_window == null:
		return
	var sender: = reader.text1()
	var target: = reader.text1()
	var text: = reader.text2()
	_gm_pm_window.add_watch(sender, target, text)

func _swap_folded(full: KoWindow, folded: KoWindow) -> void :
	if full == null or folded == null:
		return

	var shown: = full.visible
	if shown:
		full.hide_no_sound()
		folded.visible = true
	else:
		folded.hide_no_sound()
		full.visible = true


func _layout_chat(screen: Vector2) -> void :
	if _chat_window == null:
		return






	var bar_height: = 0.0 if _command_bar == null else _command_bar.size.y - 5.0
	_ui.bind_post(_chat_window, Settings.WND_CHAT, _hud_rect().position
		+ Vector2(0.0, screen.y - _chat_window.size.y - bar_height - 1.0))

	_chat_window.set_ui_visible(true)

	_chat_window.set_resting_position(_chat_window.position)

	if _message_window != null:
		_message_window.position = Vector2(
			_chat_window.position.x + _chat_window.size.x, _chat_window.position.y)




	_follow_folded(_chat_window, _chat_folded)
	_follow_folded(_message_window, _message_folded)

func _follow_folded(full: KoWindow, folded: KoWindow) -> void :
	if full == null or folded == null:
		return
	var place: = func() -> void :
		folded.position = Vector2(full.position.x, 
			full.position.y + full.size.y - folded.size.y)
	place.call()
	full.item_rect_changed.connect(place)




func _dump_processing_nodes() -> void :
	if _user_avatars.is_empty():
		return
	var avatar: Node = _user_avatars.values()[0]
	var counts: = {}
	var total: = 0
	var pending: Array[Node] = [avatar]
	while not pending.is_empty():
		var node: Node = pending.pop_back()
		total += 1
		var marks: = ""
		if node.is_processing():
			marks += "P"
		if node.is_processing_internal():
			marks += "i"
		if node.is_physics_processing() or node.is_physics_processing_internal():
			marks += "f"
		var script: Script = node.get_script()
		var kind: = node.get_class() if script == null else script.resource_path.get_file()
		var key: = "%s[%s]" % [kind, marks]
		counts[key] = int(counts.get(key, 0)) + 1
		for child in node.get_children():
			pending.append(child)
	var parts: = PackedStringArray()
	for key in counts:
		parts.append("%s x%d" % [key, counts[key]])
	parts.sort()
	_write("OYUNCU DUGUMLERI toplam=%d (P betik, i motor ici, f fizik): %s" % [total, ", ".join(parts)])





func _dump_performance() -> void :
	_write("--- CIZIM BUTCESI --- esik=%d  nesne grubu=%d"
		%[int(_chr_lod_cull), 0 if _objects == null else _objects.get_child_count()])
	_dump_growth()


	var bounds: = [7.0, 16.0, 32.0, 48.0, 64.0, 128.0]
	var histogram: = [0, 0, 0, 0, 0, 0, 0]
	for group in [_user_avatars, _npc_avatars]:
		for id in group:
			var avatar = group[id]
			if not (avatar is KoCharacter):
				continue
			var character: = avatar as KoCharacter
			var radius: = maxf(maxf(character.joint_radius, 0.1) * character.scale.x, 0.1)
			var lod_value: = character.position.distance_to(_camera.global_position) * CHR_LOD_FOV / radius
			var bucket: = bounds.size()
			for index in bounds.size():
				if lod_value < float(bounds[index]):
					bucket = index
					break
			histogram[bucket] += 1
	_write("fLOD: <7=%d  <16=%d  <32=%d  <48=%d  <64=%d  <128=%d  >=128=%d"
		%histogram)
	_dump_processing_nodes()
	if not _cull_sweep.is_empty():
		_cull_sweep_index = (_cull_sweep_index + 1) % _cull_sweep.size()
		_chr_lod_cull = _cull_sweep[_cull_sweep_index]




func _dump_growth() -> void :
	var sample: = KoMemoryLog.engine_sample()
	_write("BUYUME dugum=%d nesne=%d kaynak=%d sahipsiz=%d kare=%.1f ms fizik=%.1f ms ses=%d"
		%[sample["nodes"], sample["objects"], sample["resources"], sample["orphans"], 
			Performance.get_monitor(Performance.TIME_PROCESS) * 1000.0, 
			Performance.get_monitor(Performance.TIME_PHYSICS_PROCESS) * 1000.0, 
			0 if SoundMgr == null else SoundMgr.get_child_count()])
	_write("BUYUME liste " + _growth_members_text())


func _growth_members_text() -> String:
	var sizes: Array = []
	for property in get_property_list():
		if int(property["usage"]) & PROPERTY_USAGE_SCRIPT_VARIABLE == 0:
			continue
		var value = get(property["name"])
		if value is Dictionary or value is Array:
			sizes.append([value.size(), property["name"]])
		elif value is Node and (value as Node).get_child_count() > 0:
			sizes.append([(value as Node).get_child_count(), str(property["name"]) + "/"])
	sizes.sort_custom( func(a, b): return a[0] > b[0])
	var parts: Array = []
	for index in mini(sizes.size(), 24):
		parts.append("%s=%d" % [sizes[index][1], sizes[index][0]])
	return " ".join(parts)






var _memory_watch: bool = Platform.watches_memory()


var _memory_since: = Time.get_ticks_usec()
var _memory_seen: = 0.0
var _memory_frames: = KoMemoryLog.Frames.new()
var _memory_dropped: = 0
var _memory_tick_usec: = 0
var _memory_long_events: = 0



var _memory_wall_last: = 0
var _memory_wall_max: = 0
var _memory_fx_drawn: = 0
var _memory_fx_skipped: = 0
var _memory_pending_max: = 0
var _memory_merge_mark: Array[int] = [KoCharacterMerge.built, KoCharacterMerge.built_usec]
var _memory_avatar_mark: = 0


var _memory_pk_before: = KoConnection.frames_in
var _memory_pk_last: = KoConnection.frames_in
var _memory_sampled: = false
var _memory_zone: = -1
var _memory_zone_at: = -1000000000.0

var _memory_pack_serial: = -1
var _memory_packs_kib: = 0


var _memory_net: Array[int] = [KoConnection.bytes_in, KoConnection.bytes_out, KoConnection.frames_in, 
	KoConnection.frames_out]
var _memory_js: = KoMemoryLog.NA
var _memory_fs: = KoMemoryLog.NA
var _memory_page: = ""
var _memory_ua_state: = "n/a"
var _memory_gl_probe: = "n/a"



func _memory_tick(delta: float) -> void :
	var start: = Time.get_ticks_usec()
	var now: = start / 1000000.0
	_memory_seen += delta
	var wall: = KoPerfMonitor.wall_interval(start, _memory_wall_last)
	_memory_wall_last = start
	_memory_pending_max = maxi(_memory_pending_max, _pending_bodies.size())
	if not Platform.is_background_hidden():
		var usec: = int(delta * 1000000.0)

		var draws: = RenderingServer.get_rendering_info(RenderingServer.RENDERING_INFO_TOTAL_DRAW_CALLS_IN_FRAME)
		_memory_frames.add(usec, draws)
		_memory_wall_max = maxi(_memory_wall_max, wall)
		if _fx != null:
			_memory_fx_drawn += _fx.budget_drawn
			_memory_fx_skipped += _fx.budget_skipped
		if usec > KoMemoryLog.STALL_FRAME_USEC and _memory_long_events < KoMemoryLog.LONG_EVENTS_PER_ROW:
			_memory_long_events += 1
			_memory_long_frame(now, usec, draws)
	_memory_pk_before = _memory_pk_last
	_memory_pk_last = KoConnection.frames_in
	_memory_sampled = false
	if Session.zone_id != _memory_zone:
		if _memory_zone >= 0:
			KoMemoryLog.event(now, "zone", "from=%d to=%d" % [_memory_zone, Session.zone_id])
		_memory_zone = Session.zone_id
		_memory_zone_at = now
	if Packs.mount_serial != _memory_pack_serial:
		_memory_pack_serial = Packs.mount_serial
		_memory_note_packs(now)
	_memory_tick_usec += Time.get_ticks_usec() - start
	if start - _memory_since >= int(Platform.WEB_MEMORY_SAMPLE_INTERVAL * 1000000.0):
		_memory_sample()


func _memory_long_frame(now: float, usec: int, draws: int) -> void :
	var flags: = PackedStringArray()
	if _memory_sampled:
		flags.append("sample")
	if Packs.transferring():
		flags.append("pack")
	if now - _memory_zone_at < KoMemoryLog.ZONE_FLAG_SECONDS:
		flags.append("zone")
	KoMemoryLog.event(now, "long", "ms=%.1f draws=%d pk=%d flags=%s" % [usec / 1000.0, draws, 
		_memory_pk_last - _memory_pk_before, "-" if flags.is_empty() else ",".join(flags)])


func _memory_note_packs(now: float) -> void :
	var sizes: = Packs.mounted_sizes()
	var total: = 0
	var parts: = PackedStringArray()
	for pack in sizes:
		total += int(sizes[pack])
		parts.append("%s=%d" % [pack, KoMemoryLog.kib(int(sizes[pack]))])
	_memory_packs_kib = KoMemoryLog.kib(total)
	KoMemoryLog.event(now, "packs", ("n=%d kib=%d %s" % [sizes.size(), _memory_packs_kib, " ".join(parts)]).strip_edges())



func _memory_sample() -> void :
	var start: = Time.get_ticks_usec()
	var now: = start / 1000000.0
	var web: = Platform.memory_log_sample()
	var memory: = Platform.web_memory()
	var probe: Dictionary = web["probe"] if web.get("probe") is Dictionary else {}
	var sample: = KoMemoryLog.engine_sample()
	var heap: = KoMemoryLog.kib(int(memory["heap"])) if int(memory["heap"]) > 0 else KoMemoryLog.NA
	var js: = KoMemoryLog.kib(int(memory["js"])) if int(memory["js"]) > 0 else KoMemoryLog.NA
	var fs: = KoMemoryLog.kib_or_na(int(web.get("fs", KoMemoryLog.NA)))
	var tex: = KoMemoryLog.kib(sample["texture"])
	var buf: = KoMemoryLog.kib(sample["buffer"])

	var budget: = Platform.memory_budget()
	var heap_mib: = maxi(heap, 0) >> 10
	var gpu_mib: = (tex + buf) >> 10
	KoMemoryLog.heap_base = Platform.memory_base(heap_mib, KoMemoryLog.heap_base, budget[0])
	KoMemoryLog.gpu_base = Platform.memory_base(gpu_mib, KoMemoryLog.gpu_base, budget[2])
	var level: = 0
	if in_world:
		level = Platform.memory_pressure(heap_mib, gpu_mib, budget, KoMemoryLog.heap_base, 
			KoMemoryLog.gpu_base, now - KoMemoryLog.trimmed_at)
	if level > 0:
		KoMemoryLog.heap_base = heap_mib
		KoMemoryLog.gpu_base = gpu_mib
		KoMemoryLog.trimmed_at = now
	_trim_caches(maxi(level, 1), "row")

	var span: = (start - _memory_since) / 1000
	var values: = {
		"t": Time.get_ticks_msec() / 1000, "span": span, 
		"untracked": maxi(span - int(_memory_seen * 1000.0), 0), "zone": Session.zone_id, 
		"heap": heap, "js": js, "fs": fs, "jspure": KoMemoryLog.NA if js < 0 or fs < 0 else js - fs, 
		"jslive": KoMemoryLog.kib_or_na(int(probe.get("ua_js", KoMemoryLog.NA))), 
		"uamem": KoMemoryLog.kib_or_na(int(probe.get("ua_total", KoMemoryLog.NA))), 
		"uaage": KoMemoryLog.NA if int(probe.get("ua_age_ms", KoMemoryLog.NA)) < 0 else int(probe["ua_age_ms"]) / 1000, 
		"packs": _memory_packs_kib, 
		"tex": tex, "buf": buf, "vid": KoMemoryLog.kib(sample["video"]), 
		"obj": sample["objects"], "node": sample["nodes"], "res": sample["resources"], 
		"users": users.size(), "npcs": npcs.size(), 
		"fx": 0 if _fx == null else _fx.active_count(), 
		"snd": 0 if SoundMgr == null else SoundMgr.get_child_count(), 
		"c_merge": KoCharacterMerge.mesh_count(), "c_mtex": KoMaterial.texture_count(), 
		"c_skins": 0 if _shadows == null else _shadows.skin_count(), 
		"trim": level, "dropped": _memory_dropped, 
		"gl_ids": int(web.get("gl_ids", KoMemoryLog.NA)), "wsbuf": int(web.get("wsbuf", KoMemoryLog.NA)), 
		"net_in": KoConnection.bytes_in - _memory_net[0], "net_out": KoConnection.bytes_out - _memory_net[1], 
		"pk_in": KoConnection.frames_in - _memory_net[2], "pk_out": KoConnection.frames_out - _memory_net[3], 
		"tick": _memory_tick_usec, 
		"fwall": KoMemoryLog.NA if _memory_frames.count == 0 else _memory_wall_max, 
		"fxbd": KoMemoryLog.NA if _memory_frames.count == 0 else roundi(float(_memory_fx_drawn) / _memory_frames.count), 
		"fxbs": KoMemoryLog.NA if _memory_frames.count == 0 else roundi(float(_memory_fx_skipped) / _memory_frames.count), 
		"mrg": KoCharacterMerge.built - _memory_merge_mark[0], 
		"mrgms": (KoCharacterMerge.built_usec - _memory_merge_mark[1]) / 1000, 
		"avq": _memory_pending_max, "avb": _avatar_built_total - _memory_avatar_mark, 
	}
	values.merge(_memory_frames.columns())
	values.merge(_memory_crowd())
	var caches: = KoSessionCache.sizes()
	for column in KoMemoryLog.COLUMNS:
		if column.begins_with("c_") and not values.has(column):
			values[column] = int(caches.get(column.substr(2), 0))

		elif (column.begins_with("gl_") and column != "gl_ids") or column in ["hid", "blur", "visn", "focn"]:
			values[column] = int(probe.get(column, KoMemoryLog.NA))
	var js_calls: = KoMemoryLog.take_js()
	values["jsc"] = js_calls[0]
	if int(js_calls[0]) > 0:
		KoMemoryLog.event(now, "js", js_calls[1])
	if _memory_js >= 0 and js >= 0 and _memory_js - js > KoMemoryLog.GC_DROP_KIB:
		KoMemoryLog.event(now, "gc", "js_mib=%d fs_mib=%d" % [(js - _memory_js) >> 10, 
			0 if fs < 0 or _memory_fs < 0 else (fs - _memory_fs) >> 10])
	var page_info: = Platform.perf_page_info()
	var page: = "" if page_info.is_empty() else "dpr=%s canvas=%s" % [page_info.get("dpr", "?"), page_info.get("canvas", "?")]
	if page != _memory_page and _memory_page != "":
		KoMemoryLog.event(now, "page", page)
	_memory_page = page
	_memory_ua_state = String(probe.get("ua_state", "n/a"))
	_memory_gl_probe = "n/a" if not Platform.is_web() else ("on" if not probe.is_empty() else "off")
	values["cost"] = Time.get_ticks_usec() - start
	KoMemoryLog.push(KoMemoryLog.row_of(values), Platform.WEB_MEMORY_SAMPLES)

	_memory_since = start
	_memory_seen = 0.0
	_memory_frames.reset()
	_memory_dropped = 0
	_memory_tick_usec = 0
	_memory_long_events = 0
	_memory_wall_max = 0
	_memory_fx_drawn = 0
	_memory_fx_skipped = 0
	_memory_pending_max = 0
	_memory_merge_mark = [KoCharacterMerge.built, KoCharacterMerge.built_usec]
	_memory_avatar_mark = _avatar_built_total
	_memory_net = [KoConnection.bytes_in, KoConnection.bytes_out, KoConnection.frames_in, KoConnection.frames_out]
	_memory_js = js
	_memory_fs = fs
	_memory_sampled = true



func _memory_crowd() -> Dictionary:
	var values: = {"shown": 0, "chrm": 0, "chrp": 0}
	for level in CHR_LOD_COUNT:
		values["lod%d" % level] = 0
	for group in [_user_avatars, _npc_avatars]:
		for id in group:
			var avatar = group[id]
			if not (avatar is Node3D and (avatar as Node3D).visible):
				continue
			values["shown"] += 1
			if avatar is KoCharacter:
				var character: = avatar as KoCharacter
				var counts: = character.body_draw_counts()
				values["chrm"] += counts.x
				values["chrp"] += counts.y
				values["lod%d" % clampi(character.lod(), 0, CHR_LOD_COUNT - 1)] += 1
	values["chrd"] = int(values["chrm"]) + int(values["chrp"])
	return values




func _trim_caches(level: int, where: String) -> void :
	if Platform.session_cache_idle_msec(level) < 0:
		return

	if _fx != null:
		_fx.before_cache_trim(level)
	var before: = KoSessionCache.sizes()
	KoSessionCache.trim_all(level)
	var after: = KoSessionCache.sizes()
	var dropped: = {}
	for cache_name in before:
		dropped[cache_name] = int(before[cache_name]) - int(after.get(cache_name, 0))
	dropped["merge"] = KoCharacterMerge.prune_meshes(level)
	dropped["mtex"] = KoMaterial.prune_textures()

	if _shadows != null:
		dropped["skins"] = _shadows.trim_skins()
	if _memory_watch:
		_memory_note_trim(level, where, dropped)


func _memory_note_trim(level: int, where: String, dropped: Dictionary) -> void :
	var total: = 0
	var parts: = PackedStringArray()
	for cache_name in dropped:
		if int(dropped[cache_name]) > 0:
			total += int(dropped[cache_name])
			parts.append("%s=%d" % [cache_name, dropped[cache_name]])
	_memory_dropped += total
	if total > 0:
		KoMemoryLog.event(Time.get_ticks_usec() / 1000000.0, "trim", "level=%d where=%s dropped=%d %s" % [level, where, 
			total, " ".join(parts)])




func _memory_command(name: String, parts: PackedStringArray) -> bool:
	if not _memory_watch or name != "mem":
		return false
	if parts.size() >= 2 and parts[1].to_lower() != "save":
		_system_message("/mem or /mem save", NOTICE_COLOR)
		return true
	_memory_sample()
	var history: = KoMemoryLog.rows()
	if parts.size() < 2:
		for line in KoMemoryLog.summary_lines(history[history.size() - 1], history):
			_system_message(line, NOTICE_COLOR)
		return true

	var date: = Time.get_datetime_dict_from_system()
	var saved: = Platform.save_client_file("ko-memory-%04d%02d%02d-%02d%02d.txt" % [date.year, date.month, 
		date.day, date.hour, date.minute], 
		KoMemoryLog.file_text(_memory_header(), history, KoMemoryLog.events(), _growth_members_text()).to_utf8_buffer(), 
		"text/plain")
	_system_message("Memory record saved: " + saved if saved != "" else "Memory record could not be saved", 
		NOTICE_COLOR)
	return true



func _memory_header() -> Dictionary:
	var limits: = PackedStringArray()
	for cache_name in Platform.WEB_CACHE_LIMITS:
		limits.append("%s:%d" % [cache_name, Platform.session_cache_limit(cache_name)])
	var header: = {"build": Packs.build_id(), "engine": Engine.get_version_info()["string"], 
		"mobile": int(Platform.mobile_browser()), "budget_mib": Platform.memory_budget(), 
		"interval_s": int(Platform.WEB_MEMORY_SAMPLE_INTERVAL), "rows_kept": Platform.WEB_MEMORY_SAMPLES, 
		"cache_limits": " ".join(limits), "cache_idle_ms": Platform.WEB_CACHE_IDLE_MSEC, 
		"jslive_state": _memory_ua_state, "gl_probe": _memory_gl_probe}
	var page: = Platform.perf_page_info()
	if not page.is_empty():
		header["dpr"] = page.get("dpr", "")
		header["canvas"] = page.get("canvas", "")
	header.merge(Platform.client_info())
	return header




func _perf_command(name: String, parts: PackedStringArray) -> bool:
	if name != KoPerfMonitor.COMMAND:
		return false
	match KoPerfMonitor.command_action(parts):
		KoPerfMonitor.ACTION_TOGGLE:
			_perf_set( not KoPerfMonitor.on)
			_system_message("Performance monitor on (/perf save writes the last 10 s)" if KoPerfMonitor.on
				else "Performance monitor off", NOTICE_COLOR)
		KoPerfMonitor.ACTION_SAVE:
			if _perf == null:
				_system_message("Performance monitor is off: /perf", NOTICE_COLOR)
			else:
				var saved: = _perf.save()
				_system_message("Performance record saved: " + saved if saved != ""
					else "Performance record could not be saved", NOTICE_COLOR)
		KoPerfMonitor.ACTION_SHIM_ON:
			_system_message(KoPerfMonitor.shim_message(Platform.set_scissor_shim(true)), NOTICE_COLOR)
		KoPerfMonitor.ACTION_SHIM_OFF:
			_system_message(KoPerfMonitor.shim_message(Platform.set_scissor_shim(false)), NOTICE_COLOR)
		_:
			_system_message("/perf, /perf save or /perf shim on|off", NOTICE_COLOR)
	return true


func _on_whisper_sent(target_name: String, message: String) -> void :
	_whisper_send(target_name, message)



func _on_chat_requested(chat_type: int, message: String) -> void :
	if chat_type == Op.CHAT_PRIVATE:
		_whisper_send(_whisper_server_target, message)
	else:
		send_chat(chat_type, message)







func _whisper_send(target_name: String, message: String) -> void :
	if target_name == "":
		_system_message(GameData.text(IDS_WHISPER_HOW_TO), NOTICE_COLOR)
		return
	var bytes: = KoText.encode(message)
	if bytes.is_empty() or bytes.size() >= 128:
		return

	if _whisper_server_target.to_lower() != target_name.to_lower():
		send_chat_target(target_name, false)
	send_chat(Op.CHAT_PRIVATE, message)

	var window: = _whisper_open(target_name)
	if window == null:
		return
	_whisper_activate(window)
	window.append_line(message, true)




func _on_private_pressed() -> void :
	if target_id == my_id or not users.has(target_id):
		return
	var target_name: = str(users[target_id].get("name", ""))
	if target_name != "":
		send_chat_target(target_name)





func _whisper_recv_chat_msg(sender_id: int, sender: String, line: String) -> void :
	if sender_id == my_id or sender == "":
		return
	_whisper_true_name(sender)
	var window: = _whisper_open(sender)
	if window == null:
		return
	if not window.is_open():
		if not window.visible:
			window.minimize()
		window.blink_start()

	window.append_line(KoWhisperWindow.body_of(sender, line), false)




func _whisper_true_name(true_name: String) -> void :
	whisper_retitle(_whisper_windows, true_name)



static func whisper_retitle(windows: Dictionary, true_name: String) -> bool:
	var window: KoWhisperWindow = windows.get(true_name.to_lower())
	if window == null or true_name == "" or window.target == true_name:
		return false
	window.set_target(true_name)
	return true



func _whisper_target_confirmed(target_name: String) -> void :
	if _whisper_open_on_confirm != target_name.to_lower():
		return
	_whisper_open_on_confirm = ""
	var window: = _whisper_open(target_name)
	if window != null:
		_whisper_activate(window)




func _whisper_activate(window: KoWhisperWindow) -> void :
	for other: KoWhisperWindow in _whisper_windows.values():
		if other != window and other.is_open():
			other.minimize()
	var at: = _whisper_box_position
	if at == Vector2.INF:
		at = whisper_box_origin(_hud_rect().size, window.form.size) + _hud_rect().position
	window.restore(at)
	_ui.set_focused(window)


func _whisper_typing() -> bool:
	for window: KoWhisperWindow in _whisper_windows.values():
		if window.is_typing():
			return true
	return false




func _whisper_open(target_name: String) -> KoWhisperWindow:
	var key: = target_name.to_lower()
	if key == "" or _ui == null:
		return null
	if _whisper_windows.has(key):
		return _whisper_windows[key]

	if _whisper_windows.size() >= WHISPER_WINDOW_MAX:
		_whisper_remove(whisper_window_to_drop(_whisper_order, func(name: String) -> bool:
			return (_whisper_windows[name] as KoWhisperWindow).has_unread()))

	var window: = KoWhisperWindow.create(Session.nation)
	if window == null:
		return null


	var used: Dictionary = {}
	for other: KoWhisperWindow in _whisper_windows.values():
		used[int(other.get_meta("bar_slot", 0))] = true
	var slot: = 0
	while used.has(slot):
		slot += 1
	window.set_meta("bar_slot", slot)


	var hud: = _hud_rect()
	window.bar_position = whisper_bar_slot_position(slot, hud.size, window.bar_size(), 
		window.form.size) + hud.position
	window.message_sent.connect(_on_whisper_sent)
	window.session_closed.connect( func(_closed: String) -> void : _whisper_remove(key))
	window.open_requested.connect(_whisper_activate.bind(window))
	window.open_moved.connect( func(at: Vector2) -> void : _whisper_box_position = at)
	_ui.add_window(window, FOCUS_UNABLE | HIDE_UNABLE, window.bar_position)
	window.set_target(target_name)
	window.visible = false

	_whisper_windows[key] = window
	_whisper_order.append(key)
	return window


func _whisper_remove(key: String) -> void :
	var window: KoWhisperWindow = _whisper_windows.get(key)
	_whisper_windows.erase(key)
	_whisper_order.erase(key)
	if window != null:
		window.queue_free()



static func whisper_window_to_drop(order: Array, unread: Callable) -> String:
	for name: String in order:
		if not unread.call(name):
			return name
	return "" if order.is_empty() else str(order[0])



static func whisper_box_origin(screen: Vector2, box: Vector2) -> Vector2:
	return Vector2(floorf(screen.x / 4.0), maxf(screen.y - box.y - 220.0, 0.0))





static func whisper_bar_slot_position(slot: int, screen: Vector2, bar: Vector2, 
		box: Vector2) -> Vector2:
	var origin: = whisper_box_origin(screen, box)
	var pitch: = bar + Vector2(WHISPER_BAR_GAP, WHISPER_BAR_GAP)
	var top: = floorf(screen.y * WHISPER_BAR_TOP)
	var rows: = maxi(1, int(floorf((origin.y - top) / pitch.y)))
	var columns: = maxi(1, int(floorf((screen.x - origin.x) / pitch.x)))
	var column: = (slot / rows) % columns
	var row: = slot % rows
	var at: = Vector2(origin.x + column * pitch.x, origin.y - (row + 1) * pitch.y)
	return Vector2(clampf(at.x, 0.0, maxf(screen.x - bar.x, 0.0)), 
		clampf(at.y, 0.0, maxf(screen.y - bar.y, 0.0)))




func _invite_target_to_clan() -> void :
	if knights_duty != Op.KNIGHTS_DUTY_CHIEF\
	and knights_duty != Op.KNIGHTS_DUTY_VICECHIEF:
		return

	send_knights_admit(target_id)



func send_knights_remove(member_name: String) -> void :
	var writer: = PacketWriter.new(Op.WIZ_KNIGHTS_PROCESS)
	writer.u8(Op.N3_SP_KNIGHTS_MEMBER_REMOVE)
	writer.text2(member_name)
	Net.send(writer)


func send_knights_appoint(member_name: String) -> void :
	var writer: = PacketWriter.new(Op.WIZ_KNIGHTS_PROCESS)
	writer.u8(Op.N3_SP_KNIGHTS_APPOINT_VICECHIEF)
	writer.text2(member_name)
	Net.send(writer)






const CLAN_HANDOVER_BOX: = "clan_handover"

var _clan_handover_choice: = ""


func send_knights_handover_list() -> void :
	Net.send(KoClanHandoverRules.list_request())


func send_knights_handover(member_name: String) -> void :
	Net.send(KoClanHandoverRules.handover_request(member_name))


func _recv_knights_handover_list(reader: PacketReader) -> void :
	var answer: = KoClanHandoverRules.read_list(reader)
	_write("Klan devri: liste sonuc=%d kayit=%d oyunda=%d" % [int(answer["result"]), int(answer["on_record"]), 
		(answer["names"] as Array).size()])
	if _clan_handover_window != null:
		_clan_handover_window.show_answer(answer, KNIGHTS_FAIL_TEXTS)



func _on_clan_handover_chosen(member_name: String) -> void :
	_clan_handover_choice = member_name
	_ask(CLAN_HANDOVER_BOX, KoClanHandoverRules.confirm_text(member_name), KoMessageBox.MB_YESNO)
	if _messages != null and _messages.latest != null and _messages.latest.behaviour == CLAN_HANDOVER_BOX:
		_messages.latest.set_word_wrap(true)

func _clan_handover_confirmed() -> void :
	if _clan_handover_choice == "":
		return
	var member_name: = _clan_handover_choice
	_clan_handover_choice = ""
	send_knights_handover(member_name)


func _recv_knights_handover(reader: PacketReader) -> void :
	var result: = reader.u8()
	if result == Op.N3_SP_KNIGHTS_COMMON_SUCCESS:
		return
	_system_message(GameData.text(KoClanHandoverRules.TEXT_FAILED).strip_edges(), NOTICE_COLOR)
	_output_knights_failure(result, reader, KoClanHandoverRules.FAIL_TEXTS)











const EXIT_TIME_AFTER_BATTLE: = 10

enum ExitType{NONE, CHR_SELECT, QUIT}

const EXIT_MESSAGE_COLOR: = Color(1.0, 0.0, 0.0)

var _exit_timer: = -1.0
var _exit_canceled: = false
var _exit_type: ExitType = ExitType.NONE

var _exit_time_remaining: = EXIT_TIME_AFTER_BATTLE


const DATA_SAVE_INTERVAL: = 1200.0

const HELP_TIP_INTERVAL: = 20.0
const HELP_TIP_LEVEL_LIMIT: = 12

const HELP_TIP_COLOR: = Color(1.0, 1.0, 0.0)

const HELP_TIP_COUNT: = 33


const SPEED_CHECK_INTERVAL: = 10.0

const CONTINUE_MSG_INTERVAL: = 5.0




func _tick_main_timers() -> void :
	var now: = float(Time.get_ticks_msec()) / 1000.0
	if Session.main_tick_prev < 0.0:
		Session.main_tick_prev = now
	var elapsed: = now - Session.main_tick_prev
	Session.main_tick_prev = now

	_tick_exit_after_battle(elapsed)

	Session.data_save_elapsed += elapsed
	Session.speed_check_elapsed += elapsed
	Session.help_tip_elapsed += elapsed
	Session.continue_msg_elapsed += elapsed
	Session.request_game_save += elapsed


	if Session.data_save_elapsed > DATA_SAVE_INTERVAL:
		Session.data_save_elapsed = 0.0
		Net.send(PacketWriter.new(Op.WIZ_DATASAVE))
		if _debug_skill:
			_write("KAYIT otomatik")


	if Session.speed_check_elapsed > SPEED_CHECK_INTERVAL:
		Session.speed_check_elapsed = 0.0
		_send_speed_check(false)


	if Session.continue_msg_elapsed > CONTINUE_MSG_INTERVAL:
		Session.continue_msg_elapsed = 0.0
		if _chat_window != null:
			_chat_window.show_continue()



	if my_level < HELP_TIP_LEVEL_LIMIT\
	and Session.help_tip_elapsed > HELP_TIP_INTERVAL:
		Session.help_tip_elapsed = 0.0
		_system_message(GameData.text(IDS_HELP_TIP_ALL), HELP_TIP_COLOR)
		_system_message(GameData.text(
			IDS_HELP_TIP1 + randi() % HELP_TIP_COUNT), HELP_TIP_COLOR)





func _tick_exit_after_battle(elapsed: float) -> void :
	if _exit_canceled and _exit_timer != -1.0:
		if _exit_timer < float(EXIT_TIME_AFTER_BATTLE):
			_exit_timer += elapsed
		else:
			_exit_timer = -1.0
			_exit_canceled = false

	if _exit_type == ExitType.NONE:
		return

	var remaining: = int(EXIT_TIME_AFTER_BATTLE - _exit_timer)
	if _exit_time_remaining <= remaining:
		return

	_exit_time_remaining = remaining
	_chat_message(GameData.text(IDS_EXITING_GAME_IN_X_SECONDS) % remaining, 
		EXIT_MESSAGE_COLOR)
	if _debug_skill:
		_write("CIKIS kalan=%d tur=%d" % [remaining, _exit_type])

	if remaining > 0:
		return

	if _exit_type == ExitType.QUIT:
		_quit_game()
	elif _exit_type == ExitType.CHR_SELECT:
		_exit_type = ExitType.NONE
		_exit_time_remaining = EXIT_TIME_AFTER_BATTLE
		_exit_canceled = false
		_exit_timer = -1.0
		_return_to_character_select()



func _battle_delays_exit() -> void :
	_exit_canceled = true
	_exit_timer = 0.0

	if _exit_type == ExitType.NONE:
		return

	_exit_type = ExitType.NONE
	_exit_time_remaining = EXIT_TIME_AFTER_BATTLE
	_chat_message(GameData.text(IDS_EXITING_GAME_CANCELED), EXIT_MESSAGE_COLOR)
	if _debug_skill:
		_write("CIKIS iptal (vurus)")







func _send_speed_check(init: bool) -> void :
	var writer: = PacketWriter.new(Op.WIZ_SPEEDHACK_CHECK)
	writer.u8(1 if init else 0)
	writer.f32(float(Time.get_ticks_msec()) / 1000.0)
	Net.send(writer)
	if _debug_skill:
		_write("HIZ %s (%.1f sn)" % ["taban" if init else "denetim", 
			float(Time.get_ticks_msec()) / 1000.0])




const GAME_SAVE_INTERVAL: = 300.0

func send_game_save() -> void :
	if Session.request_game_save <= GAME_SAVE_INTERVAL:
		_system_message(GameData.text(IDS_DELAY_GAME_SAVE) % 5, NOTICE_COLOR)
		return

	Session.request_game_save = 0.0
	Net.send(PacketWriter.new(Op.WIZ_DATASAVE))
	_system_message(GameData.text(IDS_REQUEST_GAME_SAVE), NOTICE_COLOR)




func _gesture_command(name: String) -> void :
	for index in 3:
		if name == GameData.text(IDS_CMD_GREETING + index).to_lower():
			send_gesture(1 + index)
			return
		if name == GameData.text(IDS_CMD_PROVOKE + index).to_lower():
			send_gesture(11 + index)
			return



func _send_recruit_party_state() -> void :
	var writer: = PacketWriter.new(Op.WIZ_STATE_CHANGE)
	writer.u8(Op.SP_STATE_CHANGE_RECRUIT_PARTY)
	writer.i16(RECRUIT_PARTY_SEEKING if need_party else RECRUIT_PARTY_OFF)
	Net.send(writer)




func send_gesture(action: int) -> void :
	if _moving or sitting or dead or not (_player is KoCharacter)\
	or (_player as KoCharacter).action_state != KoCharacter.ActionState.BASIC:
		return

	var writer: = PacketWriter.new(Op.WIZ_STATE_CHANGE)
	writer.u8(Op.SP_STATE_CHANGE_ACTION)
	writer.i16(action)
	Net.send(writer)



const ANI_GREETING0: = 104
const ANI_WAR_CRY1: = 108




func _recv_user_state(reader: PacketReader) -> void :
	var id: = reader.i16()
	var sub: = reader.u8()
	var state: = reader.i32()




	if sub == Op.SP_STATE_CHANGE_PARTY_LEADER:
		if id == my_id:
			_my_party_leader = state != 0
		elif users.has(id):
			users[id]["party_leader"] = 1 if state != 0 else 0
		else:
			return
		_refresh_party_mark(id)
		return


	if sub == Op.SP_STATE_CHANGE_NP_RANK:
		var total: = KoNpRankRules.total_rank_of(state)
		var monthly: = KoNpRankRules.monthly_rank_of(state)
		if id == my_id:
			my_np_total_rank = total
			my_np_monthly_rank = monthly
		elif users.has(id):
			users[id]["knights_rank"] = total
			users[id]["personal_rank"] = monthly
		else:
			return
		_refresh_rank_symbol(id)
		return



	if sub == Op.SP_STATE_CHANGE_KING_RANK:
		var rank_owner: Node3D = null
		if id == my_id:
			my_rank = state
			rank_owner = _player
			if _inventory_model != null:
				_inventory_model.set_rank(state)
		elif users.has(id):
			users[id]["rank"] = state
			rank_owner = _built_avatar_of(id)
		else:
			return
		if rank_owner is KoCharacter:
			(rank_owner as KoCharacter).set_rank(state)
		return


	if sub == Op.SP_STATE_CHANGE_GENIE:
		if id != my_id and users.has(id):
			users[id]["genie"] = 1 if state != 0 else 0
		if _debug_skill:
			print("GENIE isaret: id ", id, " durum ", state, " plaka ", _nameplates.has(id))
		_refresh_genie_mark(id)
		return



	if sub == Op.SP_STATE_CHANGE_INVISIBILITY:
		if id == my_id:
			_my_stealth_state = state


			if state != 0:
				_stop_auto_attack()
		elif users.has(id):
			users[id]["invisibility"] = state
			_stealth_view_ids[id] = true
		else:
			return
		if _debug_skill:
			_write("GIZLENME id=%d durum=%d" % [id, state])
		_tick_stealth_view()
		return



	if sub == Op.SP_STATE_CHANGE_VISIBLE:
		if not KoOperatorVisibilityRules.is_valid_request(state):
			return
		var operator_hidden: = KoOperatorVisibilityRules.is_hidden_value(state)
		if id == my_id:
			_my_operator_hidden = operator_hidden
			_system_message(GameData.text(KoOperatorVisibilityRules.state_text(operator_hidden)), 
				NOTICE_COLOR)
		elif users.has(id):
			users[id]["operator_hidden"] = operator_hidden
		else:
			return
		if _debug_skill:
			_write("YONETICI id=%d gizli=%s cizim=%d" % [id, str(operator_hidden), _operator_drawn(id)])
		_apply_operator_view(id)
		return

	var avatar: Node3D = _player if id == my_id else _user_avatars.get(id)
	if not avatar is KoCharacter:
		return

	var character: = avatar as KoCharacter
	match sub:
		Op.SP_STATE_CHANGE_SITDOWN:

			if id == my_id:
				return


			match state:
				1:
					character.stand_up()
				2:
					character.sit_down()
				3:
					character.play_dying_action()
		Op.SP_STATE_CHANGE_SIZE:



			character.apply_abnormal(state)
			if _debug_skill:
				_write("ANORMAL id=%d durum=%d paridama=%.2f" % [id, state, 
					character.flicker_factor()])
		Op.SP_STATE_CHANGE_RECRUIT_PARTY:



			var info: = ""
			match state:
				RECRUIT_PARTY_OFF:
					pass
				RECRUIT_PARTY_SEEKING:
					info = recruit_party_text()
				_:
					return
			if id != my_id:
				users[id]["party_info"] = info
			var plate: KoNameplate = _nameplates.get(id)
			if plate != null:
				plate.set_info(info, INFO_RECRUIT_COLOR, KoPlayerNameToggleRules.Line.RECRUIT)
		Op.SP_STATE_CHANGE_ACTION:
			_play_gesture(character, state)



func _play_gesture(character: KoCharacter, state: int) -> void :
	if state >= 1 and state <= 3:
		character.queue_animation(ANI_GREETING0 + state - 1, true)
	elif state >= 11 and state <= 13:
		character.queue_animation(ANI_WAR_CRY1 + state - 11, true)



var _loading_screen: KoLoadingScreen

func _show_loading(info: String, percent: int) -> void :
	if _loading_screen == null:
		_loading_screen = KoLoadingScreen.create(Session.nation, 
			Session.victory_nation)
		if _loading_screen == null:
			return



		_loading_screen.position = ((
			_ui.design_size() - _loading_screen.size) * 0.5).floor()
		_ui.message_layer.add_child(_loading_screen)

	_ui.message_layer.move_child(_loading_screen, -1)
	_loading_screen.show_progress(info, percent)

func _hide_loading() -> void :
	if _loading_screen != null:
		_loading_screen.finish()



var _level_guide: KoLevelGuide
var _shopping_mall_window: KoShoppingMallWindow
var _guide_window: KoGuideWindow
var _drop_search_window: KoDropSearchWindow
var _event_schedule_window: KoEventScheduleWindow

var _event_countdown_list: KoEventCountdownList

func _toggle_level_guide() -> void :
	if _level_guide == null:
		_level_guide = KoLevelGuide.create(Session.nation)
		if _level_guide == null:
			return

		_level_guide.level_limit_warning.connect( func(limit: int):
			_ask("", GameData.text(KoLevelGuide.IDS_QUEST_SEARCH_LEVEL_ERROR)
				%limit, KoMessageBox.MB_OK))

		_add_hud_window(_level_guide, POS_RIGHT, Vector2(
			_hud_rect().size.x - _level_guide.size.x, 10))

	if _level_guide.visible:
		_level_guide.close()
		return

	_level_guide.open_for(my_level, my_class)




var _help_window: KoHelpWindow

func _toggle_help() -> void :
	if _help_window != null:
		_help_window.toggle()





func _quit_game() -> void :
	_release_sound()
	KoEndingDisplay.quit_game(_ui, Session.nation)








const IDS_SIEGE_SCHEDULE_MAIN_WAR: = 10101
const IDS_SIEGE_SCHEDULE_GUERRILLA_WAR: = 10102
const IDS_SIEGE_SCHEDULE_REGISTRATION: = 13200
const IDS_SIEGE_NEED_KNIGHTS: = 10210
const IDS_SIEGE_CANNOT_SIGN_UP_NOW: = 10211
const IDS_SIEGE_NOT_CHIEF: = 10212
const IDS_SIEGE_OWNER_CANNOT_SIGN_UP: = 10213
const IDS_SIEGE_BASE_NO_SLOT: = 10218
const IDS_SIEGE_BASE_NOT_NOW: = 10219
const IDS_SIEGE_BASE_NOT_WAR_ZONE: = 10220
const IDS_SIEGE_TAX_FMT_CONFIRM_MORADON: = 10223
const IDS_SIEGE_TAX_FMT_CONFIRM_DELOS: = 10225
const IDS_SIEGE_TAX_FMT_CONFIRM_DUNGEON: = 10227
const IDS_SIEGE_TAX_FMT_COLLECTED_TOTAL: = 10228
const IDS_SIEGE_TAX_EMPTY_COINS_FIRST: = 10229
const IDS_SIEGE_TAX_RATE_NOT_ALLOWED: = 10230
const IDS_SIEGE_TAX_FMT_COLLECTED: = 10231
const IDS_SIEGE_TAX_FMT_CHANGED_MORADON: = 10232
const IDS_SIEGE_TAX_FMT_CHANGED_DELOS: = 10233
const IDS_SIEGE_TAX_FMT_CHANGED_DUNGEON: = 10234
const IDS_SIEGE_TAX_NONE: = 10235
const IDS_SIEGE_FMT_CANCEL_CHALLENGE: = 10236
const IDS_SIEGE_TAX_FMT_COLLECT_CONFIRM: = 11379


const SIEGE_RESULT_TEXTS: = {
	Op.SIEGE_RESULT_NEED_KNIGHTS: IDS_SIEGE_NEED_KNIGHTS, 
	Op.SIEGE_RESULT_NOT_CHIEF: IDS_SIEGE_NOT_CHIEF, 
	Op.SIEGE_RESULT_OWNER_CANNOT: IDS_SIEGE_OWNER_CANNOT_SIGN_UP, 
	Op.SIEGE_RESULT_NOT_ENOUGH_COIN: IDS_COUNTABLE_ITEM_BUY_NOT_ENOUGH_MONEY, 
	Op.SIEGE_RESULT_BASE_ALREADY_BUILT: IDS_SIEGE_BASE_NOT_NOW, 
	Op.SIEGE_RESULT_BASE_NOT_PHASE: IDS_SIEGE_BASE_NOT_NOW, 
	Op.SIEGE_RESULT_BASE_NOT_PARTICIPANT: IDS_SIEGE_BASE_NOT_WAR_ZONE, 
	Op.SIEGE_RESULT_BASE_NO_SLOT: IDS_SIEGE_BASE_NO_SLOT, 
	Op.SIEGE_RESULT_BASE_BAD_POSITION: IDS_SIEGE_BASE_NO_SLOT, 
	Op.SIEGE_RESULT_TAX_RATE_INVALID: IDS_SIEGE_TAX_RATE_NOT_ALLOWED, 
	Op.SIEGE_RESULT_TAX_EMPTY_FIRST: IDS_SIEGE_TAX_EMPTY_COINS_FIRST, 
	Op.SIEGE_RESULT_TAX_NONE: IDS_SIEGE_TAX_NONE, 
}


const SIEGE_TAX_CONFIRM_TEXTS: = {
	Op.SIEGE_TAX_MORADON: IDS_SIEGE_TAX_FMT_CONFIRM_MORADON, 
	Op.SIEGE_TAX_DELOS: IDS_SIEGE_TAX_FMT_CONFIRM_DELOS, 
	Op.SIEGE_TAX_DUNGEON: IDS_SIEGE_TAX_FMT_CONFIRM_DUNGEON, 
}


const SIEGE_TAX_CHANGED_TEXTS: = {
	Op.SIEGE_TAX_MORADON: IDS_SIEGE_TAX_FMT_CHANGED_MORADON, 
	Op.SIEGE_TAX_DELOS: IDS_SIEGE_TAX_FMT_CHANGED_DELOS, 
	Op.SIEGE_TAX_DUNGEON: IDS_SIEGE_TAX_FMT_CHANGED_DUNGEON, 
}


const SIEGE_SCHEDULE_TEXTS: = {
	Op.SIEGE_SCHEDULE_ROW_MAIN: IDS_SIEGE_SCHEDULE_MAIN_WAR, 
	Op.SIEGE_SCHEDULE_ROW_GUERRILLA: IDS_SIEGE_SCHEDULE_GUERRILLA_WAR, 
	Op.SIEGE_SCHEDULE_ROW_REGISTRATION: IDS_SIEGE_SCHEDULE_REGISTRATION, 
}




const TAX_INFO_NOTICE: = 0
const TAX_INFO_TARIFF: = 1
const TAX_INFO_COLLECT: = 2

var _siege_menu_war: KoSiegeMenu
var _siege_menu_admin: KoSiegeMenu
var _siege_menu_tariff: KoSiegeMenu
var _siege_menu_cape: KoSiegeMenu
var _siege_petition: KoSiegePetition
var _siege_union: KoSiegeUnion
var _siege_schedule: KoSiegeSchedule
var _siege_tax_rate: KoSiegeTaxRate
var _siege_tax_collect: KoSiegeTaxNotice
var _siege_tax_info: KoSiegeTaxNotice
var _catapult_window: KoCatapultWindow


var _siege_npc_id: = -1

var _siege_can_apply: = false
var _siege_fee: = 0

var _moradon_tariff: = 0
var _delos_tariff: = 0
var _dungeon_charge: = 0
var _moradon_tax: = 0
var _delos_tax: = 0
var _tax_info_purpose: = TAX_INFO_NOTICE


var _pending_tax_kind: = Op.SIEGE_TAX_MORADON
var _pending_tax_value: = 0

var _ally_requester_id: = -1

func _build_siege_windows(screen: Vector2) -> void :


	_siege_menu_war = KoSiegeMenu.create(Session.nation, "csw_npc", 
		KoSiegeMenu.KIND_WAR, PackedStringArray(
			["btn_request", "btn_schedule", "btn_sudden", "btn_close"]))
	_siege_menu_admin = KoSiegeMenu.create(Session.nation, "csw_admin", 
		KoSiegeMenu.KIND_ADMIN, PackedStringArray(
			["btn_taxchange", "btn_taxcollection", "btn_administration", 
				"btn_close"]))
	_siege_menu_tariff = KoSiegeMenu.create(Session.nation, "csw_tax", 
		KoSiegeMenu.KIND_TARIFF, PackedStringArray(
			["btn_moradon", "btn_delos", "btn_Dungeon", "btn_close"]))
	_siege_menu_cape = KoSiegeMenu.create(Session.nation, "csw_cape_list", 
		KoSiegeMenu.KIND_CAPE, 
		PackedStringArray(["btn_mantle", "btn_application", "btn_close"]))

	for menu in [_siege_menu_war, _siege_menu_admin, _siege_menu_tariff, 
			_siege_menu_cape]:
		if menu != null:
			menu.entry_selected.connect(_on_siege_menu_selected)
			_add_hud_window(menu, SHOW_ME_ALONE | USER_MOVE_HIDE, 
				_centered(screen, menu))

	_siege_petition = KoSiegePetition.create(Session.nation)
	if _siege_petition != null:
		_siege_petition.apply_requested.connect(
			send_siege.bind(Op.SIEGE_APPLY))
		_siege_petition.cancel_requested.connect(_request_challenge_cancel)
		_siege_petition.castle_keep_requested.connect(
			send_siege.bind(Op.SIEGE_CASTLE_KEEP_LIST))
		_add_hud_window(_siege_petition, SHOW_ME_ALONE | USER_MOVE_HIDE, 
			_centered(screen, _siege_petition))

	_siege_union = KoSiegeUnion.create(Session.nation)
	if _siege_union != null:
		_siege_union.challenger_list_requested.connect(
			send_siege.bind(Op.SIEGE_CHALLENGER_LIST))
		_siege_union.refresh_requested.connect(
			send_siege.bind(Op.SIEGE_CASTLE_KEEP_LIST))
		_add_hud_window(_siege_union, SHOW_ME_ALONE | USER_MOVE_HIDE, 
			_centered(screen, _siege_union))

	_siege_schedule = KoSiegeSchedule.create(Session.nation)
	if _siege_schedule != null:
		_siege_schedule.refresh_requested.connect(
			send_siege.bind(Op.SIEGE_SCHEDULE))
		_add_hud_window(_siege_schedule, SHOW_ME_ALONE | USER_MOVE_HIDE, 
			_centered(screen, _siege_schedule))

	_siege_tax_rate = KoSiegeTaxRate.create(Session.nation)
	if _siege_tax_rate != null:
		_siege_tax_rate.value_confirmed.connect(_request_tax_change)
		_add_hud_window(_siege_tax_rate, SHOW_ME_ALONE | USER_MOVE_HIDE, 
			_centered(screen, _siege_tax_rate))

	_siege_tax_collect = KoSiegeTaxNotice.create(Session.nation, 
		"csw_tax_collection", KoSiegeTaxNotice.KIND_COLLECT, 
		"text_tax", "btn_levy", "btn_cancel")
	_siege_tax_info = KoSiegeTaxNotice.create(Session.nation, 
		"csw_tax_rate_msg", KoSiegeTaxNotice.KIND_INFO, 
		"text_warfareTax", "btn_alteration", "btn_ok")

	for notice in [_siege_tax_collect, _siege_tax_info]:
		if notice != null:
			notice.action_requested.connect(_on_tax_notice_action)
			_add_hud_window(notice, SHOW_ME_ALONE | USER_MOVE_HIDE, 
				_centered(screen, notice))




	_catapult_window = KoCatapultWindow.create(Session.nation)
	if _catapult_window != null:
		_catapult_window.cancel_requested.connect(send_cancel_transformation)
		_add_hud_window(_catapult_window, HIDE_UNABLE, Vector2(
			screen.x - _catapult_window.size.x - 10.0, 90.0))




func _siege_finalize() -> void :
	_siege_npc_id = -1



	if transform_kind != KoTransformRules.Kind.DISGUISE:
		_transform_clear(my_id)

	for window in [_siege_menu_war, _siege_menu_admin, _siege_menu_tariff, 
			_siege_menu_cape, _siege_petition, _siege_union, _siege_schedule, 
			_siege_tax_rate, _siege_tax_collect, _siege_tax_info, 
			_cape_shop, _clan_symbol_register, _clan_symbol_preview, _catapult_window]:
		if window != null and (window as KoWindow).visible:
			(window as KoWindow).close()




func _recv_siege(reader: PacketReader) -> void :
	var sub: = reader.u8()
	match sub:
		Op.SIEGE_NPC_MENU:
			_recv_siege_npc_menu(reader)
		Op.SIEGE_CHALLENGER_LIST:
			_recv_siege_challenger_list(reader)
		Op.SIEGE_APPLY, Op.SIEGE_CANCEL, Op.SIEGE_GUERRILLA_REQUEST:
			_recv_siege_registration_result(sub, reader)
		Op.SIEGE_CASTLE_KEEP_LIST:
			_recv_siege_castle_keep(reader)
		Op.SIEGE_SCHEDULE:
			_recv_siege_schedule(reader)
		Op.SIEGE_BASE_BUILD:
			_recv_siege_base_build(reader)
		Op.SIEGE_TAX_INFO:
			_recv_siege_tax_info(reader)
		Op.SIEGE_TAX_SET:
			_recv_siege_tax_set(reader)
		Op.SIEGE_TAX_COLLECT:
			_recv_siege_tax_collect(reader)



func _recv_siege_npc_menu(reader: PacketReader) -> void :
	var npc_id: = reader.i16()
	var menu: = reader.u8()
	var allowed: = reader.u8() != 0
	var can_apply: = reader.u8() != 0
	var can_guerrilla: = reader.u8() != 0

	if not allowed:
		_siege_result_message(Op.SIEGE_RESULT_NOT_CHIEF)
		return

	_siege_npc_id = npc_id
	_siege_can_apply = can_apply

	if menu == Op.SIEGE_MENU_ADMIN:
		_siege_menu_admin.set_ui_visible(true)
		_apply_pending_siege_entry(KoSiegeMenu.KIND_ADMIN)
		return

	if _siege_menu_war == null:
		return


	_siege_menu_war.set_entry_enabled(2, can_guerrilla)
	_siege_menu_war.set_ui_visible(true)
	_apply_pending_siege_entry(KoSiegeMenu.KIND_WAR)



func _apply_pending_siege_entry(kind: int) -> void :
	if _pending_siege_entries.is_empty():
		return

	_on_siege_menu_selected(kind, _pending_siege_entries.pop_front())




func _recv_siege_challenger_list(reader: PacketReader) -> void :
	var state: = reader.u8()
	var applied: = reader.u8() != 0
	var application_count: = reader.i16()
	var challenger_count: = reader.i16()
	_siege_fee = reader.i32()
	var day: = reader.u8()
	var hour: = reader.u8()
	var minute: = reader.u8()
	var end_day: = reader.u8()
	var end_hour: = reader.u8()
	var end_minute: = reader.u8()
	var rows: = reader.u8()

	if _siege_petition == null:
		return


	var registration: = state == Op.SIEGE_STATE_REQUEST

	_siege_petition.reset_rows()
	for _row in mini(rows, Op.MAX_SIEGE_CHALLENGER):
		_siege_petition.add_knights_row(reader)

	_siege_petition.set_info(
		application_count if registration else challenger_count, 
		_siege_fee, day, hour, minute, end_day, end_hour, end_minute)
	_siege_petition.set_apply_state(applied, registration and _siege_can_apply)
	_siege_petition.set_ui_visible(true)


func _recv_siege_registration_result(opcode: int, reader: PacketReader) -> void :
	var result: = reader.u8()
	if result != Op.SIEGE_RESULT_SUCCESS:
		_siege_result_message(result)
		return


	if opcode != Op.SIEGE_GUERRILLA_REQUEST and _siege_petition != null\
	and _siege_petition.visible:
		send_siege(Op.SIEGE_CHALLENGER_LIST)



func _recv_siege_castle_keep(reader: PacketReader) -> void :
	var master_knights: = reader.i16()
	var rows: = reader.u8()

	if _siege_union == null:
		return

	_siege_union.reset_rows()
	for row in mini(rows, Op.MAX_SIEGE_CHALLENGER):
		var knights_id: = _siege_union.add_knights_row(reader)
		if knights_id == master_knights:
			_siege_union.set_row_color(row, 
				KoSiegeListWindow.CASTLE_OWNER_COLOR)

	_siege_union.set_ui_visible(true)




func _recv_siege_schedule(reader: PacketReader) -> void :
	var rows: = reader.u8()

	if _siege_schedule == null:
		return

	_siege_schedule.reset_rows()
	for _row in rows:
		var kind: = reader.u8()
		var day: = reader.u8()
		var hour: = reader.u8()
		var minute: = reader.u8()
		var end_day: = reader.u8()
		var end_hour: = reader.u8()
		var end_minute: = reader.u8()

		_siege_schedule.add_schedule(
			SIEGE_SCHEDULE_TEXTS.get(kind, IDS_SIEGE_SCHEDULE_REGISTRATION), 
			day, hour, minute, end_day, end_hour, end_minute)

	_siege_schedule.set_ui_visible(true)



func _recv_siege_base_build(reader: PacketReader) -> void :
	var result: = reader.u8()
	reader.u8()
	_siege_result_message(result)



func _recv_siege_tax_info(reader: PacketReader) -> void :
	var result: = reader.u8()
	if result != Op.SIEGE_RESULT_SUCCESS:
		_siege_result_message(result)
		return

	_moradon_tariff = reader.u8()
	_delos_tariff = reader.u8()
	_dungeon_charge = reader.i32()
	_moradon_tax = reader.i32()
	_delos_tax = reader.i32()

	match _tax_info_purpose:
		TAX_INFO_TARIFF:
			_siege_menu_tariff.set_ui_visible(true)
			_apply_pending_siege_entry(KoSiegeMenu.KIND_TARIFF)
		TAX_INFO_COLLECT:
			if _siege_tax_collect != null:
				_siege_tax_collect.open(
					GameData.text(IDS_SIEGE_TAX_FMT_COLLECTED_TOTAL)
					%(_moradon_tax + _delos_tax))
		TAX_INFO_NOTICE:
			if _siege_tax_info != null:
				_siege_tax_info.open(
					GameData.text(IDS_SIEGE_TAX_FMT_CONFIRM_MORADON)
						%_moradon_tariff
					+ "\n" + GameData.text(IDS_SIEGE_TAX_FMT_CONFIRM_DELOS)
						%_delos_tariff
					+ "\n" + GameData.text(IDS_SIEGE_TAX_FMT_CONFIRM_DUNGEON)
						%_dungeon_charge)


func _recv_siege_tax_set(reader: PacketReader) -> void :
	var result: = reader.u8()
	var kind: = reader.u8()
	var value: = reader.i32()

	if result != Op.SIEGE_RESULT_SUCCESS:
		_siege_result_message(result)
		return

	match kind:
		Op.SIEGE_TAX_MORADON:
			_moradon_tariff = value
		Op.SIEGE_TAX_DELOS:
			_delos_tariff = value
		Op.SIEGE_TAX_DUNGEON:
			_dungeon_charge = value
		_:
			return

	_system_message(GameData.text(SIEGE_TAX_CHANGED_TEXTS[kind]) % value, 
		NOTICE_COLOR)


func _recv_siege_tax_collect(reader: PacketReader) -> void :
	var result: = reader.u8()
	var collected: = reader.i32()

	if result != Op.SIEGE_RESULT_SUCCESS:
		_siege_result_message(result)
		return

	_moradon_tax = 0
	_delos_tax = 0

	if _siege_tax_collect != null:
		_siege_tax_collect.close()


	_system_message(GameData.text(IDS_SIEGE_TAX_FMT_COLLECTED) % collected, 
		NOTICE_COLOR)




func _siege_result_message(result: int) -> void :
	if result == Op.SIEGE_RESULT_SUCCESS:
		return

	_system_message(GameData.text(SIEGE_RESULT_TEXTS.get(result, 
		IDS_SIEGE_CANNOT_SIGN_UP_NOW)), ERROR_COLOR)


func send_siege(opcode: int) -> void :
	if _siege_npc_id < 0:
		return

	var writer: = PacketWriter.new(Op.WIZ_SIEGE)
	writer.u8(opcode)
	writer.i16(_siege_npc_id)
	Net.send(writer)



func _request_tax_info(purpose: int) -> void :
	_tax_info_purpose = purpose
	send_siege(Op.SIEGE_TAX_INFO)


func _on_siege_menu_selected(kind: int, index: int) -> void :
	match kind:
		KoSiegeMenu.KIND_WAR:
			if index == 0:
				send_siege(Op.SIEGE_CHALLENGER_LIST)
			elif index == 1:
				send_siege(Op.SIEGE_SCHEDULE)
			elif index == 2:
				send_siege(Op.SIEGE_GUERRILLA_REQUEST)
		KoSiegeMenu.KIND_ADMIN:
			if index == 0:
				_request_tax_info(TAX_INFO_TARIFF)
			elif index == 1:
				_request_tax_info(TAX_INFO_COLLECT)
			elif index == 2:
				_request_tax_info(TAX_INFO_NOTICE)
		KoSiegeMenu.KIND_TARIFF:
			if _siege_tax_rate == null:
				return
			if index == 0:
				_siege_tax_rate.open(Op.SIEGE_TAX_MORADON, _moradon_tariff)
			elif index == 1:
				_siege_tax_rate.open(Op.SIEGE_TAX_DELOS, _delos_tariff)
			elif index == 2:
				_siege_tax_rate.open(Op.SIEGE_TAX_DUNGEON, _dungeon_charge)
		KoSiegeMenu.KIND_CAPE:
			if index == 0 and _cape_shop != null:
				_cape_shop.open_with(my_cape)
			elif index == 1:

				send_knights_mark_version_req()
				_siege_menu_cape.close()



func _on_tax_notice_action(kind: int) -> void :
	if kind == KoSiegeTaxNotice.KIND_COLLECT:
		_ask("siege_tax_collect", 
			GameData.text(IDS_SIEGE_TAX_FMT_COLLECT_CONFIRM)
			%(_moradon_tax + _delos_tax), KoMessageBox.MB_YESNO)
		return


	_siege_menu_tariff.set_ui_visible(true)



func _request_challenge_cancel() -> void :
	_ask("siege_challenge_cancel", 
		GameData.text(IDS_SIEGE_FMT_CANCEL_CHALLENGE) % _siege_fee, 
		KoMessageBox.MB_YESNO)



func _request_tax_change(kind: int, value: int) -> void :
	_pending_tax_kind = kind
	_pending_tax_value = value

	_ask("siege_tax_change", 
		GameData.text(SIEGE_TAX_CONFIRM_TEXTS[kind]) % value, 
		KoMessageBox.MB_YESNO)



func send_siege_tax_set() -> void :
	if _siege_npc_id < 0:
		return

	var writer: = PacketWriter.new(Op.WIZ_SIEGE)
	writer.u8(Op.SIEGE_TAX_SET)
	writer.i16(_siege_npc_id)
	writer.u8(_pending_tax_kind)
	writer.u32(_pending_tax_value)
	Net.send(writer)



func send_siege_base_build() -> void :
	var writer: = PacketWriter.new(Op.WIZ_SIEGE)
	writer.u8(Op.SIEGE_BASE_BUILD)
	Net.send(writer)






const IDS_CMD_CONFEDERACY: = 8800
const IDS_CMD_BAN_KNIGHTS: = 8801
const IDS_CMD_QUIT_KNIGHTS: = 8802
const IDS_CMD_BASE: = 8803


const IDS_KNIGHTS_ALLY_HINT_CONFEDERACY: = 8900
const IDS_KNIGHTS_ALLY_HINT_BAN: = 8901
const IDS_KNIGHTS_ALLY_HINT_QUIT: = 8902


const IDS_KNIGHTS_ALLY_REQ: = 10000
const IDS_KNIGHTS_ALLY_DESTROYED: = 10001
const IDS_KNIGHTS_ALLY_PUNISHED: = 10002
const IDS_KNIGHTS_ALLY_LEFT: = 10003


const IDS_CLAN_JOIN_FAIL_CLAN_FULL: = 6512
const IDS_CLAN_JOIN_FAIL_NONE_CLAN: = 6513
const IDS_CLAN_JOIN_FAIL_INVALIDRIGHT: = 6514
const IDS_CLAN_JOIN_FAIL_OTHER_CLAN_USER: = 6515
const IDS_CLAN_JOIN_FAIL_ENEMY_USER: = 6516
const IDS_CLAN_JOIN_FAIL_DEAD_USER: = 6517
const IDS_CLAN_JOIN_FAIL_NONE_USER: = 6518
const IDS_CLAN_COMMON_FAIL_ME: = 6519
const IDS_CLAN_COMMON_FAIL_NOTJOINED: = 6520
const IDS_CLAN_JOIN_REJECT: = 6522
const IDS_CLAN_COMMON_FAIL_BATTLEZONE: = 6523

const IDS_KNIGHTS_ALLY_FAIL_LOW_GRADE: = 13760
const IDS_KNIGHTS_ALLY_FAIL_SLOT_TAKEN: = 13761
const IDS_KNIGHTS_ALLY_FAIL_FULL: = 13762
const IDS_KNIGHTS_ALLY_FAIL_BATTLEZONE: = 13763




const KNIGHTS_FAIL_TEXTS: = {
	Op.N3_SP_KNIGHTS_COMMON_FAIL_NONE_USER: IDS_CLAN_JOIN_FAIL_NONE_USER, 
	Op.N3_SP_KNIGHTS_COMMON_FAIL_DEAD_USER: IDS_CLAN_JOIN_FAIL_DEAD_USER, 
	Op.N3_SP_KNIGHTS_COMMON_FAIL_ENEMY_USER: IDS_CLAN_JOIN_FAIL_ENEMY_USER, 
	Op.N3_SP_KNIGHTS_COMMON_FAIL_OTHER_CLAN_USER:
		IDS_CLAN_JOIN_FAIL_OTHER_CLAN_USER, 
	Op.N3_SP_KNIGHTS_COMMON_FAIL_INVALIDRIGHT: IDS_CLAN_JOIN_FAIL_INVALIDRIGHT, 
	Op.N3_SP_KNIGHTS_COMMON_FAIL_NONE_CLAN: IDS_CLAN_JOIN_FAIL_NONE_CLAN, 
	Op.N3_SP_KNIGHTS_COMMON_FAIL_FULL: IDS_CLAN_JOIN_FAIL_CLAN_FULL, 
	Op.N3_SP_KNIGHTS_COMMON_FAIL_ME: IDS_CLAN_COMMON_FAIL_ME, 
	Op.N3_SP_KNIGHTS_COMMON_FAIL_NOT_JOINED: IDS_CLAN_COMMON_FAIL_NOTJOINED, 
	Op.N3_SP_KNIGHTS_COMMON_FAIL_BATTLEZONE: IDS_CLAN_COMMON_FAIL_BATTLEZONE, 
}




const KNIGHTS_ALLY_FAIL_TEXTS: = {
	Op.N3_SP_KNIGHTS_COMMON_FAIL_FULL: IDS_KNIGHTS_ALLY_FAIL_FULL, 
	Op.N3_SP_KNIGHTS_COMMON_FAIL_BATTLEZONE: IDS_KNIGHTS_ALLY_FAIL_BATTLEZONE, 
	Op.N3_SP_KNIGHTS_COMMON_FAIL_LOW_GRADE: IDS_KNIGHTS_ALLY_FAIL_LOW_GRADE, 
	Op.N3_SP_KNIGHTS_COMMON_FAIL_SLOT_TAKEN: IDS_KNIGHTS_ALLY_FAIL_SLOT_TAKEN, 
}



func _recv_knights_ally(sub: int, reader: PacketReader) -> void :
	var result: = reader.u8()
	if result != Op.N3_SP_KNIGHTS_COMMON_SUCCESS:
		_output_knights_failure(result, reader, KNIGHTS_ALLY_FAIL_TEXTS)
		return

	match sub:
		Op.N3_SP_KNIGHTS_ALLY_REQ:
			_recv_ally_req(reader)
		Op.N3_SP_KNIGHTS_ALLY_INSERT:
			_recv_ally_insert(reader)
		Op.N3_SP_KNIGHTS_ALLY_REMOVE:
			_recv_ally_remove(reader)
		Op.N3_SP_KNIGHTS_ALLY_PUNISH:
			_recv_ally_punish(reader)
		Op.N3_SP_KNIGHTS_ALLY_DESTROY:
			_recv_ally_destroy(reader)




func _recv_ally_req(reader: PacketReader) -> void :
	_ally_requester_id = reader.i16()
	reader.i16()
	var knights_name: = reader.text2()

	_ask("knights_ally_permit", 
		GameData.text(IDS_KNIGHTS_ALLY_REQ) % knights_name, 
		KoMessageBox.MB_YESNO)




func _recv_ally_insert(reader: PacketReader) -> void :
	var main_knights: = reader.i16()
	var knights: = reader.i16()
	reader.text2()

	_apply_alliance_to_knights(knights, main_knights)


func _recv_ally_remove(reader: PacketReader) -> void :
	reader.i16()
	var knights: = reader.i16()

	_apply_alliance_to_knights(knights, knights)
	_system_message(GameData.text(IDS_KNIGHTS_ALLY_LEFT)
		%_knights_name_of(knights), NOTICE_COLOR)


func _recv_ally_punish(reader: PacketReader) -> void :
	reader.i16()
	var knights: = reader.i16()

	_apply_alliance_to_knights(knights, knights)
	_system_message(GameData.text(IDS_KNIGHTS_ALLY_PUNISHED)
		%_knights_name_of(knights), NOTICE_COLOR)


func _recv_ally_destroy(reader: PacketReader) -> void :
	var main_knights: = reader.i16()
	var knights_name: = _knights_name_of(main_knights)

	_apply_alliance_destroyed(main_knights)
	_system_message(GameData.text(IDS_KNIGHTS_ALLY_DESTROYED) % knights_name, 
		NOTICE_COLOR)




func _apply_alliance_to_knights(knights: int, alliance: int) -> void :
	if knights <= 0:
		return

	if knights_id == knights:
		alliance_id = alliance

	for id in users:
		var entry: Dictionary = users[id]
		if int(entry.get("knights", 0)) == knights:
			entry["alliance"] = alliance



func _apply_alliance_destroyed(main_knights: int) -> void :
	if main_knights <= 0:
		return

	if alliance_id == main_knights:
		alliance_id = knights_id

	for id in users:
		var entry: Dictionary = users[id]
		if int(entry.get("alliance", 0)) == main_knights:
			entry["alliance"] = int(entry.get("knights", 0))



func _knights_name_of(knights: int) -> String:
	if knights <= 0:
		return ""

	if knights_id == knights:
		return knights_name

	for id in users:
		var entry: Dictionary = users[id]
		if int(entry.get("knights", 0)) == knights:
			return str(entry.get("knights_name", ""))

	return ""




func _output_knights_failure(result: int, reader: PacketReader, overrides: Dictionary = {}) -> void :
	if result == Op.N3_SP_KNIGHTS_COMMON_FAIL_HUNTING:
		_output_request_refused(reader.i16(), KoRequestBlockRules.TEXT_TARGET_HUNTS)
		return
	var text_id: int = overrides.get(result, KNIGHTS_FAIL_TEXTS.get(result, 0))
	if text_id != 0:
		_system_message(GameData.text(text_id), NOTICE_COLOR)




func send_knights_ally(sub: int, argument: int = -1) -> void :
	var writer: = PacketWriter.new(Op.WIZ_KNIGHTS_PROCESS)
	writer.u8(sub)
	if argument >= 0:
		writer.i16(argument)
	Net.send(writer)



func send_ally_answer(accept: bool) -> void :
	if _ally_requester_id < 0:
		return

	var writer: = PacketWriter.new(Op.WIZ_KNIGHTS_PROCESS)
	writer.u8(Op.N3_SP_KNIGHTS_ALLY_REQ)
	writer.u8(1 if accept else 0)
	writer.i16(_ally_requester_id)
	Net.send(writer)

	_ally_requester_id = -1




func _request_ally_create() -> void :
	if not users.has(target_id) or _alive_record(target_id).is_empty()\
	or knights_duty != Op.KNIGHTS_DUTY_CHIEF:
		_command_hint(IDS_KNIGHTS_ALLY_HINT_CONFEDERACY, IDS_CMD_CONFEDERACY)
		return

	send_knights_ally(Op.N3_SP_KNIGHTS_ALLY_CREATE, target_id)



func _request_ally_punish() -> void :
	var target: Dictionary = users.get(target_id, {})
	if target.is_empty() or _alive_record(target_id).is_empty()\
	or int(target.get("knights", 0)) <= 0\
	or knights_duty != Op.KNIGHTS_DUTY_CHIEF:
		_command_hint(IDS_KNIGHTS_ALLY_HINT_BAN, IDS_CMD_BAN_KNIGHTS)
		return

	send_knights_ally(Op.N3_SP_KNIGHTS_ALLY_PUNISH, 
		int(target.get("knights", 0)))



func _request_ally_quit() -> void :
	if knights_id <= 0 or knights_duty != Op.KNIGHTS_DUTY_CHIEF:
		_command_hint(IDS_KNIGHTS_ALLY_HINT_QUIT, IDS_CMD_QUIT_KNIGHTS)
		return

	if alliance_id == knights_id:
		send_knights_ally(Op.N3_SP_KNIGHTS_ALLY_DESTROY)
	else:
		send_knights_ally(Op.N3_SP_KNIGHTS_ALLY_REMOVE)



func _command_hint(hint_text_id: int, command_text_id: int) -> void :
	_system_message(GameData.text(hint_text_id)
		%GameData.text(command_text_id), NOTICE_COLOR)







const IDS_TRANSFORM_NO_BOW: = 7650


const TRANSFORM_ICON_KEY: = -6


var transform_look: = 0

var transform_kind: = KoTransformRules.Kind.NONE
var transform_skill: = 0

var _pending_transform_skill: = 0


var transform_size: = 0


func _transform_scale(entry: Dictionary) -> float:
	var percent: = int(entry.get("transform_size", 0))
	return percent / 100.0 if percent > 0 else 1.0




func _apply_transform(skill_id: int, source: int, data: Array[int]) -> void :
	if source == my_id:
		transform_kind = KoTransformRules.kind_of(
			int(GameData.skill_type(skill_id, 6).get("user_skill_use", -1)), skill_id)
		transform_skill = skill_id
	_transform_set(source, data[0], data[2])

	if source != my_id:
		return

	if transform_kind == KoTransformRules.Kind.DISGUISE:


		if _buff_bar != null:
			_buff_bar.add_buff(KoTransformRules.opener_of(skill_id), TRANSFORM_ICON_KEY, float(data[1]))
		_system_message(GameData.text(KoTransformRules.TEXT_CANCEL_HINT), NOTICE_COLOR)
	elif _catapult_window != null:
		_catapult_window.open(data[1])




func _recv_transform_list(reader: PacketReader) -> void :
	var opener: = int(reader.u32())
	var entry: = GameData.skill(opener)
	if entry.is_empty() or not KoTransformRules.is_opener(opener):
		return

	_stop_cast_fx(entry, my_id)
	if _disguise_window != null:
		_disguise_window.open(int(entry.get("exhaust_item", 0)))




func _on_disguise_chosen(row: Dictionary) -> void :
	var skill_id: = int(row.get("skill", 0))
	if my_level < int(row.get("level", 0)):
		_system_message(GameData.text(KoTransformRules.TEXT_LEVEL), NOTICE_COLOR)
		return

	var class_mask: = int(GameData.skill_type(skill_id, 6).get("class_mask", 0))
	if not KoTransformRules.class_allowed(class_mask, KoTransformRules.family_of_class(my_class)):
		var note: = str(row.get("note", ""))
		_system_message(note if note != "" else GameData.text(KoTransformRules.TEXT_CLASS), NOTICE_COLOR)
		return

	_pending_transform_skill = skill_id
	_ask("transform", GameData.text(KoTransformRules.TEXT_CONFIRM), KoMessageBox.MB_YESNO)




func _on_genie_disguise_chosen(slot: int, row: Dictionary) -> void :
	var skill_id: = int(row.get("skill", 0))
	if _genie_transform_row(skill_id).is_empty():
		return
	var unfit: = _genie_transform_unfit(skill_id)
	if unfit != "":
		_system_message(unfit, NOTICE_COLOR)
		return
	if _genie_window != null:
		_genie_window.put_transform(slot, skill_id)




func _on_disguise_window_visibility() -> void :
	if _disguise_window == null or _disguise_window.visible or _disguise_window.genie_slot() < 0:
		return
	_reopen_genie_window_on_support.call_deferred()

func _reopen_genie_window_on_support() -> void :
	if _genie_window == null or _genie_window.visible or not _genie_entitled():
		return
	_genie_window.set_ui_visible(true)
	_genie_window.select_tab(KoGenieWindow.TAB_SUPPORT)





func _recv_cancel_transformation(reader: PacketReader) -> void :
	reader.u32()
	var source: = reader.i16()

	_transform_clear(source)

	if source == my_id and _catapult_window != null:
		_catapult_window.close()



func _recv_fail_transformation(reader: PacketReader) -> void :
	var skill_id: = int(reader.u32())
	reader.i16()
	var reason: = reader.u8()

	_genie_transform_refused(skill_id)
	_system_message(GameData.text(KoTransformRules.fail_text(reason)), NOTICE_COLOR)



func _transform_set(id: int, look_id: int, size_percent: int) -> void :
	if look_id <= 0:
		_transform_clear(id)
		return

	if id == my_id:
		transform_look = look_id
		transform_size = size_percent
		_apply_player_model()
		return

	if not users.has(id):
		return

	users[id]["transform_id"] = look_id
	users[id]["transform_size"] = size_percent
	_rebuild_avatar(id)


func _transform_clear(id: int) -> void :
	if id == my_id:
		if transform_look == 0:
			return

		transform_look = 0
		transform_size = 0
		transform_kind = KoTransformRules.Kind.NONE
		transform_skill = 0
		if _buff_bar != null:
			_buff_bar.remove_type(TRANSFORM_ICON_KEY)
		_apply_player_model()
		return

	if not users.has(id) or int(users[id].get("transform_id", 0)) == 0:
		return

	users[id]["transform_id"] = 0
	users[id]["transform_size"] = 0
	_rebuild_avatar(id)






func _rebuild_avatar(id: int) -> void :
	if not _user_avatars.has(id):
		return

	var previous: = _user_avatars[id] as Node3D
	previous.queue_free()
	_user_avatars.erase(id)
	_remove_nameplate(id)

	var avatar: = _ensure_avatar(id)
	if previous is KoCharacter and (previous as KoCharacter).is_dying() and avatar is KoCharacter:
		var old_body: = previous as KoCharacter
		var body: = avatar as KoCharacter
		if old_body.is_dead():
			body.force_dead()
		else:
			body.play_dying()
		body.time_after_death = old_body.time_after_death




func send_cancel_transformation() -> void :
	var writer: = PacketWriter.new(Op.WIZ_MAGIC_PROCESS)
	writer.u8(Op.MAGIC_CANCEL_TRANSFORMATION)
	writer.u32(0)
	writer.i16(my_id)
	Net.send(writer)




func _apply_transform_model() -> void :
	var character: = KoCharacter.new()
	if not character.load_model(transform_look):
		character.queue_free()
		_write("Donusum modeli yok (%d). Donusturucu: model --looks %d"
			%[transform_look, transform_look])
		transform_look = 0
		return

	character.scale = Vector3.ONE\
	* _transform_scale({"transform_size": transform_size})




	if KoTransformRules.casts_as_monster(transform_kind):
		character.strike_frame.connect(_on_player_strike_frame)
		character.disguised_body = true
	character.attack_continue = _attack_target_valid

	_attach_npc_weapons(character, KoDisguiseWeapons.of(transform_look))
	KoChrFxPlug.attach(character, _fx, GameData.npc_fx_plug(transform_look))
	character.play_animation(KoCharacter.ANI_BREATH)
	_set_player_sound(character)
	add_child(character)

	var previous: = _player
	_player = character
	_apply_operator_view(my_id)
	previous.queue_free()


	_sync_ani_deltas()


const IDS_BIND_POINT_FAILED: = 1001
const IDS_WARP_WRONG_GATE: = 1004
const IDS_DOOR_CLOSED: = 1801
const IDS_DOOR_OPENED: = 1802
const IDS_LEVER_ACTIVATE: = 2801
const IDS_LEVER_DEACTIVATE: = 2802

const OBJECT_EVENT_COLOR: = Color(0.0, 1.0, 0.0)



func _recv_rotation(reader: PacketReader) -> void :
	var id: = reader.i16()
	var yaw: = reader.i16() / 100.0

	if id == my_id:
		return


	if _alive_record(id).is_empty():
		return
	var avatar: = _avatar_of(id)
	if avatar is KoCharacter:
		(avatar as KoCharacter).rotate_to(KoWorld.yaw_to_scene(yaw))




func _recv_object_event(reader: PacketReader) -> void :
	var kind: = reader.u8()
	var result: = reader.u8()

	match kind:
		Op.OBJECT_TYPE_BINDPOINT:


			if result == 1:
				_system_message(GameData.text(IDS_BIND_POINT_FAILED), 
					OBJECT_EVENT_COLOR)

		Op.OBJECT_TYPE_DOOR_LEFTRIGHT, Op.OBJECT_TYPE_DOOR_TOPDOWN, \
		Op.OBJECT_TYPE_LEVER_TOPDOWN, Op.OBJECT_TYPE_FLAG:
			var npc_id: = reader.i16()
			var activated: = reader.u8() != 0
			_apply_object_state(kind, npc_id, activated)

		Op.OBJECT_TYPE_WARP_GATE:
			if result == 0:
				_system_message(GameData.text(IDS_WARP_WRONG_GATE), 
					OBJECT_EVENT_COLOR)






		Op.OBJECT_TYPE_ANVIL:
			if reader.data.size() - reader.pos >= 2:
				var anvil_id: = reader.i16()
				var mine: = _fx.own_anvil_event()
				if _npc_avatars.has(anvil_id):
					_fx.trigger_anvil(anvil_id, result == 1, mine)


		Op.OBJECT_TYPE_BARRICADE, Op.OBJECT_TYPE_ARTIFACT:
			pass




func _object_npc_collision_in(shape_id: int, status: int) -> void :
	var collision: = _objects.collision
	_objects.set_shape_visible(shape_id, true)
	var axis: = Vector3(0.0, 1.0, 0.0)
	var opened: = 0.0
	var closed: = 0.0
	match collision.event_type(shape_id):
		Op.OBJECT_TYPE_DOOR_LEFTRIGHT:
			opened = deg_to_rad(80.0)
		Op.OBJECT_TYPE_DOOR_TOPDOWN:
			axis = Vector3(0.0, 0.0, 1.0)
			opened = deg_to_rad(90.0)
		Op.OBJECT_TYPE_LEVER_TOPDOWN:
			axis = Vector3(1.0, 0.0, 0.0)
			opened = deg_to_rad(45.0)
			closed = deg_to_rad(-45.0)
		Op.OBJECT_TYPE_FLAG:
			if status == 1 or status == 0:
				_objects.set_shape_visible(shape_id, status == 1)
			return
	if status == 1 or status == 0:
		var radian: = opened if status == 1 else closed
		collision.rotate_part(shape_id, 0, axis, radian, 1.0, true)
		collision.rotate_part(shape_id, 1, axis, - radian, 1.0, true)




func _object_event_collision(kind: int, shape_id: int, activated: bool) -> void :
	var collision: = _objects.collision
	var axis: = Vector3(0.0, 1.0, 0.0)
	var radian: = 0.0
	match kind:
		Op.OBJECT_TYPE_DOOR_LEFTRIGHT:
			radian = deg_to_rad(80.0) if activated else 0.0
		Op.OBJECT_TYPE_DOOR_TOPDOWN:
			axis = Vector3(0.0, 0.0, 1.0)
			radian = deg_to_rad(90.0) if activated else 0.0
		Op.OBJECT_TYPE_LEVER_TOPDOWN:
			axis = Vector3(1.0, 0.0, 0.0)
			radian = deg_to_rad(-45.0) if activated else deg_to_rad(45.0)
		Op.OBJECT_TYPE_FLAG:
			_objects.set_shape_visible(shape_id, activated)
			return
	collision.rotate_part(shape_id, 0, axis, radian, 1.0)
	collision.rotate_part(shape_id, 1, axis, - radian, 1.0)



func _apply_object_state(kind: int, npc_id: int, activated: bool) -> void :
	var entry: = _alive_record(npc_id)
	if entry.is_empty() or not npcs.has(npc_id) or _objects == null:
		return

	var handle: Node3D = _npc_avatars.get(npc_id)
	if handle == null or not handle.has_meta("shape_id"):
		_system_message("Object Event - invalid object!!", OBJECT_EVENT_COLOR)
		return

	entry["gate_open"] = 1 if activated else 0
	_object_event_collision(kind, int(handle.get_meta("shape_id")), activated)

	var text_id: = 0
	match kind:
		Op.OBJECT_TYPE_DOOR_LEFTRIGHT, Op.OBJECT_TYPE_DOOR_TOPDOWN:
			text_id = IDS_DOOR_OPENED if activated else IDS_DOOR_CLOSED
		Op.OBJECT_TYPE_LEVER_TOPDOWN:
			text_id = IDS_LEVER_ACTIVATE if activated else IDS_LEVER_DEACTIVATE


	if text_id != 0:
		_system_message(GameData.text(text_id), OBJECT_EVENT_COLOR)



func send_class_change(class_id: int) -> void :
	my_class = class_id
	_update_state_page()

	var writer: = PacketWriter.new(Op.WIZ_CLASS_CHANGE)
	writer.u8(Op.CLASS_CHANGE_RESULT)
	writer.i16(class_id)
	Net.send(writer)

	_update_skill_tree()
	_class_change_hotkey_flush()



func _restore_previous_class() -> void :
	my_class = _previous_class
	_update_skill_tree()
	_update_state_page()



func _recv_class_change_result(reader: PacketReader) -> void :
	var result: = reader.u8()
	match result:
		KoClassChangeWindow.RESULT_SUCCESS, KoClassChangeWindow.RESULT_NOT_YET, \
		KoClassChangeWindow.RESULT_ALREADY:
			if result == KoClassChangeWindow.RESULT_SUCCESS:
				_previous_class = my_class
			if _class_change_window != null:
				_class_change_window.open(result, my_class)
		KoClassChangeWindow.RESULT_FAILURE:
			_restore_previous_class()







const IDS_CMD_VISIBLE: = 9000
const IDS_CMD_INVISIBLE: = 9001
const IDS_CMD_CLEAN: = 9002
const IDS_CMD_RAINING: = 9003
const IDS_CMD_SNOWING: = 9004
const IDS_CMD_TIME: = 9005
const IDS_CMD_CU_COUNT: = 9006
const IDS_CMD_NOTICE: = 9007
const IDS_CMD_ARREST: = 9008
const IDS_CMD_FORBIDCONNECT: = 9009
const IDS_CMD_FORBIDCHAT: = 9010
const IDS_CMD_PERMITCHAT: = 9011
const IDS_CMD_SUMMONUSER: = 9017
const IDS_CMD_HARPYBAN: = KoHarpyBanRules.TEXT_COMMAND


const WEATHER_CLEAR: = 1
const WEATHER_RAIN: = 2
const WEATHER_SNOW: = 3



func _gm_command(name: String, parts: PackedStringArray, rest: String) -> bool:
	if name == GameData.text(IDS_CMD_VISIBLE).to_lower():
		send_visibility(0)
	elif name == GameData.text(IDS_CMD_INVISIBLE).to_lower():
		send_visibility(255)
	elif name == GameData.text(IDS_CMD_CLEAN).to_lower():
		send_weather(WEATHER_CLEAR, _argument(parts, 1))
	elif name == GameData.text(IDS_CMD_RAINING).to_lower():
		send_weather(WEATHER_RAIN, _argument(parts, 1))
	elif name == GameData.text(IDS_CMD_SNOWING).to_lower():
		send_weather(WEATHER_SNOW, _argument(parts, 1))
	elif name == GameData.text(IDS_CMD_TIME).to_lower():
		send_game_time(_argument(parts, 1), _argument(parts, 2))
	elif name == GameData.text(IDS_CMD_CU_COUNT).to_lower():

		Net.send(PacketWriter.new(Op.WIZ_CONCURRENTUSER))
	elif name == GameData.text(IDS_CMD_NOTICE).to_lower():


		if rest != "":
			send_chat(Op.CHAT_PUBLIC, rest)
	elif name == GameData.text(IDS_CMD_ARREST).to_lower():
		send_operator(Op.N3_SP_ADMINISTRATOR_ARREST, parts)
	elif name == GameData.text(IDS_CMD_FORBIDCONNECT).to_lower():
		send_operator(Op.N3_SP_ADMINISTRATOR_FORBID_CONNECT, parts)
	elif name == GameData.text(IDS_CMD_FORBIDCHAT).to_lower():
		send_operator(Op.N3_SP_ADMINISTRATOR_CHAT_FORBID, parts)
	elif name == GameData.text(IDS_CMD_PERMITCHAT).to_lower():
		send_operator(Op.N3_SP_ADMINISTRATOR_CHAT_PERMIT, parts)
	elif name == GameData.text(IDS_CMD_SUMMONUSER).to_lower():


		send_operator(Op.N3_SP_ADMINISTRATOR_SUMMONUSER, parts)
	elif name == GameData.text(IDS_CMD_HARPYBAN).to_lower():

		send_operator(Op.N3_SP_ADMINISTRATOR_HARPY_BAN, parts)
	else:
		return false

	return true


func _argument(parts: PackedStringArray, index: int) -> int:
	return int(parts[index]) if index < parts.size() else 0



func send_visibility(value: int) -> void :
	var writer: = PacketWriter.new(Op.WIZ_STATE_CHANGE)
	writer.u8(Op.SP_STATE_CHANGE_VISIBLE)
	writer.i16(value)
	Net.send(writer)



func send_weather(kind: int, percent: int) -> void :
	if kind < WEATHER_CLEAR or kind > WEATHER_SNOW:
		return
	if percent < 0 or percent > 100:
		return

	var writer: = PacketWriter.new(Op.WIZ_WEATHER)
	writer.u8(kind)
	writer.i16(percent)
	Net.send(writer)



func send_game_time(hour: int, minute: int) -> void :
	var writer: = PacketWriter.new(Op.WIZ_TIME)
	for _i in 3:
		writer.i16(0)
	writer.i16(hour)
	writer.i16(minute)
	Net.send(writer)




func send_operator(sub: int, parts: PackedStringArray) -> void :
	var target: = parts[1] if parts.size() > 1 else ""
	if target == "" or target.length() >= 20:
		return

	var writer: = PacketWriter.new(Op.WIZ_OPERATOR)
	writer.u8(sub)
	writer.text2(target)
	Net.send(writer)










const IDS_GENIE_STARTED: = 13727
const IDS_GENIE_STOPPED: = 13728
const IDS_GENIE_NOT_ENTITLED: = 13729
const IDS_GENIE_CANNOT_START: = 13730
const IDS_GENIE_ZONE: = 13731

const IDS_GENIE_TOWN: = 13734
const IDS_GENIE_DEAD: = 13735
const IDS_GENIE_LEFT_AREA: = 13736
const IDS_GENIE_BUSY: = 13737
const IDS_GENIE_HIDDEN: = 13752
const IDS_GENIE_SLOT_REFUSED: = 13738
const IDS_GENIE_STUCK: = 13739


const GENIE_SAVE_DELAY: = 1.0

var _genie_window: KoGenieWindow
var _genie_bar: KoGenieBar

var genie_settings: Dictionary = KoGenieRules.default_settings()

var genie_running: = false
var _genie_local_control: = false
var genie_seconds: = 0
var _genie_seconds_at: = 0.0
var _genie_save_in: = -1.0
var _genie_brain_in: = 0.0
var _genie_bar_in: = 0.0

var _genie_acting: = false



var _genie_anchor: = Vector3.ZERO


var _genie_start: = Vector3.ZERO
var _genie_manual_until: = 0.0

var _genie_retry_at: = 0.0

var _genie_given_up: Dictionary = {}

var _genie_hit_us: Dictionary = {}

var _genie_walk: Dictionary = KoGenieRules.no_walk()

var _genie_block: Dictionary = KoGenieRules.no_block()
var _genie_party_at_start: = false



var _genie_support_next: Dictionary = {}



var _genie_group_lost: Dictionary = {}

var _genie_refused: Dictionary = {}


var _genie_transform_wait: Dictionary = {}


var _genie_attack_skill_at: = -1.0

var _genie_targets_in: = 0.0

var _pending_genie: Dictionary = {}
var _pending_genie_in: = 0.0
var _genie_last_action: Array = []


var _genie_wait: Dictionary = KoGenieRules.no_wait()
var _genie_wait_log: Dictionary = KoGenieRules.no_wait_log()
var _genie_out_of_area_at: = -1.0

func _build_genie_ui() -> void :
	_genie_window = KoGenieWindow.create(Session.nation)
	if _genie_window != null:
		_genie_window.accepts = _genie_slot_accepts
		_genie_window.hotkey_skill_of = func(index: int) -> int:
			return 0 if _hotkey_bar == null else _hotkey_bar.skill_at(index)
		_genie_window.bag_skill_of = _usable_item_skill
		_genie_window.party_applies = func(skill_id: int) -> bool:
			return KoGenieRules.party_tick_applies(int(GameData.skill(skill_id).get("target", 0)))
		_genie_window.transform_pick = _genie_transform_pick
		_genie_window.transform_unfit = _genie_transform_unfit
		_genie_window.settings_changed.connect(_on_genie_settings_changed)
		_genie_window.drop_refused.connect( func() -> void :
			_system_message(GameData.text(IDS_GENIE_SLOT_REFUSED), NOTICE_COLOR))
		_genie_window.set_settings(genie_settings)
		_add_hud_window(_genie_window, 0, Vector2(220.0, 90.0))

	_genie_bar = KoGenieBar.create(Session.nation)
	if _genie_bar != null:
		_genie_bar.start_requested.connect(send_genie_start)
		_genie_bar.stop_requested.connect(send_genie_stop)
		_genie_bar.open_requested.connect(_command_toggle_genie)
		var state_right: = 0.0 if _state_bar == null else _state_bar.size.x
		_add_hud_window(_genie_bar, FOCUS_UNABLE | HIDE_UNABLE, 
			Vector2(state_right + KoGenieBar.STATE_BAR_GAP, 4.0), Settings.WND_GENIE_BAR)

		if _state_bar != null:
			_genie_bar.keep_clear_of(_state_bar.get_rect())
		_genie_bar.set_ui_visible(false)


func _genie_entitled() -> bool:
	return KoGenieRules.is_entitled(my_level, my_class)


func _command_toggle_genie() -> void :
	if not _genie_entitled():
		_system_message(GameData.text(IDS_GENIE_NOT_ENTITLED), NOTICE_COLOR)
		return
	if _genie_window != null:
		_genie_window.toggle()



func _genie_seconds_now() -> int:
	return maxi(0, genie_seconds - int(_now() - _genie_seconds_at))

func _on_genie_settings_changed() -> void :
	genie_settings = _genie_window.settings
	_genie_save_in = GENIE_SAVE_DELAY


func send_genie_settings() -> void :
	var writer: = PacketWriter.new(Op.WIZ_SKILLDATA)
	writer.u8(Op.SKILL_DATA_GENIE_SETTINGS_SAVE_V2)
	for byte in KoGenieRules.encode(genie_settings):
		writer.u8(byte)
	Net.send(writer)


func send_genie_start() -> void :
	if not _genie_entitled():
		_system_message(GameData.text(IDS_GENIE_NOT_ENTITLED), NOTICE_COLOR)
		return
	if genie_running:
		return
	if _genie_save_in >= 0.0:
		_genie_save_in = -1.0
		send_genie_settings()

	_genie_local_control = true
	_genie_apply_state(true, 0, KoGenieRules.START_OK, KoGenieRules.STOP_NONE)


func send_genie_stop() -> void :
	_genie_local_control = true
	_genie_apply_state(false, 0, KoGenieRules.START_OK, KoGenieRules.STOP_PLAYER)


func send_genie_town(reason: int) -> void :
	var writer: = PacketWriter.new(Op.WIZ_SKILLDATA)
	writer.u8(Op.SKILL_DATA_GENIE_TOWN)
	writer.u8(reason)
	Net.send(writer)

func _recv_genie_settings(reader: PacketReader) -> void :
	var block: = PackedByteArray()
	for _i in KoGenieRules.SETTINGS_BYTES:
		block.append(reader.u8())
	genie_settings = KoGenieRules.decode(block)[1]
	_genie_save_in = -1.0
	if _genie_window != null:
		_genie_window.set_settings(genie_settings)

	_genie_fit_slots_to_class()





func _genie_fit_slots_to_class() -> void :
	if not KoGenieRules.fit_slots_to_class(genie_settings, my_class, _genie_need_skill_of):
		return
	if _debug_skill:
		print("GENIE yuvalar sinifa uydu: sinif ", my_class, " ", genie_settings)
	_genie_save_in = -1.0
	if _genie_window != null:
		_genie_window.set_settings(genie_settings)
	send_genie_settings()


func _genie_need_skill_of(skill_id: int) -> int:
	var entry: = GameData.skill(skill_id)
	return -1 if entry.is_empty() else int(entry.get("need_skill", 0))

func _recv_genie_state(reader: PacketReader) -> void :
	var running: = reader.u8() != 0
	var seconds: = reader.i32()
	var refusal: = reader.u8()
	var reason: = reader.u8()
	if _genie_local_control:
		return
	_genie_apply_state(running, seconds, refusal, reason)


func _genie_apply_state(running: bool, seconds: int, refusal: int, reason: int) -> void :
	if _debug_skill:
		print("GENIE durum: calisiyor ", running, " saniye ", seconds, " ret ", refusal, " neden ", reason)
	var was_running: = genie_running
	genie_running = running
	genie_seconds = seconds
	_genie_seconds_at = _now()

	if refusal != KoGenieRules.START_OK and refusal != KoGenieRules.START_RUNNING:
		_system_message(_genie_refusal_text(refusal), NOTICE_COLOR)
	elif running and not was_running:
		_genie_anchor_at(_position)
		_genie_party_at_start = party_members.size() >= 2
		_genie_support_next.clear()
		_genie_group_lost.clear()
		_genie_refused.clear()
		_genie_transform_wait.clear()
		_genie_manual_until = 0.0
		_genie_brain_in = 0.0
		_system_message(GameData.text(IDS_GENIE_STARTED), NOTICE_COLOR)
	elif not running and was_running:
		_system_message(GameData.text(_genie_stop_text(reason)), NOTICE_COLOR)

		var stopped: = KoGenieRules.stop_log(_genie_wait_log, _now())
		_genie_wait_log = stopped[0]
		if not (stopped[1] as Array).is_empty():
			_genie_send_wait_log(KoGenieRules.LOG_STOP, int(stopped[1][0]), float(stopped[1][1]), reason)

		if not dead:
			if _target_or_pos_move:
				_command_move_stop()
			if attacking:
				_stop_auto_attack()

	_refresh_genie_mark(my_id)
	_refresh_genie_bar()



func _genie_refusal_text(refusal: int) -> String:
	match refusal:
		KoGenieRules.START_LEVEL, KoGenieRules.START_JOB:
			return GameData.text(IDS_GENIE_NOT_ENTITLED)
		KoGenieRules.START_ZONE:
			return GameData.text(IDS_GENIE_ZONE)
		KoGenieRules.START_PREMIUM:
			return KoPremiumFeatureRules.notice()
		KoGenieRules.START_NOT_PREMIUM_CHAR:
			return KoPremiumFeatureRules.NOTICE_NOT_PREMIUM_CHAR
	return GameData.text(IDS_GENIE_CANNOT_START)

func _genie_stop_text(reason: int) -> int:
	match reason:
		KoGenieRules.STOP_DEAD:
			return IDS_GENIE_DEAD
		KoGenieRules.STOP_ZONE:
			return IDS_GENIE_LEFT_AREA
		KoGenieRules.STOP_BUSY:
			return IDS_GENIE_BUSY
		KoGenieRules.STOP_TOWN:
			return IDS_GENIE_TOWN
		KoGenieRules.STOP_HIDDEN:
			return IDS_GENIE_HIDDEN
		KoGenieRules.STOP_PREMIUM:
			return KoPremiumFeatureRules.TEXT_NOTICE
	return IDS_GENIE_STOPPED




func _genie_anchor_at(at: Vector3) -> void :
	_genie_move_anchor(at)
	_genie_given_up.clear()
	_genie_hit_us.clear()
	_genie_walk = KoGenieRules.no_walk()
	_genie_block = KoGenieRules.no_block()
	_genie_start = at




func _genie_move_anchor(to: Vector3) -> void :
	if _target_or_pos_move and _move_target_id < 0 and _move_target_pos == _genie_anchor:
		_set_move_target_pos(to)
	_genie_walk = KoGenieRules.walk_after_place_shift(_genie_walk, _genie_flat_distance(_genie_anchor, to))
	_genie_anchor = to




func _genie_update_anchor() -> void :
	var leader: = int(party_members[0].get("id", -1)) if not party_members.is_empty() else -1
	var leader_in_sight: bool = users.has(leader) and users[leader].has("position") and not _unseen(leader)
	match KoGenieRules.anchor_source_of(int(genie_settings["movement"]), party_members.size() >= 2, leader == my_id, 
			leader_in_sight):
		KoGenieRules.ANCHOR_SELF:
			_genie_move_anchor(_position)
		KoGenieRules.ANCHOR_LEADER:
			_genie_move_anchor(_chr_position(leader))



func _genie_holds_place() -> bool:
	return KoGenieRules.holds_place(genie_running, int(genie_settings["movement"]))




func _genie_on_warp(before: Vector3, after: Vector3) -> void :
	if genie_running and KoGenieRules.reanchors_after_warp(_genie_flat_distance(before, after)):
		_genie_anchor_at(after)





func _genie_on_monster_hit(npc_id: int, victim: int) -> void :
	if not genie_running or not npcs.has(npc_id):
		return
	if victim == my_id or _in_my_party(victim):
		_genie_hit_us[npc_id] = _now()

func _refresh_genie_bar() -> void :
	if _genie_bar == null:
		return

	if _genie_bar.visible != _genie_entitled():
		_genie_bar.set_ui_visible(_genie_entitled())
	_genie_bar.set_state(genie_running, _genie_seconds_now())


func _refresh_genie_mark(id: int) -> void :
	var plate: KoNameplate = _nameplates.get(id)
	if plate == null:
		return
	if id == my_id:
		plate.set_genie(genie_running)
	elif users.has(id):
		plate.set_genie(int(users[id].get("genie", 0)) != 0)



func _genie_slot_accepts(kind: int, skill_id: int) -> bool:


	if not _genie_transform_row(skill_id).is_empty():
		return kind == KoGenieRules.SLOT_SUPPORT
	var entry: = GameData.skill(skill_id)
	if entry.is_empty():
		return false
	if not KoGenieRules.class_may_cast(int(entry.get("need_skill", 0)), my_class):
		return false
	var type3: = GameData.skill_type(skill_id, 3)
	var recovery: = _is_recovery_item(skill_id, entry)
	var item_skill: = skill_id >= GameData.ITEM_MAGIC_ID_MIN
	return KoGenieRules.slot_accepts(kind, item_skill, 
		int(entry.get("type1", 0)), int(entry.get("type2", 0)), int(entry.get("target", 0)), 
		KoGenieRules.skill_gives_health(item_skill, recovery, int(type3.get("dd_type", 0)), 
			int(type3.get("start_damage", 0)), int(type3.get("dura_damage", 0))), 
		recovery and int(type3.get("dd_type", 0)) == 2, 
		KoGenieRules.skill_costs_health(int(entry.get("hp", 0))), 
		int(GameData.skill_type(skill_id, 4).get("buff_type", 0)))







func _genie_transform_pick(slot: int, skill_id: int) -> bool:
	var opener_item: = int(GameData.skill(skill_id).get("exhaust_item", 0))
	if not KoGenieRules.opens_transform_pick(skill_id, opener_item):
		return false
	if _disguise_window != null:
		_disguise_window.open(opener_item, slot)
	return true



func _genie_transform_row(skill_id: int) -> Dictionary:
	if not KoTransformRules.is_disguise_family(skill_id) or KoTransformRules.is_opener(skill_id):
		return {}
	for row: Dictionary in GameData.disguise_rows(KoTransformRules.ITEM_SCROLL):
		if int(row.get("skill", 0)) == skill_id:
			return row if KoGenieRules.is_transform_slot(skill_id, int(row.get("item", 0))) else {}
	return {}




func _genie_transform_unfit(skill_id: int) -> String:
	var row: = _genie_transform_row(skill_id)
	if row.is_empty():
		return ""
	var class_mask: = int(GameData.skill_type(skill_id, 6).get("class_mask", 0))
	var text_id: = KoGenieRules.transform_slot_unfit_text(my_level, int(row.get("level", 0)), 
		KoTransformRules.class_allowed(class_mask, KoTransformRules.family_of_class(my_class)))
	if text_id == 0:
		return ""
	var note: = str(row.get("note", ""))
	return note if text_id == KoTransformRules.TEXT_CLASS and note != "" else GameData.text(text_id)



func _disguise_allowed_here() -> bool:
	return KoTransformRules.disguise_allowed_in_zone(KoZoneMirror.source_of(Session.zone_id), 
		zone_ability_type == Op.ZONE_ABILITY_NEUTRAL)




func _genie_transform_ready(skill_id: int) -> bool:
	return KoGenieRules.transform_slot_ready(transform_look != 0, 
		float(_genie_transform_wait.get(skill_id, 0.0)) > _now(), 
		_inventory_count(KoTransformRules.ITEM_SCROLL), _disguise_allowed_here(), 
		_genie_transform_unfit(skill_id) == "")



func _genie_put_on_transform(skill_id: int) -> void :
	_genie_transform_wait[skill_id] = _now() + KoGenieRules.TRANSFORM_ANSWER_SECONDS
	send_magic(Op.MAGIC_EFFECTING, skill_id, my_id)



func _genie_transform_refused(skill_id: int) -> void :
	if float(_genie_transform_wait.get(skill_id, 0.0)) > _now():
		_genie_transform_wait[skill_id] = _now() + KoGenieRules.TRANSFORM_REFUSED_SECONDS


func _apply_pending_genie() -> void :
	var spec: = _pending_genie
	_pending_genie = {}
	var lists: = {"attack": "attack", "recover": "recover", "support": "support"}
	var singles: = {"hp": "hp_potion", "mp": "mp_potion"}
	for key: String in spec:
		var value: = str(spec[key])
		if lists.has(key):
			var ids: = value.split(",", false)
			for index in mini(ids.size(), (genie_settings[lists[key]] as Array).size()):
				genie_settings[lists[key]][index] = int(ids[index])
		elif singles.has(key):
			genie_settings[singles[key]] = int(value)
		elif key == "targets":
			var names: = value.split(",", false)
			for index in mini(names.size(), KoGenieRules.TARGET_SLOTS):
				genie_settings["targets"][index] = names[index]
		elif genie_settings.has(key) and not (genie_settings[key] is Array):
			genie_settings[key] = int(value)
	KoGenieRules.sanitize(genie_settings)
	if _genie_window != null:
		_genie_window.set_settings(genie_settings)
	print("GENIE deneme ayar: ", genie_settings)
	send_genie_settings()

	if spec.has("open") and _genie_window != null:
		_command_toggle_genie()
		_genie_window.select_tab(int(str(spec["open"])))
	if int(str(spec.get("start", 1))) != 0:
		send_genie_start()


func _tick_genie(delta: float) -> void :
	if not _pending_genie.is_empty() and in_world and not _zone_loading:
		_pending_genie_in -= delta
		if _pending_genie_in <= 0.0:
			_pending_genie_in = float(_pending_genie.get("at", 6.0))
			if _pending_genie.has("armed"):
				_apply_pending_genie()
			else:
				_pending_genie["armed"] = 1

	if _genie_save_in >= 0.0:
		_genie_save_in -= delta
		if _genie_save_in < 0.0:
			send_genie_settings()

	_genie_bar_in -= delta
	if _genie_bar_in <= 0.0:
		_genie_bar_in = 0.5
		_refresh_genie_bar()


	if _genie_window != null and _genie_window.visible and _genie_window.shows_targets():
		_genie_targets_in -= delta
		if _genie_targets_in <= 0.0:
			_genie_targets_in = KoGenieRules.TARGET_LIST_SECONDS
			_genie_window.set_targets_in_sight(_genie_names_in_sight())
	else:
		_genie_targets_in = 0.0


	if not genie_running or _harpy_held:
		_genie_show_wait(KoGenieRules.WAIT_NONE)
		return

	_genie_brain_in -= delta
	if _genie_brain_in > 0.0:
		return
	_genie_brain_in = KoGenieRules.BRAIN_SECONDS



	if delta >= 1.0:
		return


	_genie_update_anchor()
	var seen: = _genie_snapshot()
	var action: = KoGenieRules.decide(seen)

	_genie_walk = KoGenieRules.walk_after(_genie_walk, int(action[0]))

	_genie_block = KoGenieRules.block_after(_genie_block, int(action[0]))
	if _debug_skill and action != _genie_last_action:
		_genie_last_action = action
		var aimed: = int(action[2])
		print("GENIE karar: ", action, " konum ", _position.snapped(Vector3.ONE * 0.1), 
			" can ", hp, "/", max_hp, " mana ", mp, "/", max_mp, " hedef ", target_id, 
			" ad ", str(npcs.get(aimed, users.get(aimed, {})).get("name", "")), 
			" bize saldiriyor " if aimed >= 0 and _genie_attacks_us(aimed) else "")
	_genie_acting = true
	_genie_act(action)
	_genie_acting = false

	_genie_show_wait(KoGenieRules.wait_reason_of(action, seen, 
		_genie_held_kind() if seen["held"] else KoGenieRules.WAIT_NONE, 
		KoGenieRules.out_of_area_recent(_now() - _genie_out_of_area_at if _genie_out_of_area_at >= 0.0 else -1.0), 
		_genie_mana_short()))




func _genie_show_wait(reason: int) -> void :
	if not genie_running and int(_genie_wait["shown"]) == KoGenieRules.WAIT_NONE\
	and int(_genie_wait_log["reason"]) == KoGenieRules.WAIT_NONE:
		return
	var at: = _now()
	_genie_wait = KoGenieRules.wait_shown_after(_genie_wait, reason, at) if genie_running else KoGenieRules.no_wait()
	var step: = KoGenieRules.wait_log_after(_genie_wait_log, int(_genie_wait["shown"]), at)
	_genie_wait_log = step[0]
	if not (step[1] as Array).is_empty():
		_genie_send_wait_log(KoGenieRules.LOG_WAIT, int(step[1][0]), float(step[1][1]), KoGenieRules.STOP_NONE)
	var text: = KoGenieRules.wait_text(int(_genie_wait["shown"]))
	if _genie_bar != null and _genie_bar.reason != text:
		_genie_bar.set_reason(text)



func _genie_send_wait_log(event: String, reason: int, seconds: float, stop_reason: int) -> void :
	Platform.report_genie_wait(KoGenieRules.wait_log_query(event, 
		KoGenieRules.class_key_of(GameData.represent_class(my_class)), reason, seconds, stop_reason, Session.zone_id, 
		Packs.build_id()))



func _genie_held_kind() -> int:
	return KoGenieRules.held_kind_of(_zone_loading or not in_world, _stunned, _per_trading() or _merchant_locked(), 
		_region_state != REGION_NONE)


func _genie_mana_short() -> bool:
	for skill_id: int in genie_settings["attack"]:
		if skill_id > 0 and _mana_left() < int(GameData.skill(skill_id).get("mp", 0)):
			return true
	return false



func _genie_skill_refused(skill_id: int) -> void :
	var now: = _now()
	var count: = 1
	if _genie_refused.has(skill_id):
		var last: Array = _genie_refused[skill_id]
		var waited: = KoGenieRules.refused_skill_wait(int(last[0]))
		if now <= float(last[1]) + waited:
			count = int(last[0]) + 1
	_genie_refused[skill_id] = [count, now + KoGenieRules.refused_skill_wait(count)]





func _genie_support_answer(skill_id: int, member: int, answer: int, effect_seconds: float = 0.0) -> void :
	if not genie_running or member < 0 or member == my_id:
		return
	var cast_seconds: = int(GameData.skill(skill_id).get("cast_time", 0)) / 10.0 * _attack_delta
	_genie_support_next["%d:%d" % [skill_id, member]] = _now()\
	+ KoGenieRules.support_wait_after(answer, cast_seconds, effect_seconds)

	if answer == KoGenieRules.SUPPORT_LANDED and GameData.skill_tables(skill_id).has(4):
		_genie_group_lost.erase("%d:%d" % [int(GameData.skill_type(skill_id, 4).get("buff_type", 0)), member])


func _genie_member_waits(skill_id: int, member: int) -> bool:
	return float(_genie_support_next.get("%d:%d" % [skill_id, member], 0.0)) > _now()







func _genie_on_party_buff_end(member: int, buff_type: int, reason: int) -> void :
	if member < 0 or member == my_id or not KoPartyRules.buff_end_asks_for_recast(reason):
		return
	for key: String in _genie_support_next.keys():
		var parts: = key.split(":")
		var skill_id: = int(parts[0])
		if int(parts[1]) == member and GameData.skill_tables(skill_id).has(4)\
		and int(GameData.skill_type(skill_id, 4).get("buff_type", 0)) == buff_type:
			_genie_support_next.erase(key)
	if genie_running:
		_genie_group_lost["%d:%d" % [buff_type, member]] = true



func _genie_forget_member(member: int) -> void :
	var tail: = ":%d" % member
	for record: Dictionary in [_genie_support_next, _genie_group_lost]:
		for key: String in record.keys():
			if key.ends_with(tail):
				record.erase(key)


func _genie_forget_party() -> void :
	_genie_support_next.clear()
	_genie_group_lost.clear()





func _genie_group_support_reached(skill_id: int, buff_type: int) -> Array:
	var keys: Array = []
	if _genie_group_lost.is_empty():
		return keys
	var radius: = int(GameData.skill_type(skill_id, 4).get("radius", 0))
	for member: Dictionary in _genie_party_in_sight():
		var id: = int(member["id"])
		var key: = "%d:%d" % [buff_type, id]
		if _genie_group_lost.has(key) and KoGenieRules.group_support_reaches(
				KoBlinkRules.area_skill_reaches(_blink_of_body(_avatar_of(id))), 
				_genie_flat_distance(_chr_position(id), _position), radius):
			keys.append(key)
	return keys





func _genie_group_support_cast(skill_id: int) -> void :
	if _genie_group_lost.is_empty() or not GameData.skill_tables(skill_id).has(4)\
	or not KoGenieRules.is_group_support(int(GameData.skill(skill_id).get("target", 0))):
		return
	for key: String in _genie_group_support_reached(skill_id, 
			int(GameData.skill_type(skill_id, 4).get("buff_type", 0))):
		_genie_group_lost.erase(key)



func _genie_heal_awaited(target: int) -> bool:
	for skill_id: int in genie_settings["recover"]:
		if skill_id <= 0:
			continue
		if _sent_casts.awaits(skill_id, target):
			return true

		if KoGenieRules.is_group_recover(int(GameData.skill(skill_id).get("target", 0)))\
		and _sent_casts.awaits(skill_id, -1):
			return true
	return false


func _genie_held() -> bool:
	if _zone_loading or not in_world or _stunned:
		return true
	if _per_trading() or _merchant_locked():
		return true



	if _messages != null:
		var box: = _messages.focus_box()
		if box != null and box.behaviour != PARTY_INVITE_BOX:
			return true
	return _region_state != REGION_NONE






func _genie_skill_state(skill_id: int, target: int) -> int:
	if skill_id <= 0 or dead:
		return KoGenieRules.SKILL_NO
	var entry: = GameData.skill(skill_id)
	if entry.is_empty():
		return KoGenieRules.SKILL_NO


	if not KoGenieRules.class_may_cast(int(entry.get("need_skill", 0)), my_class):
		return KoGenieRules.SKILL_NO
	if _genie_refused.has(skill_id) and float(_genie_refused[skill_id][1]) > _now():
		return KoGenieRules.SKILL_NO
	if transform_look != 0 and not KoTransformRules.acts_as_player(transform_kind)\
	and not GameData.skill_tables(skill_id).has(6):
		return KoGenieRules.SKILL_NO

	var wait: = 0.0
	if int(entry.get("anim_start", -1)) > 0:
		if _is_skill_locked():

			wait = maxf(maxf(_skill_delay, _stun_time if _stunned else 0.0), KoGenieRules.LOCK_MOMENT_SECONDS)
		wait = maxf(wait, float(_recast_times.get(skill_id, 0.0)))
	else:
		wait = maxf(wait, float(_non_action_recast_times.get(skill_id, 0.0)))
		if _non_action_casting:
			wait = maxf(wait, maxf(_non_action_cast_time, KoGenieRules.LOCK_MOMENT_SECONDS))
	if _is_recovery_item(skill_id, entry):
		wait = maxf(wait, _potion_group_time)
	if KoSkillRules.shares_hp_scroll_wait(skill_id):
		wait = maxf(wait, _hp_scroll_wait_time)
	wait = maxf(wait, _type_gate_left(skill_id, entry))

	_message_mute += 1
	var usable: = _check_valid_condition(target, skill_id, entry)
	_message_mute -= 1

	if usable and target != my_id and target >= 0:
		usable = _genie_skill_reaches(skill_id, entry, target)
	return KoGenieRules.skill_state_of(usable, wait)

func _genie_skill_ready(skill_id: int, target: int) -> bool:
	return _genie_skill_state(skill_id, target) == KoGenieRules.SKILL_READY




func _genie_skill_reaches(skill_id: int, entry: Dictionary, target: int) -> bool:
	var record: Dictionary = npcs.get(target, users.get(target, {}))
	return _has_record(target) and not _is_avatar_dead(target) and not _unseen(target)\
	and record.has("position")\
	and _skill_reaches(skill_id, entry, _chr_position(target), 
		_avatar_radius(_player) + 1.0 + _avatar_radius(_avatar_of(target)))




func _genie_skill_place(skill_id: int, target: int, at_state: int) -> int:
	var entry: = GameData.skill(skill_id)
	return KoGenieRules.place_of(at_state, _genie_skill_state(skill_id, -1), 
		not entry.is_empty() and _genie_skill_reaches(skill_id, entry, target))



func _genie_potion_count(skill_id: int) -> int:
	if skill_id <= 0:
		return 0
	var item_id: = int(GameData.skill(skill_id).get("exhaust_item", 0))
	if item_id <= 0:
		return 0
	return KoGenieRules.potion_count(_inventory_count(item_id), GameData.is_stackable(item_id))


func _genie_out_of_arrows() -> bool:
	if not ((my_class % 100) in [2, 7, 8]):
		return false
	var shot: = _archery_skill()
	var entry: = GameData.skill(shot)
	var need: = int(entry.get("need_item", 0))
	var right_class: = GameData.item_class(_equipped_id(ITEM_SLOT_HAND_RIGHT))
	var left_class: = GameData.item_class(_equipped_id(ITEM_SLOT_HAND_LEFT))
	if need != right_class / 10 and need != left_class / 10:
		return false
	var check: = _has_required_exhaust_item(shot, entry)
	return not check[0] and check[1]


func _genie_hand(slot: int) -> Array:
	var item_id: = _equipped_id(slot)
	if item_id <= 0 or equipped.size() <= slot or not (equipped[slot] is Dictionary):
		return [GameData.ITEM_CLASS_UNKNOWN, 1]
	return [GameData.item_class(item_id), int(equipped[slot].get("durability", 1))]


func _genie_party_in_sight() -> Array:
	var found: Array = []
	for member: Dictionary in party_members:
		var id: = int(member.get("id", -1))
		if id < 0 or id == my_id or int(member.get("hp", 0)) <= 0:
			continue
		if users.has(id) and users[id].has("position") and not _is_avatar_dead(id) and not _unseen(id):
			found.append(member)
	return found


func _genie_reach() -> float:
	var reach: = _attack_range()
	for skill_id: int in genie_settings["attack"]:
		if skill_id > 0:
			reach = maxf(reach, float(int(GameData.skill(skill_id).get("range", 0))))
	return reach

func _genie_flat_distance(a: Vector3, b: Vector3) -> float:
	return Vector2(a.x - b.x, a.z - b.z).length()



func _genie_attacks_us(npc_id: int) -> bool:
	return KoGenieRules.attacks_us(_now() - float(_genie_hit_us[npc_id]) if _genie_hit_us.has(npc_id) else -1.0)




func _genie_reaches_from_here(id: int) -> bool:
	var shot: = _bow_auto_attack_skill()
	var plain: = _genie_skill_reaches(shot, GameData.skill(shot), id) if shot != 0 else _is_attackable(id, false)
	var skill: = false
	for skill_id: int in genie_settings["attack"]:
		skill = skill or (skill_id > 0 and _genie_skill_reaches(skill_id, GameData.skill(skill_id), id))
	return KoGenieRules.reaches_from_here(_genie_skills_only(), plain, skill)






func _genie_pick_target() -> int:
	var now: = _now()
	var reach: = _genie_reach()
	var attack_range: = int(genie_settings["attack_range"])
	var activity_range: = int(genie_settings["activity_range"])
	var filter_on: = (int(genie_settings["switches"]) & KoGenieRules.SWITCH_TARGETS) != 0
	var walks: = KoGenieRules.walks(int(genie_settings["movement"]))
	var best: = -1
	var best_distance: = INF
	var best_attacks: = false
	var keep_target: = false

	for id: int in npcs:
		var entry: Dictionary = npcs[id]
		if not entry.has("position") or _unseen(id):
			continue
		var at: = _chr_position(id)
		var distance: = _genie_flat_distance(at, _position)
		var attacks: = _genie_attacks_us(id)
		var wanted: = KoGenieRules.target_wanted(filter_on, 
			filter_on and KoGenieRules.target_index(genie_settings, str(entry.get("name", ""))) >= 0, 
			attacks)

		var quarry: = KoGenieRules.is_quarry(Op.is_monster_npc_type(int(entry.get("npc_type", -1))), 
			bool(entry.get("boss", false)))
		var alive: = not _is_avatar_dead(id)
		var hostile: = _is_hostile_id(id)
		if not KoGenieRules.is_attack_candidate(quarry, alive, hostile, distance, 
				_genie_flat_distance(at, _genie_anchor), attack_range, activity_range, reach, 
				float(_genie_given_up.get(id, 0.0)) > now, wanted, attacks, 
				walks, not walks and quarry and alive and hostile and _genie_reaches_from_here(id)):
			continue
		if id == target_id:
			if attacks:
				return id
			keep_target = true
			continue
		if best < 0 or (attacks and not best_attacks) or (attacks == best_attacks and distance < best_distance):
			best = id
			best_distance = distance
			best_attacks = attacks
	return target_id if keep_target and not best_attacks else best




func _genie_monsters_in_sight() -> Array:
	var found: Array = []
	for id: int in npcs:
		var entry: Dictionary = npcs[id]
		if not entry.has("position") or _unseen(id)\
		or not Op.is_monster_npc_type(int(entry.get("npc_type", -1)))\
		or _is_avatar_dead(id) or not _is_hostile_id(id):
			continue
		var name: = KoGenieRules.clean_target_name(str(entry.get("name", "")))
		if not name.is_empty():
			found.append([_genie_flat_distance(_chr_position(id), _position), name, id, int(entry.get("level", 0)), 
				bool(entry.get("boss", false))])
	found.sort_custom( func(a: Array, b: Array) -> bool: return float(a[0]) < float(b[0]))
	return found



func _genie_names_in_sight() -> Array[String]:
	var names: Array[String] = []
	for monster: Array in _genie_monsters_in_sight():
		if not KoGenieRules.is_quarry(true, bool(monster[4])):
			continue
		var twice: = false
		for other in names:
			if KoGenieRules.same_target_name(other, str(monster[1])):
				twice = true
				break
		if not twice:
			names.append(str(monster[1]))
	return names



func _monster_ids_in_sight() -> Array:
	var monsters: Array = []
	for monster: Array in _genie_monsters_in_sight():
		monsters.append([str(monster[1]), int(monster[3]), int(monster[2])])
	return KoDropSearchRules.nearby_ids(monsters)







func _genie_recover_target(skill_id: int) -> Array:
	var moral: = int(GameData.skill(skill_id).get("target", 0))
	if KoGenieRules.is_group_recover(moral):
		return _genie_group_recover(skill_id)
	var threshold: = int(genie_settings["recover_percent"])
	var candidates: Array = [[my_id, hp, max_hp]]
	for member: Dictionary in _genie_party_in_sight():
		candidates.append([int(member["id"]), int(member.get("hp", 0)), int(member.get("max_hp", 0))])

	var best: = -1
	var best_percent: = KoGenieRules.PERCENT_MAX + 1
	var pending: = false
	for candidate: Array in candidates:
		var id: int = candidate[0]

		if not KoGenieRules.recover_candidate(moral, id == my_id)\
		or not KoGenieRules.needs_recovery(candidate[1], candidate[2], threshold)\
		or _genie_member_waits(skill_id, id):
			continue
		var percent: = KoGenieRules.percent_of(candidate[1], candidate[2])
		var state: = KoGenieRules.recover_state_of(_genie_skill_state(skill_id, id), _genie_heal_awaited(id))
		if state == KoGenieRules.SKILL_SOON:
			pending = true
		elif state == KoGenieRules.SKILL_READY and percent < best_percent:
			best = id
			best_percent = percent
	return [best, pending, KoGenieRules.RECOVER_SINGLE]







func _genie_group_recover(skill_id: int) -> Array:
	var bodies: Array = [[hp, max_hp, 0.0, KoBlinkRules.area_skill_reaches(_my_blink()), _genie_heal_awaited(my_id)]]
	for member: Dictionary in _genie_party_in_sight():
		var id: = int(member["id"])
		bodies.append([int(member.get("hp", 0)), int(member.get("max_hp", 0)), 
			_genie_flat_distance(_chr_position(id), _position), 
			KoBlinkRules.area_skill_reaches(_blink_of_body(_avatar_of(id))), _genie_heal_awaited(id)])
	var look: = KoGenieRules.look_at_group_recover(bodies, int(GameData.skill_type(skill_id, 3).get("radius", 0)), 
		int(genie_settings["recover_percent"]), _genie_skill_state(skill_id, my_id), my_id)
	return [look[0], look[1], look[2]]



func _genie_support_target(slot: int, skill_id: int) -> Array:


	if not _genie_transform_row(skill_id).is_empty():
		return [my_id if _genie_transform_ready(skill_id) else -1, false]
	var entry: = GameData.skill(skill_id)
	var type4: = GameData.skill_type(skill_id, 4)
	if entry.is_empty() or type4.is_empty():
		return [-1, false]


	var pending: = false
	var buff_type: = int(type4.get("buff_type", 0))
	if not KoGenieRules.support_effect_held(_type4_skills.has(buff_type), _suspended_item_buffs.has(buff_type)):
		var state: = _genie_skill_state(skill_id, my_id)
		if state == KoGenieRules.SKILL_READY:
			return [my_id, false]
		pending = state == KoGenieRules.SKILL_SOON





	if KoGenieRules.is_group_support(int(entry.get("target", 0)))\
	and not _genie_group_support_reached(skill_id, buff_type).is_empty():
		var state: = _genie_skill_state(skill_id, KoGenieRules.support_cast_target(int(entry.get("target", 0)), my_id))
		if state == KoGenieRules.SKILL_READY:
			return [my_id, false]
		pending = pending or state == KoGenieRules.SKILL_SOON


	if (int(genie_settings["support_party"]) & (1 << slot)) == 0\
	or not KoGenieRules.party_tick_applies(int(entry.get("target", 0))):
		return [-1, pending]

	for member: Dictionary in _genie_party_in_sight():
		var id: = int(member["id"])
		if _genie_member_waits(skill_id, id):
			continue
		var state: = _genie_skill_state(skill_id, id)
		if state == KoGenieRules.SKILL_READY:
			return [id, false]
		pending = pending or state == KoGenieRules.SKILL_SOON
	return [-1, pending]


func _genie_snapshot() -> Dictionary:
	var now: = KoGenieRules.empty_snapshot()
	var settings: = genie_settings
	var switches: = int(settings["switches"])
	now["settings"] = settings
	now["running"] = genie_running
	now["dead"] = dead
	now["held"] = _genie_held()
	now["manual"] = _now() < _genie_manual_until or _move_keys_down()

	now["casting"] = _magic_id > 0
	now["health"] = hp
	now["max_health"] = max_hp
	now["mana"] = mp
	now["max_mana"] = max_mp

	var hp_potion: = int(settings["hp_potion"])
	var mp_potion: = int(settings["mp_potion"])
	now["hp_potions"] = _genie_potion_count(hp_potion)
	now["mp_potions"] = _genie_potion_count(mp_potion)
	now["out_of_arrows"] = _genie_out_of_arrows()
	now["party_broken"] = _genie_party_at_start and party_members.size() < 2
	var alive_others: = 0
	for member: Dictionary in party_members:
		if int(member.get("id", -1)) != my_id and int(member.get("hp", 0)) > 0:
			alive_others += 1
	now["only_survivor"] = party_members.size() >= 2 and alive_others == 0

	now["weapon_broken"] = KoGenieRules.weapon_broken(
		[_genie_hand(ITEM_SLOT_HAND_RIGHT), _genie_hand(ITEM_SLOT_HAND_LEFT)])

	now["hp_potion_ready"] = int(now["hp_potions"]) > 0 and _genie_skill_ready(hp_potion, my_id)
	now["mp_potion_ready"] = int(now["mp_potions"]) > 0 and _genie_skill_ready(mp_potion, my_id)


	if (switches & KoGenieRules.SWITCH_RECOVERY) != 0:
		for slot in KoGenieRules.RECOVER_SLOTS:
			var skill_id: = int(settings["recover"][slot])
			if skill_id > 0:
				var found: = _genie_recover_target(skill_id)
				now["recover_target"][slot] = found[0]
				now["recover_pending"] = now["recover_pending"] or found[1]
				now["recover_use"][slot] = found[2]

	if (switches & KoGenieRules.SWITCH_SUPPORT) != 0:
		for slot in KoGenieRules.SUPPORT_SLOTS:
			var skill_id: = int(settings["support"][slot])
			if skill_id > 0:
				var found: = _genie_support_target(slot, skill_id)
				now["support_target"][slot] = found[0]
				now["support_pending"] = now["support_pending"] or found[1]

	if (switches & KoGenieRules.SWITCH_ATTACK) != 0:
		var target: = _genie_pick_target()
		now["attack_target"] = target
		if target >= 0:
			for slot in KoGenieRules.ATTACK_SLOTS:
				now["attack_state"][slot] = _genie_skill_state(int(settings["attack"][slot]), target)


			var shot_skill: = _bow_auto_attack_skill()
			var attackable: = _is_attackable(target, false)
			var awaited_skill_reads: = false
			for slot in KoGenieRules.ATTACK_SLOTS:
				var awaited: = int(settings["attack"][slot])
				if awaited > 0 and int(now["attack_state"][slot]) != KoGenieRules.SKILL_NO\
				and KoSkillRules.queued_skill_drops_on_move(int(GameData.skill(awaited).get("cast_time", 0))):
					awaited_skill_reads = true
			now["plain_attack_in_the_way"] = KoGenieRules.plain_attack_in_the_way(shot_skill != 0, attackable, 
				KoGenieRules.walks(int(settings["movement"])), awaited_skill_reads)



			if (switches & KoGenieRules.SWITCH_SKILLS_ONLY) != 0:
				for slot in KoGenieRules.ATTACK_SLOTS:
					var skill_id: = int(settings["attack"][slot])
					if skill_id > 0:
						now["attack_place"][slot] = _genie_skill_place(skill_id, target, 
							int(now["attack_state"][slot]))
			else:
				var shot_place: = KoGenieRules.PLACE_FINE
				if shot_skill != 0:
					shot_place = _genie_skill_place(shot_skill, target, _genie_skill_state(shot_skill, target))
				now["plain_place"] = KoGenieRules.plain_place_of(shot_skill != 0, shot_place, attackable)

	now["at_anchor"] = _genie_flat_distance(_position, _genie_anchor) <= KoGenieRules.ANCHOR_REACH
	now["can_go_home"] = KoGenieRules.health_lets_go_home(hp, max_hp)


	now["since_attack_skill"] = -1.0 if _genie_attack_skill_at < 0.0 else _now() - _genie_attack_skill_at
	return now


func _genie_act(action: Array) -> void :
	var slot: int = action[1]
	var target: int = action[2]
	match int(action[0]):
		KoGenieRules.ACT_TOWN:


			if _now() >= _genie_retry_at:
				_genie_retry_at = _now() + KoGenieRules.RETRY_SECONDS
				send_genie_town(slot)
		KoGenieRules.ACT_HP_POTION:
			_msg_send_magic_process(my_id, int(genie_settings["hp_potion"]))
		KoGenieRules.ACT_MP_POTION:
			_msg_send_magic_process(my_id, int(genie_settings["mp_potion"]))
		KoGenieRules.ACT_RECOVER:
			_msg_send_magic_process(target, int(genie_settings["recover"][slot]))
		KoGenieRules.ACT_SUPPORT:
			var skill_id: = int(genie_settings["support"][slot])

			if not _genie_transform_row(skill_id).is_empty():
				_genie_put_on_transform(skill_id)
				return


			if _msg_send_magic_process(KoGenieRules.support_cast_target(
					int(GameData.skill(skill_id).get("target", 0)), target), skill_id):
				_genie_support_answer(skill_id, target, KoGenieRules.SUPPORT_SENT)
		KoGenieRules.ACT_ATTACK_SKILL:
			_genie_attack_skill(target, int(genie_settings["attack"][slot]))
		KoGenieRules.ACT_AWAIT_SKILL:
			_genie_await_skill(target)
		KoGenieRules.ACT_APPROACH:
			_genie_approach(target)
		KoGenieRules.ACT_BLOCKED:
			_genie_blocked(target)
		KoGenieRules.ACT_ATTACK:
			_genie_attack(target)
		KoGenieRules.ACT_GO_BACK:
			_genie_go_back()
		KoGenieRules.ACT_STAND:

			if _target_or_pos_move:
				_command_move_stop()


func _genie_skills_only() -> bool:
	return (int(genie_settings["switches"]) & KoGenieRules.SWITCH_SKILLS_ONLY) != 0




func _genie_clear_way() -> void :
	if attacking and (_bow_auto_attack_skill() != 0 or _genie_skills_only()):
		_stop_auto_attack()
	if _target_or_pos_move:
		_command_move_stop()



func _genie_attack_skill(target: int, skill_id: int) -> void :
	if target_id != target:
		_target_select(target)
	if target_id != target:
		return
	_genie_clear_way()
	if _moving:
		return

	if _msg_send_magic_process(target, skill_id):
		_genie_attack_skill_at = _now()



func _genie_await_skill(target: int) -> void :
	if target >= 0 and target_id != target:
		_target_select(target)
	_genie_clear_way()


func _genie_give_up(target: int) -> void :
	if _debug_skill:
		print("GENIE vazgecti: hedef ", target, " ad ", str(npcs.get(target, {}).get("name", "")))
	_genie_given_up[target] = _now() + KoGenieRules.BLACKLIST_SECONDS
	_genie_walk = KoGenieRules.no_walk()
	_genie_block = KoGenieRules.no_block()
	_clear_target()
	if _target_or_pos_move:
		_command_move_stop()


func _genie_give_up_if_stuck(target: int) -> bool:
	var distance: = _genie_flat_distance(_chr_position(target), _position)
	if not KoGenieRules.walk_stuck(_genie_walk, target, distance):
		return false
	_genie_give_up(target)
	return true




func _genie_blocked(target: int) -> void :
	if target_id != target:
		_target_select(target)
	_genie_clear_way()
	if KoGenieRules.block_lasts(_genie_block, target, _genie_attacks_us(target)):
		_genie_give_up(target)


func _genie_attack(target: int) -> void :
	if target_id != target:
		_target_select(target)
	if target_id != target:
		return

	if _is_attackable(target, false):
		_genie_walk = KoGenieRules.no_walk()
		if not attacking:
			_attack_or_approach(target, false)
		return

	if _genie_give_up_if_stuck(target):
		return

	if not _target_or_pos_move or _move_target_id != target:
		_attack_or_approach(target, false)




func _genie_approach(target: int) -> void :
	if target_id != target:
		_target_select(target)
	if target_id != target:
		return
	if attacking:
		_stop_auto_attack()
	if _genie_give_up_if_stuck(target):
		return
	_set_move_target_pos(_chr_position(target))







func _genie_go_back() -> void :
	var distance: = _genie_flat_distance(_position, _genie_anchor)
	var elsewhere: = KoGenieRules.walks_elsewhere(_target_or_pos_move, _move_target_id, _move_target_pos == _genie_anchor)
	_genie_walk = KoGenieRules.walk_before_go_back(_genie_walk, elsewhere)
	if KoGenieRules.walk_stuck(_genie_walk, KoGenieRules.WALK_TO_ANCHOR, distance):
		if _target_or_pos_move:
			_command_move_stop()
		if not KoGenieRules.stuck_walk_stops(int(genie_settings["movement"])):
			return
		_genie_walk = KoGenieRules.no_walk()
		if KoGenieRules.place_shift_allowed(_genie_flat_distance(_genie_start, _position), 
				int(genie_settings["activity_range"])):
			_genie_move_anchor(_position)
			return
		_system_message(GameData.text(IDS_GENIE_STUCK), NOTICE_COLOR)
		send_genie_stop()
		return

	if attacking:
		_stop_auto_attack()
	if not _target_or_pos_move or elsewhere:
		_set_move_target_pos(_genie_anchor)


# KO_Tracker PvE otomasyonu. Eylemler Godot istemcisinin mevcut
# hedef/secim/hareket/saldiri fonksiyonlari uzerinden yurur.
func tracker_set_automation(
	enabled: bool, stay_in_place: bool, mode: String = "pve",
	attack_distance: int = 50, target_names: Array = [],
	attack_skills: Array = [], timed_skills: Array = [],
	attack_skill_interval_ms: int = 800, area_enabled: bool = false,
	area_x: float = 0.0, area_z: float = 0.0,
	timed_skills_enabled: bool = false, r_attack: bool = false,
	follow_leader: bool = false
) -> Dictionary:
	if mode != "pve" and mode != "pvp":
		mode = "pve"
	var previous_target: int = _tracker_auto_target_id
	_tracker_auto_enabled = enabled
	_tracker_r_attack = r_attack
	_tracker_follow_leader_enabled = follow_leader
	_tracker_stay_in_place = stay_in_place
	_tracker_auto_mode = mode
	_tracker_attack_distance = clampi(attack_distance, 0, 999999)
	_tracker_attack_skill_interval = float(clampi(attack_skill_interval_ms, 100, 5000)) / 1000.0
	_tracker_area_enabled = area_enabled
	_tracker_area_anchor = Vector3(area_x, _position.y, area_z)
	_tracker_timed_enabled = timed_skills_enabled
	_tracker_target_names.clear()
	_tracker_attack_skills.clear()
	_tracker_timed_skills.clear()
	for raw_skill_id in attack_skills:
		var attack_id: int = int(raw_skill_id)
		if attack_id > 0 and not GameData.skill(attack_id).is_empty() and not _tracker_attack_skills.has(attack_id):
			_tracker_attack_skills.append(attack_id)
	for raw_timed_id in timed_skills:
		var timed_id: int = int(raw_timed_id)
		var timed_tables: Array[int] = GameData.skill_tables(timed_id)
		if timed_id > 0 and (timed_tables.has(4) or timed_tables.has(9)) and not _tracker_timed_skills.has(timed_id):
			_tracker_timed_skills.append(timed_id)
	_tracker_attack_skill_index = 0
	_tracker_timed_skill_index = 0
	for raw_name in target_names:
		var allowed_name: String = str(raw_name).strip_edges()
		if not allowed_name.is_empty() and not _tracker_target_names.has(allowed_name):
			_tracker_target_names.append(allowed_name)

	# Tracker'in baslattigi beceri-menzili hareketini kapatma/yerinde kal
	# durumunda durdur. Bu hareket hedef-ID degil konum hareketidir.
	if (not enabled or stay_in_place) and _tracker_skill_approaching:
		_command_move_stop()
		_tracker_skill_approaching = false
	elif (not enabled or stay_in_place) and previous_target >= 0\
	and _target_or_pos_move and _move_target_id == previous_target:
		_command_move_stop()

	if (not enabled or not r_attack) and previous_target >= 0 and target_id == previous_target:
		_stop_auto_attack()
	if not enabled:
		_tracker_auto_target_id = -1
	return {
		"enabled": _tracker_auto_enabled,
		"stay_in_place": _tracker_stay_in_place,
		"mode": _tracker_auto_mode,
		"attack_distance": _tracker_attack_distance,
		"attack_skill_interval_ms": int(_tracker_attack_skill_interval * 1000.0),
		"area_enabled": _tracker_area_enabled,
		"area_x": _tracker_area_anchor.x,
		"area_z": _tracker_area_anchor.z,
		"target_names": _tracker_target_names.duplicate(),
		"attack_skills": _tracker_attack_skills.duplicate(),
		"timed_skills": _tracker_timed_skills.duplicate(),
		"timed_skills_enabled": _tracker_timed_enabled,
		"follow_leader": _tracker_follow_leader_enabled
	}


var _tracker_loot_enabled := false
var _tracker_loot_session_initialized := false
var _tracker_loot_allow_approach := true
var _tracker_loot_queue: Array[Dictionary] = []
var _tracker_loot_pending_open := 0
var _tracker_loot_pending_open_since := 0.0
var _tracker_loot_pending_item := -1
var _tracker_loot_pending_item_since := 0.0
var _tracker_loot_item_attempts: Dictionary = {}
var _tracker_loot_zone_id := -1
var _tracker_loot_home_position: Vector3 = Vector3.ZERO
var _tracker_loot_home_valid := false
var _tracker_loot_had_activity := false
var _tracker_loot_move_mode := ""
var _tracker_loot_move_bundle_id := 0
var _tracker_loot_move_mob_id := 0
var _tracker_loot_returning := false
var _tracker_loot_debug_next := 0.0


func _tracker_loot_start_session(allow_approach: bool) -> void:
	_tracker_loot_session_initialized = true
	_tracker_loot_enabled = true
	_tracker_loot_allow_approach = allow_approach
	_tracker_loot_home_position = _position
	_tracker_loot_home_valid = true
	_tracker_loot_zone_id = Session.zone_id
	_tracker_loot_had_activity = false
	_tracker_loot_queue.clear()
	_tracker_loot_pending_open = 0
	_tracker_loot_pending_item = -1
	_tracker_loot_move_mode = ""
	_tracker_loot_returning = false


# Loot kuyruğu ve tüm kararlar oyun istemcisinin canlı kayıtlarından yürütülür.
func _tracker_loot_register_drop(bundle_id: int, mob_id: int) -> void:
	if not _tracker_loot_enabled or bundle_id <= 0:
		return
	for queued in _tracker_loot_queue:
		if int(queued.get("bundle_id", 0)) == bundle_id:
			return
	if not _tracker_loot_home_valid:
		_tracker_loot_home_position = _position
		_tracker_loot_home_valid = true
		_tracker_loot_zone_id = Session.zone_id
	_tracker_loot_had_activity = true
	if _tracker_loot_move_mode == "return":
		_command_move_stop()
		_tracker_loot_move_mode = ""
	_tracker_loot_queue.append({
		"bundle_id": bundle_id, "mob_id": mob_id, "state": "dropped",
		"created_at": _now(), "open_attempts": 0, "item_attempts": {}
	})
	_write("LOOT_QUEUE_ADD bundle=%d mob=%d queue=%d" % [bundle_id, mob_id, _tracker_loot_queue.size()])


func _tracker_loot_find_queue_index(bundle_id: int) -> int:
	for index in _tracker_loot_queue.size():
		if int(_tracker_loot_queue[index].get("bundle_id", 0)) == bundle_id:
			return index
	return -1


func _tracker_loot_select_next_bundle() -> int:
	# Her kutu bagimsiz bir is kaydidir. Gecerli konumu olan en yakin kutu secilir.
	# Acilmis kutunun icerik toplama islemi bitmeden baska kutuya gecilmez.
	var best_index := -1
	var best_distance := INF
	var active_move_index := -1

	for index in range(_tracker_loot_queue.size() - 1, -1, -1):
		var entry: Dictionary = _tracker_loot_queue[index]
		var state := str(entry.get("state", ""))
		var bundle_id := int(entry.get("bundle_id", 0))
		var mob_id := int(entry.get("mob_id", 0))

		if state in ["failed", "empty", "completed"]:
			_tracker_loot_queue.remove_at(index)
			_write("LOOT_QUEUE_SKIP bundle=%d reason=%s remaining=%d" % [
				bundle_id, state, _tracker_loot_queue.size()
			])
			continue

		if state == "contents":
			best_index = index
			best_distance = -1.0
			break

		var loot_match := _tracker_loot_find_bundle(bundle_id, mob_id)
		if loot_match.is_empty():
			if _now() - float(entry.get("created_at", _now())) >= 2.0:
				entry["state"] = "failed"
				_write("LOOT_QUEUE_SKIP bundle=%d reason=bundle_position_missing" % bundle_id)
			continue
			# Yeni dusen kutunun entity kaydi henuz olusmamis olabilir.
			# Bu kutu diger konumu bilinen kutularin onune gecemez.
			continue

		mob_id = int(loot_match.get("mob_id", mob_id))
		entry["mob_id"] = mob_id
		var loot_record: Dictionary = loot_match.get("record", {})
		var loot_position: Vector3 = _ground_position(loot_record.get("position", _chr_position(mob_id)))
		var offset: Vector3 = loot_position - _position
		offset.y = 0.0
		var distance := offset.length()

		if _tracker_loot_move_mode == "bundle" and _tracker_loot_move_bundle_id == bundle_id:
			active_move_index = index
		if distance < best_distance:
			best_distance = distance
			best_index = index

	# Devam eden yaklasmayi yeni kutular yuzunden her karede degistirme.
	if active_move_index >= 0:
		best_index = active_move_index
		var active_entry: Dictionary = _tracker_loot_queue[active_move_index]
		var active_id := int(active_entry.get("bundle_id", 0))
		_write("LOOT_QUEUE_SELECT bundle=%d reason=continue_approach" % active_id)
	elif best_index >= 0:
		var selected: Dictionary = _tracker_loot_queue[best_index]
		_write("LOOT_QUEUE_SELECT bundle=%d distance=%.2f index=%d" % [
			int(selected.get("bundle_id", 0)), best_distance, best_index
		])

	if best_index < 0:
		return -1
	if best_index > 0:
		var first: Dictionary = _tracker_loot_queue[0]
		_tracker_loot_queue[0] = _tracker_loot_queue[best_index]
		_tracker_loot_queue[best_index] = first
	return 0


func _tracker_loot_on_open_result(bundle_id: int, opened: bool) -> void:
	if bundle_id <= 0 or _tracker_loot_pending_open != bundle_id:
		return
	var index := _tracker_loot_find_queue_index(bundle_id)
	_tracker_loot_pending_open = 0
	_tracker_loot_pending_open_since = 0.0
	if index < 0:
		return
	if opened:
		_tracker_loot_queue[index]["state"] = "contents"
		_tracker_loot_pending_item = -1
		_tracker_loot_item_attempts.clear()
		_write("LOOT_OPENED bundle=%d" % bundle_id)
	else:
		if int(_tracker_loot_queue[index].get("open_attempts", 0)) >= 2:
			_tracker_loot_queue[index]["state"] = "failed"
			_write("LOOT_OPEN_FAILED bundle=%d attempts=2" % bundle_id)
		else:
			_tracker_loot_queue[index]["state"] = "dropped"


func _tracker_loot_finish_active() -> void:
	if _tracker_loot_queue.is_empty():
		return
	if _tracker_loot_move_mode == "bundle":
		_command_move_stop()
	var finished: Dictionary = _tracker_loot_queue.pop_front()
	var finished_bundle_id := int(finished.get("bundle_id", 0))
	if _open_bundle_id == finished_bundle_id:
		_open_bundle_id = 0
	_write("LOOT_QUEUE_FINISH bundle=%d remaining=%d" % [finished_bundle_id, _tracker_loot_queue.size()])
	_tracker_loot_pending_open = 0
	_tracker_loot_pending_item = -1
	_tracker_loot_item_attempts.clear()
	_tracker_loot_move_mode = ""


func _tracker_loot_tick_item(bundle_id: int) -> void:
	if _dropped_item_window == null or int(_dropped_item_window.bundle_id) != bundle_id:
		_tracker_loot_finish_active()
		return
	if _tracker_loot_pending_item >= 0:
		var pending_slot := _tracker_loot_pending_item
		if pending_slot >= _dropped_item_window.items.size():
			_tracker_loot_pending_item = -1
		else:
			var pending_item := int(_dropped_item_window.items[pending_slot].get("id", 0))
			if pending_item == 0:
				_tracker_loot_pending_item = -1
			elif _now() - _tracker_loot_pending_item_since < 1.5:
				return
			else:
				var attempts := int(_tracker_loot_item_attempts.get(pending_slot, 1))
				if attempts >= 3:
					_tracker_loot_item_attempts[pending_slot] = 3
					_tracker_loot_pending_item = -1
				else:
					_tracker_loot_item_attempts[pending_slot] = attempts + 1
					_tracker_loot_pending_item = -1
	if not _dropped_item_window.answered or not _dropped_item_window.may_request():
		return
	for slot in _dropped_item_window.items.size():
		var item_id := int(_dropped_item_window.items[slot].get("id", 0))
		if item_id <= 0 or int(_tracker_loot_item_attempts.get(slot, 0)) >= 3:
			continue
		_tracker_loot_pending_item = slot
		_tracker_loot_pending_item_since = _now()
		_tracker_loot_item_attempts[slot] = int(_tracker_loot_item_attempts.get(slot, 0)) + 1
		_dropped_item_window.request(slot)
		return
	_tracker_loot_finish_active()


func _tick_tracker_loot_automation() -> void:
	# --loot tek basina kullanildiginda loot oturumunu istemci baslatir.
	# Tracker aciksa kendi start eylemi de ayni oturum baslatma yardimcisini kullanir.
	if _loot_test and not _tracker_loot_session_initialized and in_world and not dead and not _zone_loading:
		_tracker_loot_start_session(true)
	if not _tracker_loot_enabled:
		return
	if not in_world or dead or _zone_loading or Session.zone_id != _tracker_loot_zone_id:
		if not _tracker_loot_move_mode.is_empty():
			_command_move_stop()
		_tracker_loot_enabled = false
		_tracker_loot_queue.clear()
		_tracker_loot_pending_open = 0
		_tracker_loot_pending_item = -1
		_tracker_loot_move_mode = ""
		_tracker_loot_home_valid = false
		_write("LOOT_STOP reason=death_or_zone_change")
		return
	if _move_keys_down() or _now() < _genie_manual_until:
		if not _tracker_loot_move_mode.is_empty():
			_command_move_stop()
		_tracker_loot_enabled = false
		_tracker_loot_queue.clear()
		_tracker_loot_pending_open = 0
		_tracker_loot_pending_item = -1
		_tracker_loot_move_mode = ""
		_tracker_loot_home_valid = false
		_write("LOOT_STOP reason=manual_movement")
		return
	if _tracker_loot_pending_open > 0:
		if _now() - _tracker_loot_pending_open_since < 2.0:
			return
		var timed_index := _tracker_loot_find_queue_index(_tracker_loot_pending_open)
		var timeout_failed := false
		if timed_index >= 0:
			if int(_tracker_loot_queue[timed_index].get("open_attempts", 0)) >= 2:
				_tracker_loot_queue[timed_index]["state"] = "failed"
				timeout_failed = true
				_write("LOOT_OPEN_TIMEOUT_FAILED bundle=%d" % _tracker_loot_pending_open)
			else:
				_tracker_loot_queue[timed_index]["state"] = "dropped"
		var timed_bundle_id := _tracker_loot_pending_open
		_tracker_loot_pending_open = 0
		_tracker_loot_pending_open_since = 0.0
		if _open_bundle_id == timed_bundle_id:
			_open_bundle_id = 0
		if timeout_failed:
			_tracker_loot_finish_active()
		return
	var selected_queue_index := _tracker_loot_select_next_bundle()
	if _tracker_loot_queue.is_empty():
		if _tracker_loot_had_activity and _tracker_loot_home_valid:
			if _tracker_loot_allow_approach and _genie_flat_distance(_position, _tracker_loot_home_position) > 0.75:
				_tracker_loot_move_mode = "return"
				if not _target_or_pos_move:
					_set_move_target_pos(_tracker_loot_home_position)
			else:
				_tracker_loot_had_activity = false
				_tracker_loot_home_valid = false
		return
	if selected_queue_index < 0:
		return
	var current: Dictionary = _tracker_loot_queue[0]
	var bundle_id := int(current.get("bundle_id", 0))
	var mob_id := int(current.get("mob_id", 0))
	if str(current.get("state", "")) == "contents":
		if _dropped_item_window == null or int(_dropped_item_window.bundle_id) != bundle_id or not _dropped_item_window.has_items():
			_tracker_loot_finish_active()
		return
	if _now() - float(current.get("created_at", _now())) < 0.05:
		return
	var loot_match := _tracker_loot_find_bundle(bundle_id, mob_id)
	if loot_match.is_empty():
		# Drop olayı entity kaydından önce geldiyse kısa süre canlı kaydın oluşmasını bekle.
		if mob_id > 0 and npcs.has(mob_id):
			var delayed_npc: Dictionary = npcs[mob_id]
			delayed_npc["bundle"] = bundle_id
			loot_match = _tracker_loot_find_bundle(bundle_id, mob_id)
		if loot_match.is_empty() and mob_id > 0 and _corpses.has(mob_id):
			var delayed_corpse: Dictionary = _corpses[mob_id]["record"]
			delayed_corpse["bundle"] = bundle_id
			loot_match = _tracker_loot_find_bundle(bundle_id, mob_id)
		if loot_match.is_empty():
			if _now() - float(current.get("created_at", _now())) < 2.0:
				return
			current["state"] = "failed"
			_tracker_loot_finish_active()
			return
	mob_id = int(loot_match.get("mob_id", mob_id))
	current["mob_id"] = mob_id
	# Her acma kararindan hemen once kutunun CANLI kaydindan konumunu al.
	# Yaklasma aciksa 17 m sinirina ulasmadan acma istegi gonderme.
	var loot_record: Dictionary = loot_match.get("record", {})
	var loot_position: Vector3 = _ground_position(loot_record.get("position", _chr_position(mob_id)))
	var offset: Vector3 = loot_position - _position
	offset.y = 0.0
	var loot_distance := offset.length()

	if _tracker_loot_allow_approach and not _loot_is_within_approach_range(offset.x, offset.z):
		current["state"] = "approaching"
		if _tracker_loot_move_mode != "bundle" or _tracker_loot_move_bundle_id != bundle_id:
			_tracker_loot_move_mode = "bundle"
			_tracker_loot_move_bundle_id = bundle_id
			_tracker_loot_move_mob_id = mob_id
		if _tracker_loot_move_to_bundle(bundle_id, mob_id):
			return
		# 0.5 m altindaki hareketler istemcide baslatilamiyor.
		# Bu durumda yalnizca 20 m acma menzili icindeysek devam et.
		if not _loot_is_within_pickup_range(offset.x, offset.z):
			return
	elif _tracker_loot_move_mode == "bundle":
		_command_move_stop()
		_tracker_loot_move_mode = ""

	if not _loot_is_within_pickup_range(offset.x, offset.z):
		return
	if not _tracker_loot_move_mode.is_empty():
		_command_move_stop()
	_tracker_loot_move_mode = ""
	current["state"] = "loot_test_ready"



# KO_Tracker hareketini ve loot eylemlerini mevcut Godot istemci fonksiyonlariyla yurutur.
func tracker_loot_action(
	action: String, bundle_id: int, mob_id: int, item_id: int, slot: int,
	allow_approach: bool = true
) -> Dictionary:
	if not in_world or dead or _zone_loading:
		return {"accepted": false, "reason": "Oyun dunyasi aktif degil."}

	if action == "start":
		if not _loot_test:
			return {"accepted": false, "reason": "Oyun istemcisi --loot modu ile baslatilmali."}
		_tracker_loot_start_session(allow_approach)
		return {"accepted": true, "action": action, "home_x": _position.x, "home_z": _position.z}

	if action == "stop":
		_tracker_loot_enabled = false
		_tracker_loot_queue.clear()
		_tracker_loot_pending_open = 0
		_tracker_loot_pending_item = -1
		if not _tracker_loot_move_mode.is_empty():
			_command_move_stop()
		_tracker_loot_move_mode = ""
		_tracker_loot_returning = false
		_tracker_loot_home_valid = false
		return {"accepted": true, "action": action}

	if action == "set_approach":
		_tracker_loot_allow_approach = allow_approach
		if not allow_approach and not _tracker_loot_move_mode.is_empty():
			_command_move_stop()
			_tracker_loot_move_mode = ""
			_tracker_loot_returning = false
		return {"accepted": true, "action": action, "allow_approach": allow_approach}

	if action == "return_home":
		if not _tracker_loot_home_valid:
			return {"accepted": false, "reason": "Loot baslangic konumu kaydedilmemis."}
		_tracker_loot_move_mode = "return"
		_tracker_loot_returning = true
		if _genie_flat_distance(_position, _tracker_loot_home_position) <= 0.75:
			_tracker_loot_move_mode = ""
			_tracker_loot_returning = false
			return {"accepted": true, "action": action, "already_home": true}
		_set_move_target_pos(_tracker_loot_home_position)
		return {"accepted": true, "action": action, "moving": true}

	if bundle_id <= 0:
		return {"accepted": false, "reason": "Gecersiz bundle ID."}
	if _dropped_item_window == null:
		return {"accepted": false, "reason": "Loot penceresi hazir degil."}

	if action == "open_bundle":
		if mob_id <= 0:
			return {"accepted": false, "reason": "Gecersiz mob ID."}
		var loot_match: Dictionary = _tracker_loot_find_bundle(bundle_id, mob_id)
		if loot_match.is_empty():
			_write("LOOT_BUNDLE_MISMATCH bundle=%d requested_mob=%d" % [bundle_id, mob_id])
			return {"accepted": false, "reason": "Bundle artik istemcideki hicbir mob/ceset kaydina ait degil."}
		mob_id = int(loot_match.get("mob_id", mob_id))
		var loot_record: Dictionary = loot_match.get("record", {})
		var loot_position: Vector3 = _ground_position(loot_record.get("position", _chr_position(mob_id)))
		var loot_offset: Vector3 = loot_position - _position
		loot_offset.y = 0.0

		if allow_approach and not _loot_is_within_approach_range(loot_offset.x, loot_offset.z):
			if _tracker_loot_move_to_bundle(bundle_id, mob_id):
				return {"accepted": true, "action": action, "bundle_id": bundle_id, "moving": true}
			# Hareketin baslatilamayacagi 0.5 m altindaki farkta 20 m menzilini kullan.
			if not _loot_is_within_pickup_range(loot_offset.x, loot_offset.z):
				return {"accepted": false, "reason": "Sandiga yaklasma hareketi baslatilamadi."}

		if not _loot_is_within_pickup_range(loot_offset.x, loot_offset.z):
			return {"accepted": false, "reason": "Sandik 20 metre toplama menzilinin disinda."}

		if not _tracker_loot_move_mode.is_empty():
			_command_move_stop()
		_tracker_loot_move_mode = ""
		_tracker_loot_returning = false
		_open_bundle_id = 0
		_write("LOOT_PACKET_OPEN bundle=%d mob=%d distance=%.2f approach=%s" % [
			bundle_id, mob_id,
			_genie_flat_distance(_position, loot_position), str(allow_approach)
		])
		# Normal istemci paketini ve 20 m menzil kontrolunu kullan.
		send_bundle_open(mob_id, false, bundle_id)
		if _open_bundle_id != bundle_id:
			return {"accepted": false, "reason": "Istemci bundle acma istegini baslatmadi."}
		return {"accepted": true, "action": action, "bundle_id": bundle_id}

	if action == "get_item":
		if int(_dropped_item_window.bundle_id) != bundle_id:
			return {"accepted": false, "reason": "Aktif loot penceresinin bundle ID'si eslesmiyor."}
		if slot < 0 or slot >= _dropped_item_window.items.size():
			return {"accepted": false, "reason": "Gecersiz loot slotu."}
		var slot_item: Dictionary = _dropped_item_window.items[slot]
		if int(slot_item.get("id", 0)) != item_id or item_id <= 0:
			return {"accepted": false, "reason": "Slot esya ID'si eslesmiyor."}
		if not _dropped_item_window.answered or not _dropped_item_window.may_request():
			return {"accepted": false, "reason": "Loot penceresi henuz esya istegine hazir degil."}
		_dropped_item_window.request(slot)
		return {"accepted": true, "action": action, "bundle_id": bundle_id, "item_id": item_id, "slot": slot}

	return {"accepted": false, "reason": "Desteklenmeyen loot eylemi."}


func _tracker_loot_move_to_bundle(bundle_id: int, mob_id: int) -> bool:
	# Konum her cagrida canli NPC/ceset kaydindan yeniden okunur.
	var loot_match: Dictionary = _tracker_loot_find_bundle(bundle_id, mob_id)
	if loot_match.is_empty():
		_write("LOOT_MOVE_ABORT reason=bundle_record_missing bundle=%d mob=%d" % [bundle_id, mob_id])
		return false
	mob_id = int(loot_match.get("mob_id", mob_id))
	var loot_record: Dictionary = loot_match.get("record", {})
	var mob_position: Vector3 = _ground_position(loot_record.get("position", _chr_position(mob_id)))
	var offset: Vector3 = mob_position - _position
	offset.y = 0.0
	if offset.length_squared() < 0.0001:
		_write("LOOT_MOVE_ABORT reason=zero_offset bundle=%d mob=%d" % [bundle_id, mob_id])
		return false
	if not _loot_is_within_approach_range(0.0, 0.0):
		_write("LOOT_MOVE_ABORT reason=loot_range_rule_rejects_zero bundle=%d mob=%d" % [bundle_id, mob_id])
		return false

	# Kutunun guncel konumuna gore 17 m yaklasma noktasini hesapla.
	var low := 0.0
	var high := 1.0
	for _index in 24:
		var middle: float = (low + high) * 0.5
		var candidate: Vector3 = offset * (1.0 - middle)
		if _loot_is_within_approach_range(candidate.x, candidate.z):
			high = middle
		else:
			low = middle

	var inside_fraction: float = minf(1.0, high + 0.002)
	var target: Vector3 = _position + offset * inside_fraction
	target.y = mob_position.y
	var remaining_move: Vector3 = target - _position
	remaining_move.y = 0.0
	if remaining_move.length() < 0.5:
		_tracker_loot_move_mode = ""
		_write("LOOT_MOVE_SKIP reason=below_minimum_travel bundle=%d mob=%d travel=%.3f" % [bundle_id, mob_id, remaining_move.length()])
		return false

	_tracker_loot_move_mode = "bundle"
	_tracker_loot_move_bundle_id = bundle_id
	_tracker_loot_move_mob_id = mob_id
	# Hareket surerken hedef 0.75 m'den az degismisse hareketi sifirlama.
	# Kutu yer degistirdiyse yeni canli konuma gore hedefi guncelle.
	if _target_or_pos_move and _move_target_pos.distance_to(target) <= 0.75:
		return true

	_write("LOOT_MOVE_TARGET bundle=%d mob=%d current=(%.2f,%.2f) mob=(%.2f,%.2f) distance=%.2f target=(%.2f,%.2f)" % [
		bundle_id, mob_id, _position.x, _position.z, mob_position.x, mob_position.z,
		offset.length(), target.x, target.z
	])
	_set_move_target_pos(target)
	_write("LOOT_MOVE_TARGET_SET mode=%s target_move=%s move_start_check=%s move_target=(%.2f,%.2f)" % [
		_tracker_loot_move_mode, str(_target_or_pos_move), str(_move_start_check), _move_target_pos.x, _move_target_pos.z
	])
	return _target_or_pos_move


func _tick_tracker_loot_movement() -> void:
	if _tracker_loot_move_mode == "return":
		if _genie_flat_distance(_position, _tracker_loot_home_position) <= 0.75:
			_command_move_stop()
			_tracker_loot_move_mode = ""
			_tracker_loot_returning = false
		elif not _target_or_pos_move:
			_set_move_target_pos(_tracker_loot_home_position)
		return

	if _tracker_loot_move_mode != "bundle":
		return
	var mob_id := _tracker_loot_move_mob_id
	var bundle_id := _tracker_loot_move_bundle_id
	var loot_match: Dictionary = _tracker_loot_find_bundle(bundle_id, mob_id)
	if loot_match.is_empty():
		if _target_or_pos_move:
			_command_move_stop()
		_tracker_loot_move_mode = ""
		return
	mob_id = int(loot_match.get("mob_id", mob_id))
	_tracker_loot_move_mob_id = mob_id

	var loot_record: Dictionary = loot_match.get("record", {})
	var loot_position: Vector3 = _ground_position(loot_record.get("position", _chr_position(mob_id)))
	var offset: Vector3 = loot_position - _position
	offset.y = 0.0
	if _loot_is_within_approach_range(offset.x, offset.z):
		_command_move_stop()
		_tracker_loot_move_mode = ""
		_write("LOOT_APPROACH_REACHED bundle=%d mob=%d distance=%.2f" % [bundle_id, mob_id, offset.length()])
	else:
		# Hedef kutunun guncel konumunu izler; ayni hedefte gereksiz reset yapmaz.
		_tracker_loot_move_to_bundle(bundle_id, mob_id)


func _tick_tracker_automation() -> void:
	if not in_world or dead or _zone_loading:
		return
	_tracker_tick_party_automation()
	_tracker_tick_survival_automation()
	if _tracker_timed_enabled:
		_tick_tracker_timed_skills()
	if not _tracker_auto_enabled:
		return
	if _tracker_area_enabled and _genie_flat_distance(_position, _tracker_area_anchor) > float(_tracker_attack_distance):
		if _tracker_skill_approaching:
			_command_move_stop()
			_tracker_skill_approaching = false
		if _move_keys_down() or _now() < _genie_manual_until:
			return
		if attacking:
			_stop_auto_attack()
		if not _target_or_pos_move or _move_target_pos.distance_to(_tracker_area_anchor) > 0.5:
			_set_move_target_pos(_tracker_area_anchor)
		return

	# Her dongude en yakin uygun hedefi yeniden degerlendir.
	# Gecerli olsa bile daha yakin bir dusman/yaratik varsa uzak hedefi birak.
	var id: int = target_id
	var current_valid: bool = id >= 0 and _tracker_is_valid_target(id, _tracker_auto_mode)
	var scan: Dictionary = tracker_scan_target(_tracker_auto_mode)
	var nearest_id: int = int(scan.get("target_id", -1))

	if not current_valid:
		if _tracker_auto_target_id >= 0 and target_id == _tracker_auto_target_id:
			_stop_auto_attack()
			_target_select(-1)
		id = nearest_id
	elif nearest_id >= 0 and nearest_id != id:
		# KOF keeps a still-valid current target; only an attacker takes
		# priority over it. Otherwise the nearest candidate is chosen.
		var nearest_attacks: bool = bool(scan.get("attacks_us", false))
		var current_attacks: bool = _tracker_auto_mode == "pve" and _genie_attacks_us(id)
		if nearest_attacks and not current_attacks:
			id = nearest_id

	if id < 0:
		if _tracker_skill_approaching:
			_command_move_stop()
			_tracker_skill_approaching = false
		_tracker_auto_target_id = -1
		return

	if _tracker_auto_target_id >= 0 and _tracker_auto_target_id != id and _tracker_skill_approaching:
		_command_move_stop()
		_tracker_skill_approaching = false

	if target_id != id:
		_target_select(id)
		if target_id != id:
			return

	_tracker_auto_target_id = id
	_face_selected(id)

	# KOF AttackDistance: secili hedef bu sinirin disina cikarsa hedefi silme;
	# KOF gibi hedefi tut, fakat bu mesafenin disinda hareket/saldiri baslatma.
	if _tracker_target_distance(id) >= float(_tracker_attack_distance):
		if _tracker_skill_approaching:
			_command_move_stop()
			_tracker_skill_approaching = false
		return

	if _tracker_try_selected_attack_skill(id):
		return

	# Normal saldiri, beceri rotasyonundan bagimsiz olarak yalnizca R atakla acilir.
	if _tracker_r_attack:
		if _tracker_skill_approaching:
			_command_move_stop()
			_tracker_skill_approaching = false
		if _tracker_stay_in_place:
			var distance: float = (_chr_position(id) - _position).length()
			if distance <= _attackable_distance(id) and _is_attackable(id, false):
				_start_auto_attack(id)
			return
		_attack_or_approach(id, false)
		return

	# R atak kapaliyken yalnizca secili becerilerin menziline yaklas.
	# Hedef-ID hareketi kullanilmaz; o yol melee mesafesinde otomatik basic attack baslatir.
	if _tracker_stay_in_place:
		if _tracker_skill_approaching:
			_command_move_stop()
			_tracker_skill_approaching = false
		return
	var skill_range: float = _tracker_selected_attack_range(id)
	if skill_range <= 0.0:
		if _tracker_skill_approaching:
			_command_move_stop()
			_tracker_skill_approaching = false
		return
	var target_position: Vector3 = _chr_position(id)
	var away: Vector3 = _position - target_position
	# _skill_reaches tam 3B mesafe kullandigi icin yaklasma da ayni mesafeyi kullanir.
	var distance: float = away.length()
	if distance > skill_range:
		if distance > 0.001:
			var approach_point: Vector3 = target_position + away.normalized() * maxf(0.5, skill_range - 0.5)
			_set_move_target_pos(approach_point)
			_tracker_skill_approaching = true
	elif _tracker_skill_approaching:
		_command_move_stop()
		_tracker_skill_approaching = false


func _tracker_selected_attack_range(id: int) -> float:
	if _tracker_attack_skills.is_empty() or id < 0 or _now() < _tracker_next_attack_skill_at:
		return 0.0
	var target_radius: float = _avatar_radius(_player) + 1.0 + _avatar_radius(_avatar_of(id))
	var best_range: float = 0.0
	for skill_id: int in _tracker_attack_skills:
		var entry: Dictionary = GameData.skill(skill_id)
		if entry.is_empty() or _skill_cooldown_state(skill_id).x > 0.0:
			continue
		if _is_skill_locked() or _type_gate_left(skill_id, entry) > 0.0:
			continue
		var base_range: float = float(int(entry.get("range", 0)))
		var tables: = GameData.skill_tables(skill_id)
		var reach: float = base_range + target_radius + 1.0 if base_range > 0.0 else 0.0
		if tables.has(1):
			var weapon = GameData.item(_equipped_id(Op.SLOT_HAND_RIGHT))
			if weapon != null:
				reach = maxf(reach, float(int(weapon.get("range", 0))) / 10.0 + target_radius + 1.0)
		if tables.has(2):
			var item_distance: float = 0.0
			var right = GameData.item(_equipped_id(Op.SLOT_HAND_RIGHT))
			var left = GameData.item(_equipped_id(Op.SLOT_HAND_LEFT))
			if right != null:
				item_distance = float(int(right.get("range", 0))) / 10.0
			if left != null:
				item_distance = float(int(left.get("range", 0))) / 10.0
			var add_dist: float = float(int(GameData.skill_type(skill_id, 2).get("add_dist", 100)))
			reach = maxf(reach, (item_distance + target_radius + 1.0) * add_dist / 100.0)
		best_range = maxf(best_range, reach)
	return best_range


func _tracker_try_selected_attack_skill(id: int) -> bool:
	if _tracker_attack_skills.is_empty() or id < 0 or _now() < _tracker_next_attack_skill_at:
		return false
	var count: int = _tracker_attack_skills.size()
	for offset in count:
		var index: int = (_tracker_attack_skill_index + offset) % count
		var skill_id: int = int(_tracker_attack_skills[index])
		var entry: Dictionary = GameData.skill(skill_id)
		if entry.is_empty() or _skill_cooldown_state(skill_id).x > 0.0:
			continue
		if _is_skill_locked() or _type_gate_left(skill_id, entry) > 0.0:
			continue
		var target_radius: float = _avatar_radius(_player) + 1.0 + _avatar_radius(_avatar_of(id))
		if not _skill_reaches(skill_id, entry, _chr_position(id), target_radius):
			continue
		if _tracker_skill_approaching:
			_command_move_stop()
			_tracker_skill_approaching = false
		# Elle kullanilan beceriyle ayni istemci yolunu kullan:
		# from_player=true, istemcinin normal beceri kuyrugu davranisini korur.
		if _msg_send_magic_process(id, skill_id, true):
			_tracker_attack_skill_index = (index + 1) % count
			_tracker_next_attack_skill_at = _now() + _tracker_attack_skill_interval
			return true
	return false


func _tick_tracker_timed_skills() -> void:
	if not _tracker_timed_enabled or _tracker_timed_skills.is_empty():
		return
	var count: int = _tracker_timed_skills.size()
	for offset in count:
		var index: int = (_tracker_timed_skill_index + offset) % count
		var skill_id: int = int(_tracker_timed_skills[index])
		var entry: Dictionary = GameData.skill(skill_id)
		if entry.is_empty() or _skill_cooldown_state(skill_id).x > 0.0:
			continue
		# Type 4 buff'lari ve Type 9 (Lupine Eyes gibi) etkileri destekle.
		# Type 9 aktifligi istemcinin _stealth_skills tablosundan okunur;
		# MAGIC_DURATION_EXPIRED geldiginde bu kayit normal istemci akisinda silinir.
		var skill_tables: Array[int] = GameData.skill_tables(skill_id)
		var has_type4: bool = skill_tables.has(4)
		var has_type9: bool = skill_tables.has(9)
		if not has_type4 and not has_type9:
			continue
		if has_type4:
			var type4: Dictionary = GameData.skill_type(skill_id, 4)
			var buff_type: int = int(type4.get("buff_type", 0))
			if buff_type > 0 and _type4_skills.has(buff_type):
				continue
		if has_type9:
			var type9: Dictionary = GameData.skill_type(skill_id, 9)
			var stealth_state: int = int(type9.get("state", 0))
			var effect_active: bool = false
			for active_effect in _stealth_skills:
				if int(active_effect[0]) == stealth_state and stealth_state != 0:
					effect_active = true
					break
			if effect_active:
				continue
		if _is_skill_locked() or _type_gate_left(skill_id, entry) > 0.0:
			return
		if _msg_send_magic_process(my_id, skill_id, false):
			_tracker_timed_skill_index = (index + 1) % count
			return
func _tracker_target_distance(id: int) -> float:
	var delta: Vector3 = _chr_position(id) - _position
	delta.y = 0.0
	# KOF CoordinateDistance integer-rounds the planar X/Y distance.
	return float(roundi(delta.length()))


func tracker_scan_target(mode: String) -> Dictionary:
	if mode != "pve" and mode != "pvp":
		return {"target_id": -1, "count": 0}

	var source_table: Dictionary = npcs if mode == "pve" else users
	var best_id: int = -1
	var best_distance: float = INF
	var best_attacks: bool = false
	var candidate_count: int = 0
	var filter_on: bool = not _tracker_target_names.is_empty()

	for raw_id in source_table:
		var id: int = int(raw_id)
		if id == my_id:
			continue
		var entry: Dictionary = source_table[raw_id]
		if not entry.has("position") or _unseen(id) or _is_avatar_dead(id):
			continue
		if mode == "pve":
			if not Op.is_monster_npc_type(int(entry.get("npc_type", -1))):
				continue
		elif _in_my_party(id):
			continue
		if not _is_hostile_id(id):
			continue

		var name: String = str(entry.get("name", "")).strip_edges()
		var attacks: bool = mode == "pve" and _genie_attacks_us(id)
		var name_allowed: bool = not filter_on or _tracker_target_names.has(name)
		# KOF target filter: allow listed names; retain attackers even when
		# a name filter is active.
		if not name_allowed and not attacks:
			continue

		var distance: float = _tracker_target_distance(id)
		if distance > float(_tracker_attack_distance):
			continue
		candidate_count += 1

		if best_id < 0 or (attacks and not best_attacks) or (attacks == best_attacks and distance < best_distance):
			best_id = id
			best_distance = distance
			best_attacks = attacks

	return {
		"target_id": best_id,
		"count": candidate_count,
		"distance": best_distance,
		"attacks_us": best_attacks
	}


func _tracker_is_valid_target(id: int, mode: String) -> bool:
	if id < 0:
		return false
	var source_table: Dictionary = npcs if mode == "pve" else users
	if not source_table.has(id):
		return false
	var entry: Dictionary = source_table[id]
	if not entry.has("position") or _is_avatar_dead(id) or _unseen(id):
		return false
	if mode == "pve" and not Op.is_monster_npc_type(int(entry.get("npc_type", -1))):
		return false
	if mode == "pvp" and _in_my_party(id):
		return false
	if not _is_hostile_id(id):
		return false
	var name: String = str(entry.get("name", "")).strip_edges()
	if not _tracker_target_names.is_empty() and not _tracker_target_names.has(name):
		if not (mode == "pve" and _genie_attacks_us(id)):
			return false
	return _tracker_target_distance(id) <= float(_tracker_attack_distance)



# KO_Tracker: Salt-okunur hedef taramasi.
# Hedef secmez, karakteri dondurmez ve paket gondermez.
# KOF SearchMob / SearchPlayer karsiligi: o anda istemcide bulunan isimleri dondurur.
# Yalnizca mevcut entity tablolarini okur; hedef secmez veya paket gondermez.
func tracker_target_catalog(mode: String) -> Dictionary:
	if mode == "current":
		var current_name: String = str(_record_of(target_id).get("name", ""))
		var current_targets: Array[String] = []
		if target_id >= 0 and not current_name.is_empty():
			current_targets.append(current_name)
		return {"mode": mode, "targets": current_targets, "count": current_targets.size()}
	if mode != "npc" and mode != "player":
		return {"mode": mode, "targets": [], "count": 0}

	var source_table: Dictionary = npcs if mode == "npc" else users
	var names: Array[String] = []
	for raw_id in source_table:
		var id: int = int(raw_id)
		if id == my_id:
			continue
		var entry: Dictionary = source_table[raw_id]
		if not entry.has("position"):
			continue
		var candidate_name: String = str(entry.get("name", "")).strip_edges()
		if not candidate_name.is_empty() and not names.has(candidate_name):
			names.append(candidate_name)
	names.sort()
	return {"mode": mode, "targets": names, "count": names.size()}
