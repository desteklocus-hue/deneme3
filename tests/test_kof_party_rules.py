import unittest

from kof_party_rules import (
    mage_resist_cycle,
    mage_summon_friend_due,
    priest_cure_skills,
    priest_group_heal_due,
    rogue_party_minor_due,
)


class KofMageRulesTests(unittest.TestCase):
    def test_shared_resist_timer_allows_only_first_success(self):
        enabled = {"lightning": True, "flame": True, "glacier": True}
        called = []
        new_time, attempted = mage_resist_cycle(
            enabled, 0, 306_000, True, 5, False,
            lambda name: True,
            lambda name: called.append(name) or True,
        )
        self.assertEqual(attempted, ["Immunity Lightning"])
        self.assertEqual(called, ["Immunity Lightning"])
        self.assertEqual(new_time, 306_000)

    def test_failed_resist_does_not_advance_shared_timer(self):
        enabled = {"lightning": True, "flame": True, "glacier": True}
        results = iter([False, True])
        new_time, attempted = mage_resist_cycle(
            enabled, 0, 306_000, True, 5, False,
            lambda name: True,
            lambda name: next(results),
        )
        self.assertEqual(attempted, ["Immunity Lightning", "Immunity Fire"])
        self.assertEqual(new_time, 306_000)

    def test_mage_resist_range_and_self_rule(self):
        enabled = {"lightning": True}
        _, attempted = mage_resist_cycle(
            enabled, 0, 306_000, True, 30, False,
            lambda name: True, lambda name: True,
        )
        self.assertEqual(attempted, [])
        _, attempted_self = mage_resist_cycle(
            enabled, 0, 306_000, False, 999, True,
            lambda name: True, lambda name: True,
        )
        self.assertEqual(attempted_self, ["Immunity Lightning"])

    def test_summon_friend_threshold(self):
        self.assertFalse(mage_summon_friend_due(True, True, False, 99))
        self.assertFalse(mage_summon_friend_due(True, False, True, 50))
        self.assertTrue(mage_summon_friend_due(True, False, True, 51))
        self.assertTrue(mage_summon_friend_due(True, False, False, 0))

    def test_party_support_thresholds_and_cure_flags(self):
        self.assertTrue(rogue_party_minor_due(True, True, 40, 100, 40))
        self.assertFalse(rogue_party_minor_due(True, False, 10, 100, 40))
        self.assertTrue(priest_group_heal_due(True, True, 30, 100, 35, 5, 5))
        self.assertFalse(priest_group_heal_due(True, True, 30, 100, 35, 4, 5))
        self.assertEqual(priest_cure_skills(True, True, 256), ("Cure Curse",))
        self.assertEqual(priest_cure_skills(True, True, 1), ("Cure Disease",))


if __name__ == "__main__":
    unittest.main()
