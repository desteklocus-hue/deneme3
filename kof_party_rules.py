"""Pure decision rules copied from KOF's class-specific party routines.

These functions deliberately preserve KOF's timing and ordering. In particular,
all three Mage resist choices share one MemberResistTime value per party member.
"""
from __future__ import annotations

from collections.abc import Callable, Mapping


MAGE_RESIST_INTERVAL_MS = 305_000
MAGE_RESIST_RANGE = 30
MAGE_SUMMON_DISTANCE = 50

MAGE_RESIST_SKILLS = (
    ("lightning", "Immunity Lightning"),
    ("flame", "Immunity Fire"),
    ("glacier", "Immunity Cold"),
)


def mage_summon_friend_due(
    enabled: bool,
    is_self: bool,
    member_base_found: bool,
    member_distance: float,
) -> bool:
    """Mirror KOF PullAway condition; self is never summoned."""
    return bool(
        enabled
        and not is_self
        and (not member_base_found or member_distance > MAGE_SUMMON_DISTANCE)
    )


def mage_resist_cycle(
    enabled: Mapping[str, bool],
    member_resist_time_ms: int,
    now_ms: int,
    member_base_found: bool,
    member_distance: float,
    is_self: bool,
    has_skill: Callable[[str], bool],
    use_skill: Callable[[str], bool],
) -> tuple[int, list[str]]:
    """Run the three KOF resist checks in their original order.

    KOF stores one shared MemberResistTime. The timestamp advances only when
    UseMageSkill succeeds. Consequently, after one successful resist, the
    remaining resist checks in this cycle are no longer due.
    """
    shared_time = int(member_resist_time_ms)
    attempted: list[str] = []
    for flag, skill_name in MAGE_RESIST_SKILLS:
        if not enabled.get(flag, False):
            continue
        if not int(now_ms) > shared_time + MAGE_RESIST_INTERVAL_MS:
            continue
        if not (member_base_found or is_self):
            continue
        if not (member_distance < MAGE_RESIST_RANGE or is_self):
            continue
        if not has_skill(skill_name):
            continue
        attempted.append(skill_name)
        if use_skill(skill_name):
            shared_time = int(now_ms)
    return shared_time, attempted


def _percent(hp: int, max_hp: int) -> int | None:
    if max_hp <= 0:
        return None
    return round((int(hp) * 100) / int(max_hp))


def rogue_party_minor_due(
    enabled: bool,
    allowed_member: bool,
    hp: int,
    max_hp: int,
    threshold: int,
) -> bool:
    percent = _percent(hp, max_hp)
    return bool(enabled and allowed_member and percent is not None and percent <= int(threshold))


def priest_party_heal_due(
    enabled: bool,
    allowed_member: bool,
    hp: int,
    max_hp: int,
    threshold: int,
) -> bool:
    percent = _percent(hp, max_hp)
    return bool(enabled and allowed_member and percent is not None and percent <= int(threshold))


def priest_group_heal_due(
    enabled: bool,
    allowed_member: bool,
    hp: int,
    max_hp: int,
    threshold: int,
    party_count: int,
    required_members: int,
) -> bool:
    percent = _percent(hp, max_hp)
    return bool(
        enabled
        and allowed_member
        and percent is not None
        and percent <= int(threshold)
        and int(party_count) >= int(required_members)
    )


def priest_cure_skills(enabled_curse: bool, enabled_disease: bool, cure_flag: int) -> tuple[str, ...]:
    result = []
    if enabled_curse and int(cure_flag) == 256:
        result.append("Cure Curse")
    if enabled_disease and int(cure_flag) in (257, 1, 65536):
        result.append("Cure Disease")
    return tuple(result)
