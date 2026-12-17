import tempfile
import unittest
from pathlib import Path

from kof_skill_manager import KofSkill, KofSkillBar, KofSkillBarStore, KofSkillCatalog, kof_skill_ready


class KofSkillCatalogTests(unittest.TestCase):
    def test_realid_suffix_is_not_treated_as_a_unique_full_tracker_id(self):
        root = Path(__file__).resolve().parents[1]
        catalog = KofSkillCatalog(
            root / "data" / "kof_skill_catalog.json",
            root / "skills.json",
        )
        skill = next(
            row for row in catalog.skills
            if row.job == "Rogue" and row.name == "Multiple Shot"
        )
        candidates = catalog.tracker_candidates(skill)
        self.assertGreater(len(candidates), 1)
        self.assertIn(107515, candidates)
        self.assertIn(207515, candidates)
        self.assertTrue(all(str(candidate).endswith("515") for candidate in candidates))


class KofSkillBarStoreTests(unittest.TestCase):
    def test_set_get_order_and_duplicate(self):
        with tempfile.TemporaryDirectory() as tmp:
            store = KofSkillBarStore(Path(tmp) / "skillbar.sqlite3")
            store.set_skillbar("char", 10, 1, "USKO")
            store.set_skillbar("char", 20, 2, "USKO")
            store.set_skillbar("char", 10, 2, "USKO")
            rows = store.get_skillbar_list("char", "USKO")
            self.assertEqual([row.skillid for row in rows], [20, 10])
            self.assertEqual(store.get_skillbar("char", 10, "USKO").skilltype, 1)
            store.close()

    def test_profile_and_platform_are_isolated(self):
        with tempfile.TemporaryDirectory() as tmp:
            store = KofSkillBarStore(Path(tmp) / "skillbar.sqlite3")
            store.set_skillbar("char-a", 10, 1, "USKO")
            store.set_skillbar("char-b", 10, 2, "USKO")
            # KOF SetSkillBar duplicate detection ignores platform for the same user.
            store.set_skillbar("char-a", 10, 2, "JPKO")
            self.assertEqual(len(store.get_skillbar_list("char-a", "USKO")), 1)
            self.assertEqual(len(store.get_skillbar_list("char-a", "JPKO")), 0)
            self.assertEqual(len(store.get_skillbar_list("char-b", "USKO")), 1)
            store.delete_skillbar("char-a", 10, "USKO")
            self.assertIsNone(store.get_skillbar("char-a", 10, "USKO"))
            store.close()

    def test_kof_cooldown_rule(self):
        skill = KofSkill(1, 515, 1, "Multiple Shot", "Rogue", cooldown=4)
        bar = KofSkillBar(1, "char", 1, 1, 1000, "USKO")
        self.assertFalse(kof_skill_ready(skill, bar, 4999))
        self.assertTrue(kof_skill_ready(skill, bar, 5001))
        timed = KofSkill(2, 1, 2, "Sprint", "Rogue", cooldown=60)
        timed_bar = KofSkillBar(2, "char", 2, 2, 1000, "USKO")
        self.assertTrue(kof_skill_ready(timed, timed_bar, 1001, wait_time=False))


if __name__ == "__main__":
    unittest.main()
