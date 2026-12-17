"""KOF skill model and per-character skill-bar persistence for KO_Tracker.

The field meanings and ordering follow qiufeihai/kof:
- Skill.Id is KOF's local database row ID.
- Skill.RealId is KOF's game-side skill suffix, not KO_Tracker's full skill ID.
- SkillBar.SkillId stores the KOF local Skill.Id.
"""
from __future__ import annotations

import json
import re
import sqlite3
import time
import unicodedata
from dataclasses import asdict, dataclass
from pathlib import Path
from typing import Iterable


@dataclass(frozen=True)
class KofSkill:
    id: int
    realid: int
    type: int
    name: str
    job: str
    cooldown: int = 0
    mana: int = 0
    item: int = 0
    itemcount: int = 0
    point: int | None = None
    tab: int | None = None
    listed: int | None = None


@dataclass
class KofSkillBar:
    id: int
    user: str
    skillid: int
    skilltype: int
    usetime: int
    platform: str


def _normalise_name(value: str) -> str:
    value = unicodedata.normalize("NFKD", str(value or ""))
    value = "".join(ch for ch in value if not unicodedata.combining(ch))
    return re.sub(r"[^a-z0-9]", "", value.casefold())


class KofSkillCatalog:
    """Read-only KOF catalog with explicit, ambiguity-safe Tracker ID matching."""

    def __init__(self, catalog_path: str | Path, tracker_skills_path: str | Path | None = None):
        payload = json.loads(Path(catalog_path).read_text(encoding="utf-8-sig"))
        self.skills = [
            KofSkill(
                id=int(row.get("id", index + 1)),
                realid=int(row["realid"]),
                type=int(row["type"]),
                name=str(row["name"]),
                job=str(row["job"]),
                cooldown=int(row.get("cooldown", 0)),
                mana=int(row.get("mana", 0)),
                item=int(row.get("item", 0)),
                itemcount=int(row.get("itemcount", 0)),
                point=None if row.get("point") is None else int(row["point"]),
                tab=None if row.get("tab") is None else int(row["tab"]),
                listed=None if row.get("listed") is None else int(row["listed"]),
            )
            for index, row in enumerate(payload.get("skills", []))
        ]
        self.tracker_main: dict[str, dict] = {}
        if tracker_skills_path:
            tracker_data = json.loads(Path(tracker_skills_path).read_text(encoding="utf-8-sig"))
            self.tracker_main = tracker_data.get("main", {})

    def by_job(self, job: str, skill_type: int | None = None) -> list[KofSkill]:
        rows = [skill for skill in self.skills if skill.job.casefold() == job.casefold()]
        if skill_type is not None:
            rows = [skill for skill in rows if skill.type == int(skill_type)]
        return rows

    def tracker_candidates(self, skill: KofSkill) -> list[int]:
        """Return full Tracker IDs matching both KOF name and RealId suffix.

        Multiple candidates are expected across class tiers/platform branches.
        The caller must select an exact full ID; this method never guesses.
        """
        name = _normalise_name(skill.name)
        suffix = f"{skill.realid % 1000:03d}"
        matches = []
        for raw_id, entry in self.tracker_main.items():
            full_id = int(raw_id)
            if str(full_id)[-3:] != suffix:
                continue
            if _normalise_name(entry.get("name", "")) == name:
                matches.append(full_id)
        return sorted(set(matches))

    def eligible(self, job: str, skill_type: int, level: int, skill_points: dict[int, int]) -> list[KofSkill]:
        """Mirror Dispatcher.InitializeControl's exact KOF eligibility predicate."""
        result = []
        for skill in self.by_job(job, skill_type):
            if skill.listed != 1 or skill.point is None or skill.tab is None:
                continue
            unlocked = (
                (skill.tab == -1 and level >= skill.point)
                or (level >= 10 and int(skill_points.get(skill.tab, 0)) >= skill.point)
            )
            if unlocked:
                result.append(skill)
        return result


class KofSkillBarStore:
    """SQLite-backed equivalent of KOF Database.Get/Set/Delete/SaveSkillBar."""

    def __init__(self, database_path: str | Path):
        self.path = Path(database_path)
        self.path.parent.mkdir(parents=True, exist_ok=True)
        self._db = sqlite3.connect(str(self.path))
        self._db.row_factory = sqlite3.Row
        self._db.execute(
            """
            CREATE TABLE IF NOT EXISTS skillbar (
                id INTEGER PRIMARY KEY AUTOINCREMENT,
                user TEXT NOT NULL,
                skillid INTEGER NOT NULL,
                skilltype INTEGER NOT NULL,
                usetime INTEGER NOT NULL DEFAULT 0,
                platform TEXT NOT NULL,
                UNIQUE(user, skillid)
            )
            """
        )
        self._db.commit()

    def get_skillbar_list(self, user: str, platform: str) -> list[KofSkillBar]:
        rows = self._db.execute(
            "SELECT * FROM skillbar WHERE user=? AND platform=? ORDER BY skillid DESC",
            (user, platform),
        ).fetchall()
        return [KofSkillBar(**dict(row)) for row in rows]

    def get_skillbar(self, user: str, skill_id: int, platform: str) -> KofSkillBar | None:
        row = self._db.execute(
            "SELECT * FROM skillbar WHERE user=? AND skillid=? AND platform=? LIMIT 1",
            (user, int(skill_id), platform),
        ).fetchone()
        return KofSkillBar(**dict(row)) if row else None

    def set_skillbar(self, user: str, skill_id: int, skill_type: int, platform: str) -> KofSkillBar:
        existing_row = self._db.execute(
            "SELECT * FROM skillbar WHERE user=? AND skillid=? LIMIT 1",
            (user, int(skill_id)),
        ).fetchone()
        if existing_row:
            return KofSkillBar(**dict(existing_row))
        self._db.execute(
            "INSERT INTO skillbar(user, skillid, skilltype, usetime, platform) VALUES(?,?,?,?,?)",
            (user, int(skill_id), int(skill_type), 0, platform),
        )
        self._db.commit()
        return self.get_skillbar(user, skill_id, platform)

    def delete_skillbar(self, user: str, skill_id: int, platform: str) -> None:
        self._db.execute(
            "DELETE FROM skillbar WHERE user=? AND skillid=? AND platform=?",
            (user, int(skill_id), platform),
        )
        self._db.commit()

    def record_use(self, user: str, skill_id: int, platform: str, use_time_ms: int | None = None) -> None:
        stamp = int(time.monotonic() * 1000) if use_time_ms is None else int(use_time_ms)
        self._db.execute(
            "UPDATE skillbar SET usetime=? WHERE user=? AND skillid=? AND platform=?",
            (stamp, user, int(skill_id), platform),
        )
        self._db.commit()

    def close(self) -> None:
        self._db.close()


def kof_skill_ready(skill: KofSkill, bar_entry: KofSkillBar, now_ms: int, wait_time: bool = True) -> bool:
    """KOF's cooldown check used by AttackEvent and TimedSkillEvent."""
    if skill.type == 2 and not wait_time:
        return True
    return skill.cooldown == 0 or int(now_ms) > bar_entry.usetime + skill.cooldown * 1000


def export_skill(skill: KofSkill) -> dict:
    return asdict(skill)
