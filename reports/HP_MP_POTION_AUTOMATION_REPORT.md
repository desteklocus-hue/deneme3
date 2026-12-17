# KO_Tracker — HP/MP Potion Automation

Date: 2026-12-17
Branch: `feature/kof-in-tracker-py-20261217`

## Implemented

- Added a Tracker-owned HP/MP potion module to the Automation page.
- HP and MP have independent enable switches, thresholds, and potion selectors.
- Defaults follow the inspected KOF client behavior: HP 75%, MP 25%, 2-second polling.
- Automatic selection checks Quest potions first, then ordinary potions, matching KOF's `ProtectionEvent()` selection flow.
- Manual categories include standard potions, Ibex HP, Crisis MP, Premium HP/MP, and individual standard potion variants.
- Minor is not part of this module and its existing party automation was not changed.
- Added a read-only Godot `tracker_survival_snapshot()` for HP/MP and inventory item counts.
- Added `tracker_use_item(item_id)`: Godot verifies the item exists in inventory, resolves its `effect1` through `_usable_item_skill()`, then delegates to the existing `tracker_use_skill()` queue.
- Bridge commands added: `survival_snapshot` and `tracker_use_item`.

## Normal client path

Tracker does not build potion packets. Item resolution and validation happen in the Godot client. Accepted actions enter the existing Tracker skill queue and are processed by `_msg_send_magic_process()`, retaining the game's normal client-side checks and send path.

## Source changes

- `KO_Tracker.py`
- `tracker_bridge.gd`
- `ingame.gd`

## Verification status

- GitHub writes completed on the feature branch.
- Runtime behavior has **not** yet been verified in a live game session.
- Python syntax compilation and Godot parser/import validation have **not** been run in this environment.
- Next validation: launch the client, enable one potion type at a time, verify the snapshot reports the expected inventory counts, then confirm the bridge accepts the item and the in-game HP/MP value changes. Test both thresholds and manual/automatic selection. Do not interpret a bridge queue acceptance as proof that the server consumed the potion.
