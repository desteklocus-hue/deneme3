"""KO_Tracker - tek dosyalik masaustu uygulamasi.

Gerekli paketler: PySide6, websocket-client
Calistirma: python KO_Tracker.py
Chrome uzaktan hata ayiklama: 9222 portu acik olmali.
"""
import hmac
import os
import struct
import zlib
from urllib.parse import parse_qs
from datetime import datetime
import json
import sqlite3
import re
import unicodedata
import time
from pathlib import Path
from dataclasses import dataclass, field
from typing import Optional
from collections import deque
from time import time as unix_time
import base64
import threading
import urllib.request
import websocket
from PySide6.QtCore import QThread, Signal
import uuid
from PySide6.QtCore import QObject, Signal, QTimer
from PySide6.QtNetwork import QHostAddress, QTcpServer, QTcpSocket
from PySide6.QtWebSockets import QWebSocketServer
from PySide6.QtWidgets import (
    QMainWindow, QWidget, QVBoxLayout, QHBoxLayout, QGridLayout,
    QLabel, QPushButton, QFrame, QStackedWidget, QTabWidget,
    QTableWidget, QTableWidgetItem, QHeaderView, QCheckBox,
    QLineEdit, QMessageBox, QComboBox, QScrollArea,
    QListWidget, QListWidgetItem, QSpinBox
)
from PySide6.QtCore import Qt, QTimer
from PySide6.QtGui import QColor
import sys
from PySide6.QtWidgets import QApplication


# --- protocol/compression.py ---
def lzf_decompress(data, expected_size):
    out = bytearray(expected_size)
    ip = op = 0

    while ip < len(data):
        ctrl = data[ip]
        ip += 1

        if ctrl < 32:
            run = ctrl + 1
            if ip + run > len(data) or op + run > expected_size:
                raise ValueError("LZF duz kopya hatasi")
            out[op:op + run] = data[ip:ip + run]
            op += run
            ip += run
        else:
            length = ctrl >> 5
            ref = op - ((ctrl & 31) << 8) - 1

            if ip >= len(data):
                raise ValueError("LZF referans verisi eksik")

            if length == 7:
                length += data[ip]
                ip += 1
                if ip >= len(data):
                    raise ValueError("LZF uzatilmis referans verisi eksik")

            ref -= data[ip]
            ip += 1

            if ref < 0 or op + length + 2 > expected_size:
                raise ValueError("LZF geri referans hatasi")

            for _ in range(length + 2):
                out[op] = out[ref]
                op += 1
                ref += 1

    if op != expected_size:
        raise ValueError(f"LZF boyut hatasi: {op}/{expected_size}")

    return bytes(out)

# --- protocol/crypt.py ---
def crypt(data, key_bytes):
    size = len(data)
    lkey = (size * 157) & 255
    rkey = 2157
    out = bytearray(size)

    for i, value in enumerate(data):
        rsk = (rkey >> 8) & 255
        out[i] = value ^ rsk ^ key_bytes[i % 8] ^ lkey
        rkey = (rkey * 2171) & 0xFFFFFFFF

    return bytes(out)


# --- protocol/framing.py ---
def extract_frames(data):
    frames = []
    pos = 0

    while True:
        start = data.find(b"\xAA\x55", pos)
        if start < 0 or start + 6 > len(data):
            break

        size = struct.unpack_from("<H", data, start + 2)[0]
        end = start + 4 + size + 2

        if end > len(data):
            pos = start + 2
            continue

        if data[end - 2:end] == b"\x55\xAA":
            frames.append(data[start + 4:end - 2])
            pos = end
        else:
            pos = start + 2

    return frames

# --- core/character.py ---
def parse_myinfo(payload):
    """WIZ_MYINFO (opcode 14) karakter bilgilerini cozer."""
    if not payload or payload[0] != 14:
        return None

    def need(pos, size):
        if pos < 0 or pos + size > len(payload):
            raise ValueError(
                f"MYINFO veri eksik: konum={pos}, boyut={size}, "
                f"paket={len(payload)}"
            )

    def u8(pos):
        need(pos, 1)
        return payload[pos]

    def u16(pos):
        need(pos, 2)
        return struct.unpack_from("<H", payload, pos)[0]

    def i16(pos):
        need(pos, 2)
        return struct.unpack_from("<h", payload, pos)[0]

    def u32(pos):
        need(pos, 4)
        return struct.unpack_from("<I", payload, pos)[0]

    def read_text(pos, size):
        need(pos, size)
        raw = payload[pos:pos + size]
        return raw.decode("utf-8", errors="replace")

    char_id = i16(1)
    name_len = u8(3)
    name = read_text(4, name_len)

    p = 4 + name_len
    x = u16(p) / 10.0
    z = u16(p + 2) / 10.0
    y = i16(p + 4) / 10.0

    nation = u8(p + 6)
    race = u8(p + 7)
    char_class = i16(p + 8)
    level = u8(p + 14)

    max_exp = u32(p + 17)
    exp = u32(p + 21)

    clan_name_len = u8(p + 40)
    clan_name = read_text(p + 41, clan_name_len)

    q = p + 41 + clan_name_len

    max_hp = i16(q + 6)
    hp = i16(q + 8)
    max_mp = i16(q + 10)
    mp = i16(q + 12)
    gold = u32(q + 34)

    return {
        "id": char_id,
        "name": name,
        "level": level,
        "hp": hp,
        "max_hp": max_hp,
        "mp": mp,
        "max_mp": max_mp,
        "exp": exp,
        "max_exp": max_exp,
        "gold": gold,
        "x": x,
        "y": y,
        "z": z,
        "nation": nation,
        "race": race,
        "class": char_class,
        "clan": clan_name,
    }

# --- core/combat.py ---
class CombatTracker:
    def __init__(self):
        self.events = []

    def add_magic_process(
        self,
        subtype,
        skill_id=None,
        character_id=None,
        target_id=None,
        details=None,
        direction="GIDEN",
    ):
        event = {
            "time": datetime.now().isoformat(timespec="milliseconds"),
            "type": "magic_process",
            "direction": direction,
            "subtype": subtype,
            "skill_id": skill_id,
            "character_id": character_id,
            "target_id": target_id,
            "details": details or {},
        }
        self.events.append(event)
        return event

    def add_damage(self, target_id, damage, remaining_hp=None):
        event = {
            "time": datetime.now().isoformat(timespec="milliseconds"),
            "type": "damage",
            "target_id": target_id,
            "damage": damage,
            "remaining_hp": remaining_hp,
        }
        self.events.append(event)
        return event

    def get_summary(self, target_id=None):
        events = self.get_history(target_id)

        damages = [
            event for event in events
            if event.get("type") == "damage"
        ]

        return {
            "total_damage": sum(
                event.get("damage", 0) for event in damages
            ),
            "hit_count": len(damages),
            "last_events": events[-20:],
        }

    def get_history(self, target_id=None):
        if target_id is None:
            return list(self.events)

        return [
            event for event in self.events
            if event.get("target_id") == target_id
        ]

# --- core/movement.py ---
class MovementTracker:
    def __init__(self):
        self.position = None
        self.history = []

    def update(self, x, y, z, entity_id=None, speed=None):
        previous = self.position

        current = {
            "entity_id": entity_id,
            "x": float(x),
            "y": float(y),
            "z": float(z),
            "speed": speed,
            "time": datetime.now().isoformat(timespec="milliseconds"),
        }

        self.position = current
        self.history.append({
            "previous": previous.copy() if previous else None,
            "current": current.copy(),
        })

        return current

    def get_position(self):
        return self.position

    def get_history(self):
        return list(self.history)

# --- core/skills.py ---
class SkillDatabase:
    def __init__(self, path=None):
        if path:
            self.path = Path(path)
        else:
            root = Path(__file__).resolve().parent
            data_path = root / "data" / "skills.json"
            self.path = data_path if data_path.exists() else root / "skills.json"

        with self.path.open("r", encoding="utf-8") as f:
            self.data = json.load(f)

        self.main = self.data.get("main", {})
        self.tables = {
            key: self.data.get(key, {})
            for key in ("t1", "t2", "t3", "t4", "t6", "t7", "t9")
        }

    def get_skill(self, skill_id):
        key = str(int(skill_id))
        entry = self.main.get(key)

        if entry is None:
            return None

        result = dict(entry)
        result["skill_id"] = int(skill_id)

        for table_name, table in self.tables.items():
            result[table_name] = table.get(key, {})

        return result

    def cast_seconds(self, skill_id):
        skill = self.get_skill(skill_id)
        if not skill:
            return 0.0
        return int(skill.get("cast_time", 0)) / 10.0

    def cooldown_seconds(self, skill_id, party_heal_over_time=False):
        skill = self.get_skill(skill_id)
        if not skill:
            return 0.0

        recast = int(skill.get("cooldown", 0)) / 10.0

        if party_heal_over_time:
            duration = float(skill.get("t3", {}).get("duration", 0))
            return max(recast, duration)

        return recast

# --- core/skills.py ---
class SkillTiming:
    SKILL_TYPE_INTERVAL = 0.7
    INSTANT_HEAL_INTERVAL = 0.1

    def __init__(self, database):
        self.database = database
        self.cooldowns = {}
        self.type_gates = {}

    def remaining_cooldown(self, skill_id):
        now = time.monotonic()
        return max(0.0, self.cooldowns.get(int(skill_id), 0.0) - now)

    def can_use(self, skill_id, instant_heal=False):
        skill = self.database.get_skill(skill_id)
        if not skill:
            return False, "Skill bulunamadi"

        if self.remaining_cooldown(skill_id) > 0:
            return False, "Skill cooldown devam ediyor"

        now = time.monotonic()
        types = {
            int(skill.get("type1", 0)),
            int(skill.get("type2", 0)),
        }

        for slot in types:
            if 1 <= slot <= 7:
                remaining = self.type_gates.get(slot, 0.0) - now
                if remaining > 0:
                    return False, "Skill turu bekleme suresi devam ediyor"

        if instant_heal:
            remaining = self.type_gates.get(0, 0.0) - now
            if remaining > 0:
                return False, "Anlik iyilestirme bekleme suresi devam ediyor"

        return True, "Kullanilabilir"

    def record_use(self, skill_id, instant_heal=False,
                   party_heal_over_time=False):
        skill = self.database.get_skill(skill_id)
        if not skill:
            return False

        now = time.monotonic()
        cooldown = self.database.cooldown_seconds(
            skill_id,
            party_heal_over_time=party_heal_over_time
        )

        if cooldown > 0:
            self.cooldowns[int(skill_id)] = now + cooldown

        interval = (
            self.INSTANT_HEAL_INTERVAL
            if instant_heal else self.SKILL_TYPE_INTERVAL
        )

        types = {
            int(skill.get("type1", 0)),
            int(skill.get("type2", 0)),
        }

        for slot in types:
            if 1 <= slot <= 7:
                self.type_gates[slot] = now + interval

        if instant_heal:
            self.type_gates[0] = now + interval

        return True


# --- KOF skill management port (kept inside this single application file) ---
# Source: qiufeihai/kof, KOF/Migration/1.0.0.sql.
# Skill.Id is KOF's local row id; RealId is not Tracker's full skill id.
_KOF_SKILL_ROWS = json.loads(r'''[{"id":1,"realid":5,"type":1,"job":"Rogue","name":"Stab","cooldown":5,"mana":0,"item":0,"itemcount":0},{"id":2,"realid":6,"type":1,"job":"Rogue","name":"Stab2","cooldown":5,"mana":0,"item":0,"itemcount":0},{"id":3,"realid":600,"type":1,"job":"Rogue","name":"Jab","cooldown":5,"mana":0,"item":0,"itemcount":0},{"id":4,"realid":610,"type":1,"job":"Rogue","name":"Blood Drain","cooldown":60,"mana":20,"item":0,"itemcount":0},{"id":5,"realid":615,"type":1,"job":"Rogue","name":"Pierce","cooldown":11,"mana":0,"item":0,"itemcount":0},{"id":6,"realid":620,"type":1,"job":"Rogue","name":"Shock","cooldown":6,"mana":0,"item":0,"itemcount":0},{"id":7,"realid":635,"type":1,"job":"Rogue","name":"Thrust","cooldown":11,"mana":0,"item":0,"itemcount":0},{"id":8,"realid":640,"type":1,"job":"Rogue","name":"Cut","cooldown":6,"mana":0,"item":0,"itemcount":0},{"id":9,"realid":650,"type":1,"job":"Rogue","name":"Vampiric Touch","cooldown":60,"mana":50,"item":0,"itemcount":0},{"id":10,"realid":655,"type":1,"job":"Rogue","name":"Spike","cooldown":12,"mana":0,"item":0,"itemcount":0},{"id":11,"realid":670,"type":1,"job":"Rogue","name":"Blody Beast","cooldown":6,"mana":0,"item":0,"itemcount":0},{"id":12,"realid":675,"type":1,"job":"Rogue","name":"Blinding","cooldown":60,"mana":0,"item":0,"itemcount":0},{"id":13,"realid":3,"type":1,"job":"Rogue","name":"Archery","cooldown":0,"mana":0,"item":391010000,"itemcount":1},{"id":14,"realid":500,"type":1,"job":"Rogue","name":"Through Shot","cooldown":0,"mana":0,"item":391010000,"itemcount":1},{"id":15,"realid":505,"type":1,"job":"Rogue","name":"Fire Arrow","cooldown":3,"mana":0,"item":391010000,"itemcount":1},{"id":16,"realid":510,"type":1,"job":"Rogue","name":"Poison Arrow","cooldown":3,"mana":0,"item":391010000,"itemcount":1},{"id":17,"realid":515,"type":1,"job":"Rogue","name":"Multiple Shot","cooldown":1,"mana":0,"item":391010000,"itemcount":3},{"id":18,"realid":520,"type":1,"job":"Rogue","name":"Guided Arrow","cooldown":0,"mana":0,"item":391010000,"itemcount":1},{"id":19,"realid":525,"type":1,"job":"Rogue","name":"Perfect Shot","cooldown":0,"mana":0,"item":391010000,"itemcount":1},{"id":20,"realid":530,"type":1,"job":"Rogue","name":"Fire Shot","cooldown":4,"mana":0,"item":391010000,"itemcount":1},{"id":21,"realid":535,"type":1,"job":"Rogue","name":"Poison Shot","cooldown":4,"mana":0,"item":391010000,"itemcount":1},{"id":22,"realid":540,"type":1,"job":"Rogue","name":"Arc Shot","cooldown":0,"mana":0,"item":391010000,"itemcount":1},{"id":23,"realid":545,"type":1,"job":"Rogue","name":"Explosive Shot","cooldown":4,"mana":0,"item":391010000,"itemcount":1},{"id":24,"realid":550,"type":1,"job":"Rogue","name":"Viper","cooldown":0,"mana":0,"item":391010000,"itemcount":1},{"id":25,"realid":552,"type":1,"job":"Rogue","name":"Counter Strike","cooldown":60,"mana":0,"item":391010000,"itemcount":1},{"id":26,"realid":555,"type":1,"job":"Rogue","name":"Arrow Shower","cooldown":1,"mana":0,"item":391010000,"itemcount":5},{"id":27,"realid":557,"type":1,"job":"Rogue","name":"Shadow Shot","cooldown":0,"mana":0,"item":391010000,"itemcount":1},{"id":28,"realid":560,"type":1,"job":"Rogue","name":"Shadow Hunter","cooldown":0,"mana":0,"item":391010000,"itemcount":1},{"id":29,"realid":562,"type":1,"job":"Rogue","name":"Ice Shot","cooldown":6,"mana":0,"item":391010000,"itemcount":1},{"id":30,"realid":566,"type":1,"job":"Rogue","name":"Lightning Shot","cooldown":6,"mana":0,"item":391010000,"itemcount":1},{"id":31,"realid":570,"type":1,"job":"Rogue","name":"Dark Pursuer","cooldown":0,"mana":0,"item":391010000,"itemcount":1},{"id":32,"realid":572,"type":1,"job":"Rogue","name":"Blow Arrow","cooldown":0,"mana":0,"item":391010000,"itemcount":1},{"id":33,"realid":580,"type":1,"job":"Rogue","name":"Blinding Strafe","cooldown":60,"mana":0,"item":391010000,"itemcount":1},{"id":34,"realid":1000,"type":1,"job":"Rogue","name":"Süper Archer","cooldown":0,"mana":200,"item":391010000,"itemcount":8},{"id":35,"realid":2,"type":2,"job":"Rogue","name":"Sprint","cooldown":9,"mana":0,"item":0,"itemcount":0},{"id":36,"realid":10,"type":2,"job":"Rogue","name":"Swift","cooldown":600,"mana":15,"item":0,"itemcount":0},{"id":37,"realid":30,"type":2,"job":"Rogue","name":"Blood of wolf","cooldown":120,"mana":30,"item":370004000,"itemcount":1},{"id":38,"realid":645,"type":2,"job":"Rogue","name":"Stealth","cooldown":80,"mana":270,"item":0,"itemcount":0},{"id":39,"realid":700,"type":2,"job":"Rogue","name":"Hide","cooldown":40,"mana":40,"item":0,"itemcount":0},{"id":40,"realid":710,"type":2,"job":"Rogue","name":"Evade","cooldown":30,"mana":40,"item":0,"itemcount":0},{"id":41,"realid":725,"type":2,"job":"Rogue","name":"Light Feet","cooldown":10,"mana":40,"item":0,"itemcount":0},{"id":42,"realid":730,"type":2,"job":"Rogue","name":"Safety","cooldown":35,"mana":80,"item":0,"itemcount":0},{"id":43,"realid":735,"type":2,"job":"Rogue","name":"Lupine Eyes","cooldown":10,"mana":15,"item":0,"itemcount":0},{"id":44,"realid":1,"type":1,"job":"Priest","name":"Stroke","cooldown":0,"mana":0,"item":0,"itemcount":0},{"id":45,"realid":6,"type":1,"job":"Priest","name":"Holy Attack","cooldown":0,"mana":0,"item":0,"itemcount":0},{"id":46,"realid":511,"type":1,"job":"Priest","name":"Collision","cooldown":0,"mana":0,"item":0,"itemcount":0},{"id":47,"realid":520,"type":1,"job":"Priest","name":"Shuddering","cooldown":6,"mana":0,"item":0,"itemcount":0},{"id":48,"realid":542,"type":1,"job":"Priest","name":"Ruin","cooldown":2,"mana":0,"item":0,"itemcount":0},{"id":49,"realid":551,"type":1,"job":"Priest","name":"Hellish","cooldown":3,"mana":0,"item":0,"itemcount":0},{"id":50,"realid":611,"type":1,"job":"Priest","name":"Wrath","cooldown":0,"mana":0,"item":0,"itemcount":0},{"id":51,"realid":620,"type":1,"job":"Priest","name":"Wield","cooldown":0,"mana":0,"item":0,"itemcount":0},{"id":52,"realid":641,"type":1,"job":"Priest","name":"Harsh","cooldown":2,"mana":0,"item":0,"itemcount":0},{"id":53,"realid":650,"type":1,"job":"Priest","name":"Collapse","cooldown":3,"mana":0,"item":0,"itemcount":0},{"id":54,"realid":712,"type":1,"job":"Priest","name":"Tilt","cooldown":0,"mana":0,"item":0,"itemcount":0},{"id":55,"realid":721,"type":1,"job":"Priest","name":"Bloody","cooldown":0,"mana":0,"item":0,"itemcount":0},{"id":56,"realid":739,"type":1,"job":"Priest","name":"Raving Edge","cooldown":2,"mana":0,"item":0,"itemcount":0},{"id":57,"realid":750,"type":1,"job":"Priest","name":"Hades","cooldown":3,"mana":0,"item":0,"itemcount":0},{"id":58,"realid":802,"type":1,"job":"Priest","name":"Judgement","cooldown":3,"mana":0,"item":0,"itemcount":0},{"id":59,"realid":815,"type":1,"job":"Priest","name":"Helis","cooldown":0,"mana":0,"item":0,"itemcount":0},{"id":60,"realid":4,"type":2,"job":"Priest","name":"Strength","cooldown":0,"mana":10,"item":0,"itemcount":0},{"id":61,"realid":12,"type":2,"job":"Priest","name":"Prayer of Cronos","cooldown":10,"mana":0,"item":389046000,"itemcount":1},{"id":62,"realid":20,"type":2,"job":"Priest","name":"Prayer of god’s power","cooldown":10,"mana":0,"item":389026000,"itemcount":1},{"id":63,"realid":529,"type":2,"job":"Priest","name":"Blasting","cooldown":0,"mana":80,"item":0,"itemcount":0},{"id":64,"realid":629,"type":2,"job":"Priest","name":"Wildness","cooldown":0,"mana":80,"item":0,"itemcount":0},{"id":65,"realid":729,"type":2,"job":"Priest","name":"Eruption","cooldown":0,"mana":80,"item":0,"itemcount":0},{"id":66,"realid":703,"type":1,"job":"Priest","name":"Malice","cooldown":11,"mana":40,"item":0,"itemcount":0},{"id":67,"realid":715,"type":1,"job":"Priest","name":"Confusion","cooldown":13,"mana":80,"item":0,"itemcount":0},{"id":68,"realid":724,"type":1,"job":"Priest","name":"Slow","cooldown":13,"mana":120,"item":0,"itemcount":0},{"id":69,"realid":727,"type":1,"job":"Priest","name":"Reverse Life","cooldown":13,"mana":50,"item":0,"itemcount":0},{"id":70,"realid":730,"type":1,"job":"Priest","name":"Sleep Wing","cooldown":13,"mana":120,"item":0,"itemcount":0},{"id":71,"realid":745,"type":1,"job":"Priest","name":"Parasite","cooldown":13,"mana":100,"item":0,"itemcount":0},{"id":72,"realid":751,"type":1,"job":"Priest","name":"Sleep Carpet","cooldown":15,"mana":240,"item":0,"itemcount":0},{"id":73,"realid":757,"type":1,"job":"Priest","name":"Torment","cooldown":15,"mana":150,"item":0,"itemcount":0},{"id":74,"realid":760,"type":1,"job":"Priest","name":"Massive","cooldown":18,"mana":180,"item":0,"itemcount":0},{"id":75,"realid":3,"type":1,"job":"Warrior","name":"Slash","cooldown":3,"mana":0,"item":0,"itemcount":0},{"id":76,"realid":5,"type":1,"job":"Warrior","name":"Crash","cooldown":3,"mana":0,"item":0,"itemcount":0},{"id":77,"realid":9,"type":1,"job":"Warrior","name":"Piercing","cooldown":3,"mana":0,"item":0,"itemcount":0},{"id":78,"realid":10,"type":1,"job":"Warrior","name":"Whipping","cooldown":3,"mana":0,"item":0,"itemcount":0},{"id":79,"realid":500,"type":1,"job":"Warrior","name":"Hash","cooldown":3,"mana":0,"item":0,"itemcount":0},{"id":80,"realid":505,"type":1,"job":"Warrior","name":"Hoodwink","cooldown":0,"mana":0,"item":0,"itemcount":0},{"id":81,"realid":510,"type":1,"job":"Warrior","name":"Shear","cooldown":3,"mana":0,"item":0,"itemcount":0},{"id":82,"realid":515,"type":1,"job":"Warrior","name":"Pierce","cooldown":0,"mana":0,"item":0,"itemcount":0},{"id":83,"realid":525,"type":1,"job":"Warrior","name":"Carwing","cooldown":0,"mana":0,"item":0,"itemcount":0},{"id":84,"realid":530,"type":1,"job":"Warrior","name":"Sever","cooldown":3,"mana":0,"item":0,"itemcount":0},{"id":85,"realid":535,"type":1,"job":"Warrior","name":"Prick","cooldown":0,"mana":0,"item":0,"itemcount":0},{"id":86,"realid":540,"type":1,"job":"Warrior","name":"Multiple Shock","cooldown":3,"mana":0,"item":0,"itemcount":0},{"id":87,"realid":545,"type":1,"job":"Warrior","name":"Cleave","cooldown":0,"mana":0,"item":0,"itemcount":0},{"id":88,"realid":550,"type":1,"job":"Warrior","name":"Mangling","cooldown":3,"mana":0,"item":0,"itemcount":0},{"id":89,"realid":555,"type":1,"job":"Warrior","name":"Thrust","cooldown":0,"mana":0,"item":0,"itemcount":0},{"id":90,"realid":557,"type":1,"job":"Warrior","name":"Sword Aura","cooldown":0,"mana":0,"item":0,"itemcount":0},{"id":91,"realid":560,"type":1,"job":"Warrior","name":"Sword Dancing","cooldown":0,"mana":0,"item":0,"itemcount":0},{"id":92,"realid":570,"type":1,"job":"Warrior","name":"Howling Sword","cooldown":0,"mana":0,"item":0,"itemcount":0},{"id":93,"realid":575,"type":1,"job":"Warrior","name":"Blooding","cooldown":21,"mana":0,"item":0,"itemcount":0},{"id":94,"realid":580,"type":1,"job":"Warrior","name":"Hell Blade","cooldown":1,"mana":0,"item":0,"itemcount":0},{"id":95,"realid":2,"type":2,"job":"Warrior","name":"Sprint","cooldown":9,"mana":5,"item":0,"itemcount":0},{"id":96,"realid":7,"type":2,"job":"Warrior","name":"Defense","cooldown":0,"mana":4,"item":0,"itemcount":0},{"id":97,"realid":705,"type":2,"job":"Warrior","name":"Gain","cooldown":0,"mana":10,"item":0,"itemcount":0},{"id":98,"realid":503,"type":1,"job":"Mage","name":"Burn","cooldown":1,"mana":0,"item":0,"itemcount":0},{"id":99,"realid":509,"type":1,"job":"Mage","name":"Blaze","cooldown":6,"mana":0,"item":0,"itemcount":0},{"id":100,"realid":515,"type":1,"job":"Mage","name":"Fire Ball","cooldown":5,"mana":0,"item":0,"itemcount":0},{"id":101,"realid":518,"type":1,"job":"Mage","name":"Ignition","cooldown":0,"mana":0,"item":0,"itemcount":0},{"id":102,"realid":527,"type":1,"job":"Mage","name":"Fire Spear","cooldown":5,"mana":0,"item":0,"itemcount":0},{"id":103,"realid":533,"type":1,"job":"Mage","name":"Fire Burst","cooldown":1,"mana":0,"item":0,"itemcount":0},{"id":104,"realid":535,"type":1,"job":"Mage","name":"Fire Blast","cooldown":5,"mana":0,"item":0,"itemcount":0},{"id":105,"realid":539,"type":1,"job":"Mage","name":"Hell Fire","cooldown":5,"mana":0,"item":0,"itemcount":0},{"id":106,"realid":543,"type":1,"job":"Mage","name":"Specter Of Fire","cooldown":0,"mana":0,"item":0,"itemcount":0},{"id":107,"realid":551,"type":1,"job":"Mage","name":"Pillar Of Fire","cooldown":6,"mana":0,"item":0,"itemcount":0},{"id":108,"realid":554,"type":1,"job":"Mage","name":"Fire Thorn","cooldown":6,"mana":0,"item":0,"itemcount":0},{"id":109,"realid":556,"type":1,"job":"Mage","name":"Manes Of Fire","cooldown":0,"mana":0,"item":0,"itemcount":0},{"id":110,"realid":557,"type":1,"job":"Mage","name":"Fire Impact","cooldown":21,"mana":0,"item":0,"itemcount":0},{"id":111,"realid":542,"type":1,"job":"Mage","name":"Flame Blade","cooldown":0,"mana":0,"item":0,"itemcount":0},{"id":112,"realid":545,"type":1,"job":"Mage","name":"Inferno","cooldown":16,"mana":0,"item":0,"itemcount":0},{"id":113,"realid":560,"type":1,"job":"Mage","name":"Super Nova","cooldown":16,"mana":0,"item":0,"itemcount":0},{"id":114,"realid":570,"type":1,"job":"Mage","name":"Incineration","cooldown":22,"mana":0,"item":0,"itemcount":0},{"id":115,"realid":571,"type":1,"job":"Mage","name":"Meteor Fall","cooldown":19,"mana":0,"item":0,"itemcount":0},{"id":116,"realid":603,"type":1,"job":"Mage","name":"Freeze","cooldown":1,"mana":0,"item":0,"itemcount":0},{"id":117,"realid":609,"type":1,"job":"Mage","name":"Chill","cooldown":6,"mana":0,"item":0,"itemcount":0},{"id":118,"realid":618,"type":1,"job":"Mage","name":"Solid","cooldown":0,"mana":0,"item":0,"itemcount":0},{"id":119,"realid":627,"type":1,"job":"Mage","name":"Ice Orb","cooldown":5,"mana":0,"item":0,"itemcount":0},{"id":120,"realid":633,"type":1,"job":"Mage","name":"Ice Burst","cooldown":1,"mana":0,"item":0,"itemcount":0},{"id":121,"realid":635,"type":1,"job":"Mage","name":"Ice Blast","cooldown":5,"mana":0,"item":0,"itemcount":0},{"id":122,"realid":639,"type":1,"job":"Mage","name":"Frostbite","cooldown":5,"mana":0,"item":0,"itemcount":0},{"id":123,"realid":642,"type":1,"job":"Mage","name":"Frozen Blade","cooldown":0,"mana":0,"item":0,"itemcount":0},{"id":124,"realid":643,"type":1,"job":"Mage","name":"Specter Of Ice","cooldown":0,"mana":0,"item":0,"itemcount":0},{"id":125,"realid":645,"type":1,"job":"Mage","name":"Blizzard","cooldown":16,"mana":0,"item":0,"itemcount":0},{"id":126,"realid":651,"type":1,"job":"Mage","name":"Ice Comet","cooldown":6,"mana":0,"item":0,"itemcount":0},{"id":127,"realid":656,"type":1,"job":"Mage","name":"Manes Of Ice","cooldown":0,"mana":0,"item":0,"itemcount":0},{"id":128,"realid":657,"type":1,"job":"Mage","name":"Ice Impact","cooldown":21,"mana":0,"item":0,"itemcount":0},{"id":129,"realid":660,"type":1,"job":"Mage","name":"Frost Nova","cooldown":16,"mana":0,"item":0,"itemcount":0},{"id":130,"realid":671,"type":1,"job":"Mage","name":"Ice Storm","cooldown":19,"mana":0,"item":0,"itemcount":0},{"id":131,"realid":703,"type":1,"job":"Mage","name":"Charge","cooldown":1,"mana":0,"item":0,"itemcount":0},{"id":132,"realid":709,"type":1,"job":"Mage","name":"Counter Spell","cooldown":6,"mana":0,"item":0,"itemcount":0},{"id":133,"realid":715,"type":1,"job":"Mage","name":"Lightining","cooldown":5,"mana":0,"item":0,"itemcount":0},{"id":134,"realid":718,"type":1,"job":"Mage","name":"Static Hemispher","cooldown":0,"mana":0,"item":0,"itemcount":0},{"id":135,"realid":727,"type":1,"job":"Mage","name":"Thunder","cooldown":5,"mana":0,"item":0,"itemcount":0},{"id":136,"realid":733,"type":1,"job":"Mage","name":"Thunder Burst","cooldown":1,"mana":0,"item":0,"itemcount":0},{"id":137,"realid":735,"type":1,"job":"Mage","name":"Thunder Blast","cooldown":5,"mana":0,"item":0,"itemcount":0},{"id":138,"realid":742,"type":1,"job":"Mage","name":"Charged Blade","cooldown":0,"mana":0,"item":0,"itemcount":0},{"id":139,"realid":745,"type":1,"job":"Mage","name":"Thundercloud","cooldown":16,"mana":0,"item":0,"itemcount":0},{"id":140,"realid":743,"type":1,"job":"Mage","name":"Specter Of Thunder","cooldown":0,"mana":0,"item":0,"itemcount":0},{"id":141,"realid":751,"type":1,"job":"Mage","name":"Static Orb","cooldown":6,"mana":0,"item":0,"itemcount":0},{"id":142,"realid":754,"type":1,"job":"Mage","name":"Static Thorn","cooldown":6,"mana":0,"item":0,"itemcount":0},{"id":143,"realid":756,"type":1,"job":"Mage","name":"Manes Of Thunder","cooldown":0,"mana":0,"item":0,"itemcount":0},{"id":144,"realid":757,"type":1,"job":"Mage","name":"Thunder Impact","cooldown":21,"mana":0,"item":0,"itemcount":0},{"id":145,"realid":760,"type":1,"job":"Mage","name":"Static Nova","cooldown":16,"mana":0,"item":0,"itemcount":0},{"id":146,"realid":771,"type":1,"job":"Mage","name":"Chain Lightning","cooldown":19,"mana":0,"item":0,"itemcount":0},{"id":147,"realid":506,"type":2,"job":"Mage","name":"Resist Fire","cooldown":0,"mana":15,"item":0,"itemcount":0},{"id":148,"realid":524,"type":2,"job":"Mage","name":"Endure Fire","cooldown":0,"mana":50,"item":0,"itemcount":0},{"id":149,"realid":548,"type":2,"job":"Mage","name":"Immunity Fire","cooldown":0,"mana":80,"item":0,"itemcount":0},{"id":150,"realid":606,"type":2,"job":"Mage","name":"Resist Cold","cooldown":0,"mana":15,"item":0,"itemcount":0},{"id":151,"realid":612,"type":2,"job":"Mage","name":"Frozen Armor","cooldown":0,"mana":40,"item":0,"itemcount":0},{"id":152,"realid":624,"type":2,"job":"Mage","name":"Endure Cold","cooldown":0,"mana":50,"item":0,"itemcount":0},{"id":153,"realid":648,"type":2,"job":"Mage","name":"Immunity Cold","cooldown":0,"mana":80,"item":0,"itemcount":0},{"id":154,"realid":706,"type":2,"job":"Mage","name":"Resist Lightning","cooldown":0,"mana":15,"item":0,"itemcount":0},{"id":155,"realid":724,"type":2,"job":"Mage","name":"Endure Lightning","cooldown":0,"mana":50,"item":0,"itemcount":0},{"id":156,"realid":748,"type":2,"job":"Mage","name":"Immunity Lightning","cooldown":0,"mana":80,"item":0,"itemcount":0},{"id":157,"realid":675,"type":2,"job":"Priest","name":"Superioris","cooldown":0,"mana":120,"item":0,"itemcount":0},{"id":158,"realid":674,"type":2,"job":"Priest","name":"Insensibility Guard","cooldown":0,"mana":120,"item":0,"itemcount":0},{"id":159,"realid":670,"type":2,"job":"Priest","name":"Imposingness","cooldown":0,"mana":120,"item":0,"itemcount":0},{"id":160,"realid":660,"type":2,"job":"Priest","name":"Insensibility Peel","cooldown":0,"mana":150,"item":0,"itemcount":0},{"id":161,"realid":657,"type":2,"job":"Priest","name":"Massiveness","cooldown":0,"mana":360,"item":0,"itemcount":0},{"id":162,"realid":655,"type":2,"job":"Priest","name":"Heapness","cooldown":0,"mana":300,"item":0,"itemcount":0},{"id":163,"realid":654,"type":2,"job":"Priest","name":"Undying","cooldown":0,"mana":240,"item":0,"itemcount":0},{"id":164,"realid":651,"type":2,"job":"Priest","name":"Insensibility Protector","cooldown":0,"mana":100,"item":0,"itemcount":0},{"id":165,"realid":645,"type":2,"job":"Priest","name":"Fresh Mind","cooldown":0,"mana":60,"item":0,"itemcount":0},{"id":166,"realid":642,"type":2,"job":"Priest","name":"Mightness","cooldown":0,"mana":240,"item":0,"itemcount":0},{"id":167,"realid":639,"type":2,"job":"Priest","name":"Insensibility Barrier","cooldown":0,"mana":80,"item":0,"itemcount":0},{"id":168,"realid":636,"type":2,"job":"Priest","name":"Calm Mind","cooldown":0,"mana":45,"item":0,"itemcount":0},{"id":169,"realid":633,"type":2,"job":"Priest","name":"Hardness","cooldown":0,"mana":120,"item":0,"itemcount":0},{"id":170,"realid":630,"type":2,"job":"Priest","name":"Insensibility Shield","cooldown":0,"mana":80,"item":0,"itemcount":0},{"id":171,"realid":627,"type":2,"job":"Priest","name":"Bright Mind","cooldown":0,"mana":30,"item":0,"itemcount":0},{"id":172,"realid":624,"type":2,"job":"Priest","name":"Strong","cooldown":0,"mana":60,"item":0,"itemcount":0},{"id":173,"realid":621,"type":2,"job":"Priest","name":"Insensibility Armor","cooldown":0,"mana":40,"item":0,"itemcount":0},{"id":174,"realid":615,"type":2,"job":"Priest","name":"Brave","cooldown":0,"mana":30,"item":0,"itemcount":0},{"id":175,"realid":612,"type":2,"job":"Priest","name":"Insensibility Shell","cooldown":0,"mana":20,"item":0,"itemcount":0},{"id":176,"realid":609,"type":2,"job":"Priest","name":"Resist All","cooldown":0,"mana":15,"item":0,"itemcount":0},{"id":177,"realid":606,"type":2,"job":"Priest","name":"Grace","cooldown":0,"mana":15,"item":0,"itemcount":0},{"id":178,"realid":603,"type":2,"job":"Priest","name":"Insensibility Skin","cooldown":0,"mana":10,"item":0,"itemcount":0},{"id":179,"realid":4,"type":2,"job":"Priest","name":"Strength","cooldown":0,"mana":10,"item":0,"itemcount":0},{"id":180,"realid":525,"type":2,"job":"Priest","name":"Cure Curse","cooldown":0,"mana":60,"item":0,"itemcount":0},{"id":181,"realid":535,"type":2,"job":"Priest","name":"Cure Disease","cooldown":0,"mana":120,"item":0,"itemcount":0},{"id":182,"realid":4,"type":3,"job":"Mage","name":"Summon Friend","cooldown":1,"mana":5,"item":0,"itemcount":0}]''')


def _kof_normalize_name(value):
    value = unicodedata.normalize("NFKD", str(value or ""))
    value = "".join(ch for ch in value if not unicodedata.combining(ch))
    return re.sub(r"[^a-z0-9]", "", value.casefold())


class KofSkillCatalog:
    def __init__(self, tracker_skills=None):
        self.skills = [dict(row) for row in _KOF_SKILL_ROWS]
        # Keep the live analyzer table by reference when supplied; it may be
        # populated after the catalog is created during client startup.
        self.tracker_skills = tracker_skills if tracker_skills is not None else {}

    def jobs(self):
        return sorted({row["job"] for row in self.skills})

    def by_job(self, job):
        return [row for row in self.skills if row["job"].casefold() == str(job).casefold()]

    def tracker_candidates(self, skill, class_id=None):
        wanted_name = _kof_normalize_name(skill.get("name", ""))
        suffix = f'{int(skill.get("realid", 0)) % 1000:03d}'
        class_prefix = str(int(class_id)) if class_id else ""
        # Myko names can differ from KOF's legacy display names even when the
        # RealId suffix and class-specific Tracker ID identify the same skill.
        name_aliases = {
            "bloodofwolf": {"bloodofwolf", "strengthofwolf"},
        }
        accepted_names = name_aliases.get(wanted_name, {wanted_name})
        found = []
        for raw_id, entry in self.tracker_skills.items():
            full_id = int(raw_id)
            full_text = str(full_id)
            tracker_name = _kof_normalize_name(entry.get("name", ""))
            if (full_text.endswith(suffix)
                    and (not class_prefix or full_text.startswith(class_prefix))
                    and tracker_name in accepted_names):
                found.append(full_id)
        return sorted(set(found))


class KofSkillBarStore:
    """KOF SkillBar persistence; tracker_skill_id is an integration-only mapping."""
    def __init__(self, path):
        self.path = Path(path)
        self.path.parent.mkdir(parents=True, exist_ok=True)
        self.db = sqlite3.connect(str(self.path))
        self.db.row_factory = sqlite3.Row
        self.db.execute("""
            CREATE TABLE IF NOT EXISTS kof_skillbar (
                id INTEGER PRIMARY KEY AUTOINCREMENT,
                user TEXT NOT NULL,
                skillid INTEGER NOT NULL,
                skilltype INTEGER NOT NULL,
                usetime INTEGER NOT NULL DEFAULT 0,
                platform TEXT NOT NULL,
                tracker_skill_id INTEGER NOT NULL DEFAULT 0,
                UNIQUE(user, skillid)
            )
        """)
        columns = {row["name"] for row in self.db.execute("PRAGMA table_info(kof_skillbar)")}
        if "tracker_skill_id" not in columns:
            self.db.execute("ALTER TABLE kof_skillbar ADD COLUMN tracker_skill_id INTEGER NOT NULL DEFAULT 0")
        self.db.commit()

    def list(self, user, platform):
        rows = self.db.execute(
            "SELECT * FROM kof_skillbar WHERE user=? AND platform=? ORDER BY skillid DESC",
            (str(user), str(platform))
        ).fetchall()
        return [dict(row) for row in rows]

    def add(self, user, skill, tracker_skill_id, platform="MYKORETRO"):
        # Exact skills.json ID is the skillbar key; duplicate check is per character.
        existing = self.db.execute(
            "SELECT * FROM kof_skillbar WHERE user=? AND skillid=? LIMIT 1",
            (str(user), int(skill["id"]))
        ).fetchone()
        if existing:
            return dict(existing), False
        self.db.execute(
            """INSERT INTO kof_skillbar
               (user, skillid, skilltype, usetime, platform, tracker_skill_id)
               VALUES (?, ?, ?, 0, ?, ?)""",
            (str(user), int(skill["id"]), int(skill["type"]), str(platform), int(tracker_skill_id))
        )
        self.db.commit()
        return dict(self.db.execute(
            "SELECT * FROM kof_skillbar WHERE user=? AND skillid=? LIMIT 1",
            (str(user), int(skill["id"]))
        ).fetchone()), True

    def remove(self, user, skill_id):
        self.db.execute(
            "DELETE FROM kof_skillbar WHERE user=? AND skillid=?",
            (str(user), int(skill_id))
        )
        self.db.commit()

    def replace(self, user, skills, platform="MYKORETRO"):
        """Replace a character skillbar from a named settings profile."""
        with self.db:
            self.db.execute(
                "DELETE FROM kof_skillbar WHERE user=?",
                (str(user),)
            )
            for row in skills if isinstance(skills, list) else []:
                skill_id = int(row.get("skillid", 0) or 0)
                tracker_id = int(row.get("tracker_skill_id", 0) or 0)
                if skill_id <= 0 or tracker_id <= 0:
                    continue
                self.db.execute(
                    """INSERT OR REPLACE INTO kof_skillbar
                       (user, skillid, skilltype, usetime, platform, tracker_skill_id)
                       VALUES (?, ?, ?, 0, ?, ?)""",
                    (str(user), skill_id, int(row.get("skilltype", 0) or 0),
                     str(platform), tracker_id)
                )

    def record_use(self, user, skill_id, now_ms=None):
        stamp = int(time.monotonic() * 1000) if now_ms is None else int(now_ms)
        self.db.execute(
            "UPDATE kof_skillbar SET usetime=? WHERE user=? AND skillid=?",
            (stamp, str(user), int(skill_id))
        )
        self.db.commit()

    def close(self):
        self.db.close()


class KofAutomationSkillStore:
    """Per-character ordered attack/timed skill lists."""
    def __init__(self, path):
        self.db = sqlite3.connect(str(path))
        self.db.execute("""
            CREATE TABLE IF NOT EXISTS kof_automation_skills (
                user TEXT NOT NULL, platform TEXT NOT NULL, mode TEXT NOT NULL,
                position INTEGER NOT NULL, tracker_skill_id INTEGER NOT NULL,
                kof_skill_id INTEGER NOT NULL, name TEXT NOT NULL,
                PRIMARY KEY(user, platform, mode, tracker_skill_id)
            )
        """)
        self.db.commit()

    def list(self, user, platform, mode):
        rows = self.db.execute(
            "SELECT * FROM kof_automation_skills WHERE user=? AND platform=? AND mode=? ORDER BY position",
            (str(user), str(platform), str(mode))
        ).fetchall()
        return [dict(zip(("user","platform","mode","position","tracker_skill_id","kof_skill_id","name"), row)) for row in rows]

    def add(self, user, platform, mode, row):
        if self.db.execute(
            "SELECT 1 FROM kof_automation_skills WHERE user=? AND platform=? AND mode=? AND tracker_skill_id=?",
            (str(user), str(platform), str(mode), int(row["tracker_skill_id"]))
        ).fetchone():
            return False
        position = len(self.list(user, platform, mode))
        self.db.execute(
            "INSERT INTO kof_automation_skills VALUES(?,?,?,?,?,?,?)",
            (str(user), str(platform), str(mode), position, int(row["tracker_skill_id"]),
             int(row["skillid"]), str(row["name"]))
        )
        self.db.commit()
        return True

    def remove(self, user, platform, mode, tracker_skill_id):
        rows = [r for r in self.list(user, platform, mode)
                if int(r["tracker_skill_id"]) != int(tracker_skill_id)]
        self._save(user, platform, mode, rows)

    def move(self, user, platform, mode, tracker_skill_id, offset):
        rows = self.list(user, platform, mode)
        index = next((i for i, r in enumerate(rows)
                      if int(r["tracker_skill_id"]) == int(tracker_skill_id)), -1)
        target = index + int(offset)
        if index < 0 or target < 0 or target >= len(rows):
            return
        rows[index], rows[target] = rows[target], rows[index]
        self._save(user, platform, mode, rows)

    def replace(self, user, platform, mode, rows):
        self._save(user, platform, mode, rows if isinstance(rows, list) else [])

    def _save(self, user, platform, mode, rows):
        self.db.execute(
            "DELETE FROM kof_automation_skills WHERE user=? AND platform=? AND mode=?",
            (str(user), str(platform), str(mode))
        )
        self.db.executemany(
            "INSERT INTO kof_automation_skills VALUES(?,?,?,?,?,?,?)",
            [(str(user), str(platform), str(mode), i, int(r["tracker_skill_id"]),
              int(r["kof_skill_id"]), str(r["name"])) for i, r in enumerate(rows)]
        )
        self.db.commit()


class KofTargetStore:
    """KOF-style checked target names, stored per character and platform."""
    def __init__(self, path):
        self.path = Path(path)
        self.path.parent.mkdir(parents=True, exist_ok=True)
        self.db = sqlite3.connect(str(self.path))
        self.db.execute("""
            CREATE TABLE IF NOT EXISTS kof_target_allowlist (
                user TEXT NOT NULL,
                platform TEXT NOT NULL,
                name TEXT NOT NULL,
                checked INTEGER NOT NULL DEFAULT 0,
                PRIMARY KEY(user, platform, name)
            )
        """)
        self.db.execute("""
            CREATE TABLE IF NOT EXISTS kof_target_settings (
                user TEXT NOT NULL,
                platform TEXT NOT NULL,
                attack_distance INTEGER NOT NULL DEFAULT 50,
                PRIMARY KEY(user, platform)
            )
        """)
        self.db.commit()

    def get_attack_distance(self, user, platform):
        row = self.db.execute(
            "SELECT attack_distance FROM kof_target_settings WHERE user=? AND platform=?",
            (str(user), str(platform))
        ).fetchone()
        return 50 if row is None else int(row[0])

    def set_attack_distance(self, user, platform, distance):
        self.db.execute(
            "INSERT INTO kof_target_settings(user, platform, attack_distance) "
            "VALUES (?, ?, ?) "
            "ON CONFLICT(user, platform) DO UPDATE SET attack_distance=excluded.attack_distance",
            (str(user), str(platform), max(0, min(999999, int(distance))))
        )
        self.db.commit()

    def entries(self, user, platform):
        rows = self.db.execute(
            "SELECT name, checked FROM kof_target_allowlist "
            "WHERE user=? AND platform=? ORDER BY name COLLATE NOCASE",
            (str(user), str(platform))
        ).fetchall()
        return {str(name): bool(checked) for name, checked in rows}

    def checked_names(self, user, platform):
        rows = self.db.execute(
            "SELECT name FROM kof_target_allowlist "
            "WHERE user=? AND platform=? AND checked=1 ORDER BY name COLLATE NOCASE",
            (str(user), str(platform))
        ).fetchall()
        return [str(row[0]) for row in rows]

    def set_checked(self, user, platform, name, checked):
        name = str(name).strip()
        if not name:
            return
        self.db.execute(
            "INSERT INTO kof_target_allowlist(user, platform, name, checked) "
            "VALUES (?, ?, ?, ?) "
            "ON CONFLICT(user, platform, name) DO UPDATE SET checked=excluded.checked",
            (str(user), str(platform), name, 1 if checked else 0)
        )
        self.db.commit()

    def clear(self, user, platform):
        self.db.execute(
            "DELETE FROM kof_target_allowlist WHERE user=? AND platform=?",
            (str(user), str(platform))
        )
        self.db.commit()

    def replace(self, user, platform, entries, attack_distance):
        """Replace a character target allowlist and its distance setting."""
        with self.db:
            self.db.execute(
                "DELETE FROM kof_target_allowlist WHERE user=? AND platform=?",
                (str(user), str(platform))
            )
            if isinstance(entries, dict):
                self.db.executemany(
                    """INSERT INTO kof_target_allowlist(user, platform, name, checked)
                       VALUES (?, ?, ?, ?)""",
                    [
                        (str(user), str(platform), str(name).strip(), 1 if checked else 0)
                        for name, checked in entries.items() if str(name).strip()
                    ]
                )
            self.db.execute(
                """INSERT INTO kof_target_settings(user, platform, attack_distance)
                   VALUES (?, ?, ?)
                   ON CONFLICT(user, platform) DO UPDATE
                   SET attack_distance=excluded.attack_distance""",
                (str(user), str(platform), max(0, min(999999, int(attack_distance))))
            )

    def close(self):
        self.db.close()


class KofSettingsProfileStore:
    """Named, reusable Tracker settings profiles."""
    def __init__(self, path):
        self.db = sqlite3.connect(str(path))
        self.db.execute("""
            CREATE TABLE IF NOT EXISTS tracker_settings_profiles (
                name TEXT PRIMARY KEY COLLATE NOCASE,
                payload TEXT NOT NULL,
                updated_at TEXT NOT NULL
            )
        """)
        self.db.commit()

    def names(self):
        return [
            str(row[0]) for row in self.db.execute(
                "SELECT name FROM tracker_settings_profiles ORDER BY name COLLATE NOCASE"
            ).fetchall()
        ]

    def get(self, name):
        row = self.db.execute(
            "SELECT payload FROM tracker_settings_profiles WHERE name=?",
            (str(name),)
        ).fetchone()
        if not row:
            return None
        try:
            value = json.loads(row[0])
        except (TypeError, ValueError):
            return None
        return value if isinstance(value, dict) else None

    def save(self, name, payload):
        self.db.execute(
            """INSERT INTO tracker_settings_profiles(name, payload, updated_at)
               VALUES (?, ?, ?)
               ON CONFLICT(name) DO UPDATE SET
               payload=excluded.payload, updated_at=excluded.updated_at""",
            (str(name), json.dumps(payload, ensure_ascii=False),
             datetime.now().isoformat(timespec="seconds"))
        )
        self.db.commit()

    def delete(self, name):
        self.db.execute(
            "DELETE FROM tracker_settings_profiles WHERE name=?",
            (str(name),)
        )
        self.db.commit()

    def close(self):
        self.db.close()


def kof_skill_ready(skill, bar_entry, now_ms=None, wait_time=True):
    now_ms = int(time.monotonic() * 1000) if now_ms is None else int(now_ms)
    if int(skill.get("type", 0)) == 2 and not wait_time:
        return True
    cooldown_ms = int(skill.get("cooldown", 0)) * 1000
    return cooldown_ms == 0 or now_ms > int(bar_entry.get("usetime", 0)) + cooldown_ms


# KOF Mage: deliberately one shared MemberResistTime for Lightning/Flame/Glacier.
_KOF_MAGE_RESIST_ORDER = (
    ("lightning", "Immunity Lightning"),
    ("flame", "Immunity Fire"),
    ("glacier", "Immunity Cold"),
)
_KOF_MAGE_RESIST_INTERVAL_MS = 305000
_KOF_MAGE_RESIST_RANGE = 30
_KOF_MAGE_SUMMON_DISTANCE = 50


def kof_mage_resist_cycle(enabled, member_resist_time_ms, now_ms,
                          member_base_found, member_distance, is_self,
                          has_skill, use_skill):
    shared_time = int(member_resist_time_ms)
    attempted = []
    for option, skill_name in _KOF_MAGE_RESIST_ORDER:
        if not enabled.get(option, False):
            continue
        if not int(now_ms) > shared_time + _KOF_MAGE_RESIST_INTERVAL_MS:
            continue
        if not (member_base_found or is_self):
            continue
        if not (float(member_distance) < _KOF_MAGE_RESIST_RANGE or is_self):
            continue
        if not has_skill(skill_name):
            continue
        attempted.append(skill_name)
        if use_skill(skill_name):
            shared_time = int(now_ms)
    return shared_time, attempted


def kof_mage_summon_friend_due(enabled, is_self, member_base_found, member_distance):
    return bool(enabled and not is_self and (
        not member_base_found or float(member_distance) > _KOF_MAGE_SUMMON_DISTANCE
    ))


def kof_rogue_party_minor_due(enabled, allowed_member, hp, max_hp, threshold):
    if int(max_hp) <= 0:
        return False
    return bool(enabled and allowed_member and (int(hp) * 100 / int(max_hp)) <= int(threshold))


def kof_priest_group_heal_due(enabled, allowed_member, hp, max_hp,
                              threshold, party_count, required_members):
    if int(max_hp) <= 0:
        return False
    return bool(
        enabled and allowed_member
        and (int(hp) * 100 / int(max_hp)) <= int(threshold)
        and int(party_count) >= int(required_members)
    )


def kof_priest_cure_skills(enabled_curse, enabled_disease, cure_flag):
    result = []
    if enabled_curse and int(cure_flag) == 256:
        result.append("Cure Curse")
    if enabled_disease and int(cure_flag) in (257, 1, 65536):
        result.append("Cure Disease")
    return tuple(result)


# --- core/state.py ---
class GameState:
    character: Optional[dict] = None
    target: Optional[dict] = None
    attacks: list = field(default_factory=list)
    movements: list = field(default_factory=list)
    packet_count: int = 0

    def update_character(self, data: dict) -> None:
        if data:
            self.character = data.copy()

    def update_target(self, target_id: int, hp=None, max_hp=None) -> None:
        if self.target is None or self.target.get("id") != target_id:
            self.target = {
                "id": target_id,
                "hp": hp,
                "max_hp": max_hp,
            }
        else:
            if hp is not None:
                self.target["hp"] = hp
            if max_hp is not None:
                self.target["max_hp"] = max_hp

    def add_attack(self, event: dict) -> None:
        self.attacks.append(event)

    def add_movement(self, event: dict) -> None:
        self.movements.append(event)

# --- core/target.py ---
class TargetTracker:
    def __init__(self):
        self.current = None
        self.history = []

    def select(self, target_id, hp=None, max_hp=None):
        self.current = {
            "id": target_id,
            "hp": hp,
            "max_hp": max_hp,
            "last_hp": hp,
            "damage": 0,
        }
        self.history.append({
            "event": "select",
            "target_id": target_id,
            "hp": hp,
        })
        return self.current

    def update_hp(self, target_id, hp, max_hp=None):
        if self.current is None or self.current["id"] != target_id:
            self.select(target_id, hp, max_hp)
            return None

        previous_hp = self.current["hp"]
        damage = None

        if previous_hp is not None and hp < previous_hp:
            damage = previous_hp - hp
            self.current["damage"] += damage

        self.current["last_hp"] = previous_hp
        self.current["hp"] = hp

        if max_hp is not None:
            self.current["max_hp"] = max_hp

        self.history.append({
            "event": "hp_update",
            "target_id": target_id,
            "previous_hp": previous_hp,
            "hp": hp,
            "damage": damage,
        })
        return damage

# --- core/auto_loot.py ---
class AutoLootManager:
    """Sandik, esya, aktif islem ve zaman asimi takibi."""

    SUCCESS_RESULTS = (1, 2, 5)
    PARTY_RESULTS = (3, 4)
    ACTION_TIMEOUT = 1.0
    OPEN_ACTION_TIMEOUT = 2.0
    DROP_TIMEOUT = 20.0
    DROP_OPEN_WAIT = 0.05
    MAX_ATTEMPTS = 3
    MAX_OPEN_ATTEMPTS = 2
    MAX_ITEM_ATTEMPTS = 3

    def __init__(self):
        self.enabled = False
        self.bundles = {}
        self.queue = deque()
        self.events_seen = 0
        self.active_bundle_id = None
        self.pending_action = None
        self.pending_since = 0.0
        self.action_attempts = 0
        self.return_requested = False
        self.has_loot_activity = False
        self.allow_approach = True

    def set_enabled(self, enabled):
        self.enabled = bool(enabled)
        self.return_requested = False
        self.has_loot_activity = False
        if not self.enabled:
            self.queue.clear()
            self.active_bundle_id = None
            self.pending_action = None
            self.pending_since = 0.0

    def process_events(self, events):
        if not self.enabled:
            return

        for event in events:
            if not isinstance(event, dict):
                continue

            self.events_seen += 1
            kind = event.get("type")

            if kind == "loot_drop":
                self._drop(event)
            elif kind == "bundle_open_request":
                self._opening(event)
            elif kind == "bundle_contents":
                self._contents(event)
            elif kind == "item_get_request":
                self._item_request(event)
            elif kind == "item_get_result":
                self._item_result(event)

        self._expire_pending()
        self._expire_drops()
        self._sync_queue()
        self._select_active()

    def _drop(self, event):
        bundle_id = int(event.get("bundle_id", 0))
        if not bundle_id:
            return

        if self.pending_action and self.pending_action.get("type") == "return_home":
            self._clear_pending()
        self.return_requested = False
        self.has_loot_activity = True
        if bundle_id not in self.bundles:
            self.bundles[bundle_id] = {
                "bundle_id": bundle_id,
                "mob_id": event.get("mob_id"),
                "state": "dropped",
                "items": {},
                "created_at": unix_time(),
                "attempts": 0,
                "open_attempts": 0,
            }
            self.queue.append(bundle_id)

    def _opening(self, event):
        bundle_id = int(event.get("bundle_id", 0))
        bundle = self.bundles.get(bundle_id)
        if bundle:
            bundle["state"] = "opening"
            # Sunucu cevabi gelene kadar islem beklemede kalmali.

    def _contents(self, event):
        bundle_id = int(event.get("bundle_id", 0))
        bundle = self.bundles.get(bundle_id)
        if not bundle:
            return

        if self.pending_action and self.pending_action.get("bundle_id") == bundle_id:
            self._clear_pending()

        if int(event.get("result", 0)) not in (0, 1):
            if bundle.get("open_attempts", 0) >= self.MAX_OPEN_ATTEMPTS:
                bundle["state"] = "failed"
            else:
                bundle["state"] = "dropped"
                bundle["retry_after"] = unix_time() + 0.15
            return

        items = {}
        for index, slot in enumerate(event.get("slots", [])):
            if not isinstance(slot, dict):
                continue

            item_id = int(slot.get("item_id", 0))
            slot_id = int(slot.get("slot", index))
            amount = int(slot.get("amount", 0))

            if item_id:
                items[slot_id] = {
                    "item_id": item_id,
                    "slot": slot_id,
                    "amount": amount,
                    "state": "available",
                    "attempts": 0,
                    "data": slot,
                }

        bundle["items"] = items
        bundle["state"] = "empty" if not items else "ready"

    def _item_request(self, event):
        bundle_id = int(event.get("bundle_id", 0))
        item_id = int(event.get("item_id", 0))
        bundle = self.bundles.get(bundle_id)
        if not bundle:
            return

        pending_slot = None
        if self.pending_action:
            if (self.pending_action.get("type") == "get_item"
                    and self.pending_action.get("bundle_id") == bundle_id
                    and self.pending_action.get("item_id") == item_id):
                pending_slot = self.pending_action.get("slot")

        if pending_slot is not None:
            item = bundle["items"].get(int(pending_slot))
            if item and item["item_id"] == item_id:
                item["state"] = "requested"
                return

        for item in bundle["items"].values():
            if item["item_id"] == item_id and item["state"] == "available":
                item["state"] = "requested"
                break
    def _item_result(self, event):
        item_id = int(event.get("item_id", 0))
        result = int(event.get("result", 0))

        bundle_id = int(event.get("bundle_id", 0))
        slot_id = event.get("slot")

        pending = self.pending_action
        if pending and pending.get("type") == "get_item":
            pending_item_id = int(pending.get("item_id", 0))

            if not bundle_id and pending_item_id == item_id:
                bundle_id = int(pending.get("bundle_id", 0))

            if slot_id is None and pending_item_id == item_id:
                slot_id = pending.get("slot")

        bundle = self.bundles.get(bundle_id)
        if not bundle:
            return

        items = bundle["items"]
        item = items.get(int(slot_id)) if slot_id is not None else None

        if item is None and item_id:
            item = next(
                (entry for entry in items.values()
                 if entry["item_id"] == item_id),
                None,
            )

        if item is None:
            return

        if pending and pending.get("bundle_id") == bundle_id:
            if pending.get("slot") == item["slot"]:
                self._clear_pending()

        if result in self.SUCCESS_RESULTS or result in self.PARTY_RESULTS:
            items.pop(item["slot"], None)
        elif result in (0, 7):
            # Sunucu envanter/alim reddi verdi; diger esyalara ve sandiklara devam et.
            item["state"] = "blocked"
        else:
            item["attempts"] = item.get("attempts", 0) + 1
            item["state"] = (
                "blocked" if item["attempts"] >= self.MAX_ITEM_ATTEMPTS
                else "available"
            )

        bundle["state"] = "completed" if not items else "ready"
    def _expire_drops(self, now=None):
        # Sandiklar yalnizca yaslari nedeniyle kuyruktan silinmez.
        return

    def _clear_pending(self):
        self.pending_action = None
        self.pending_since = 0.0
        self.action_attempts = 0

    def _expire_pending(self, now=None):
        if not self.pending_action:
            return

        now = unix_time() if now is None else now
        timeout = (
            self.OPEN_ACTION_TIMEOUT
            if self.pending_action.get("type") == "open_bundle"
            else self.ACTION_TIMEOUT
        )
        if now - self.pending_since < timeout:
            return

        bundle_id = self.pending_action.get("bundle_id")
        bundle = self.bundles.get(bundle_id)

        if (self.pending_action.get("type") == "open_bundle"
                and bundle
                and bundle.get("open_attempts", 0) >= self.MAX_OPEN_ATTEMPTS):
            bundle["state"] = "failed"
            self._clear_pending()
            return

        if self.action_attempts >= self.MAX_ATTEMPTS:
            if bundle:
                if self.pending_action.get("type") == "open_bundle":
                    bundle["state"] = "failed"
                elif self.pending_action.get("type") == "get_item":
                    slot_id = self.pending_action.get("slot")
                    item = bundle["items"].get(slot_id)
                    if item:
                        item["state"] = "available"
                    bundle["state"] = "ready"
                bundle["retry_after"] = now + 0.5
            self._clear_pending()
            return

        if bundle:
            if self.pending_action.get("type") == "open_bundle":
                bundle["state"] = "dropped"
            else:
                item = bundle["items"].get(self.pending_action.get("slot"))
                if item:
                    item["state"] = "available"
                bundle["state"] = "ready"

        self.pending_action = None
        self.pending_since = 0.0

    def _sync_queue(self):
        terminal = {"completed", "empty", "failed"}
        self.queue = deque(
            bundle_id for bundle_id in self.queue
            if self.bundles.get(bundle_id, {}).get("state") not in terminal
        )

    def _select_active(self, now=None):
        now = unix_time() if now is None else now
        eligible = next(
            (
                bundle_id for bundle_id in self.queue
                if now >= float(self.bundles.get(bundle_id, {}).get("retry_after", 0.0))
            ),
            None,
        )
        if eligible is not None:
            self.active_bundle_id = eligible
        elif self.active_bundle_id not in self.queue:
            self.active_bundle_id = self.queue[0] if self.queue else None

    def next_action(self, now=None):
        """Sonraki islemi tarif eder; oyun istemcisine komut gondermez."""
        if not self.enabled:
            return None

        now = unix_time() if now is None else now
        self._expire_pending(now)
        self._expire_drops(now)
        self._sync_queue()
        self._select_active()

        if self.pending_action:
            return None

        if self.active_bundle_id is None:
            # Paket tabanli loot karakteri hareket ettirmez; eve donus komutu yok.
            return None

        bundle = self.bundles[self.active_bundle_id]
        if now < float(bundle.get("retry_after", 0.0)):
            return None

        if bundle["state"] == "dropped":
            # KOF AutoLootEvent: ganimet dustukten hemen sonra degil,
            # kisa bir guvenlik beklemesinden sonra acma istegi ver.
            if now - bundle.get("created_at", now) < self.DROP_OPEN_WAIT:
                return None
            mob_id = int(bundle.get("mob_id") or 0)
            if mob_id <= 0:
                return None
            action = {
                "type": "open_bundle",
                "bundle_id": self.active_bundle_id,
                "mob_id": mob_id,
            }
            bundle["open_attempts"] = bundle.get("open_attempts", 0) + 1
        elif bundle["state"] == "ready":
            item = next(
                (entry for entry in bundle["items"].values()
                 if entry["state"] == "available"),
                None,
            )
            if item is None:
                if bundle["items"] and all(
                    entry.get("state") == "blocked"
                    for entry in bundle["items"].values()
                ):
                    bundle["state"] = "completed"
                    self._sync_queue()
                    self._select_active()
                    return self.next_action(now)
                return None

            action = {
                "type": "get_item",
                "bundle_id": self.active_bundle_id,
                "item_id": item["item_id"],
                "slot": item["slot"],
            }
            item["state"] = "planned"
        else:
            return None

        self.pending_action = action
        self.pending_since = now
        self.action_attempts += 1
        bundle["attempts"] += 1
        return dict(action)

    def snapshot(self):
        return {
            "enabled": self.enabled,
            "queued": len(self.queue),
            "queue_order": list(self.queue),
            "active_bundle_id": self.active_bundle_id,
            "pending_action": self.pending_action,
            "action_attempts": self.action_attempts,
            "bundles": len(self.bundles),
            "events_seen": self.events_seen,
            "states": {
                bundle_id: {
                    "state": bundle["state"],
                    "item_count": len(bundle["items"]),
                }
                for bundle_id, bundle in self.bundles.items()
            },
        }

# --- analyzer/live.py ---
PRIVATE_KEY = 1311768467284833366


def decode_ko_text(raw):
    """Decode the game's single-byte KoText character table."""
    high_control = (
        8364, 0, 8218, 402, 8222, 8230, 8224, 8225,
        710, 8240, 352, 8249, 338, 0, 0, 0,
        0, 8216, 8217, 8220, 8221, 8226, 8211, 8212,
        732, 8482, 353, 8250, 339, 0, 0, 376,
    )
    turkish = {
        208: 286, 221: 304, 222: 350,
        240: 287, 253: 305, 254: 351,
    }

    chars = []
    for byte in raw:
        if 128 <= byte < 160:
            mapped = high_control[byte - 128]
            codepoint = mapped if mapped else byte
        elif byte in turkish:
            codepoint = turkish[byte]
        elif byte == 13:
            codepoint = 8195
        else:
            codepoint = byte
        chars.append(chr(codepoint))
    return "".join(chars)

# --- analyzer/live.py ---
class LiveAnalyzer:
    def __init__(self):
        self.key_bytes = None
        self.public_key = None
        self.state = GameState()
        self.target_tracker = TargetTracker()
        self.combat_tracker = CombatTracker()
        self.character = {}
        self.errors = []

        root = Path(__file__).resolve().parent
        skill_file = root / "data" / "skills.json"
        if not skill_file.exists():
            skill_file = root / "skills.json"
        self.skills = {}
        if skill_file.exists():
            with skill_file.open("r", encoding="utf-8") as f:
                self.skills = json.load(f).get("main", {})

    def reset_session(self):
        """Yeni oyun baglantisi: eski sifreleme anahtari gecersizdir."""
        self.key_bytes = None
        self.public_key = None

    def process(self, item):
        result = {
            "character": None,
            "target": None,
            "events": [],
            "decoded_count": 0,
            "errors": [],
            "decoded_packets": [],
        }

        if "/tcp/" not in item.get("url", ""):
            return result

        direction = item.get("direction")
        if direction not in ("GELEN", "GIDEN"):
            return result

        try:
            raw = base64.b64decode(item.get("payload", ""))
            frames = extract_frames(raw)

            for body in frames:
                if direction == "GIDEN":
                    if self.key_bytes is None:
                        continue

                    decoded = crypt(body, self.key_bytes)
                    if len(decoded) < 9:
                        continue

                    payload = decoded[4:-4]
                else:
                    payload = body

                    if self.key_bytes is not None:
                        decrypted = crypt(body, self.key_bytes)

                        if decrypted.startswith(b"\xFC\x1E") and len(decrypted) >= 6:
                            payload = decrypted[5:]
                        elif len(body) >= 11 and body[0] == 43:
                            # Yeni baglantinin anahtar paketi duz gelir (opcode 43).
                            # Eski anahtarla cozulemedigi icin oturumu sifirla.
                            self.reset_session()
                            payload = body
                        else:
                            continue
                    elif body.startswith(b"\xFC\x1E") and len(body) >= 6:
                        payload = body[5:]

                if not payload:
                    continue

                self._dispatch(payload, result, direction=direction)
                result["decoded_count"] += 1

        except Exception as exc:
            result["errors"].append(str(exc))

        result["character"] = self.character.copy() or None
        result["target"] = (
            self.target_tracker.current.copy()
            if self.target_tracker.current else None
        )
        return result

    def process_native_payload(self, payload, direction):
        """Analyze an already-decoded logical game payload from the native client."""
        result = {
            "character": None,
            "target": None,
            "events": [],
            "decoded_count": 0,
            "errors": [],
            "decoded_packets": [],
        }

        if direction not in ("GELEN", "GIDEN"):
            result["errors"].append("Geçersiz native telemetry yönü")
            return result

        if not isinstance(payload, (bytes, bytearray)) or not payload:
            result["errors"].append("Native payload boş veya bytes değil")
            return result

        try:
            self._dispatch(bytes(payload), result, direction=direction)
            result["decoded_count"] = 1 if result["decoded_packets"] else 0
        except Exception as exc:
            result["errors"].append(str(exc))

        result["character"] = self.character.copy() or None
        result["target"] = (
            self.target_tracker.current.copy()
            if self.target_tracker.current else None
        )
        return result

    def _dispatch(self, payload, result, depth=0, direction=None):
        if not payload or depth > 8:
            return

        opcode = payload[0]

        result.setdefault("decoded_packets", []).append({
            "direction": direction,
            "opcode": opcode,
            "length": len(payload),
            "hex": payload.hex(" "),
        })

        if opcode == 43 and len(payload) >= 11:
            self.public_key = struct.unpack_from("<q", payload, 3)[0]
            value = (self.public_key ^ PRIVATE_KEY) & 0xFFFFFFFFFFFFFFFF
            self.key_bytes = value.to_bytes(8, "little")
            result["events"].append({"type": "key_received"})
            return

        if opcode == 66:
            if len(payload) < 9:
                return
            compressed_size, original_size = struct.unpack_from("<HH", payload, 1)
            compressed = payload[9:9 + compressed_size]
            inflated = lzf_decompress(compressed, original_size)
            self._dispatch(inflated, result, depth + 1, direction)
            return

        if opcode == 68:
            if len(payload) < 3:
                return
            total = int.from_bytes(payload[1:3], "little")
            pos = 3
            while pos < total:
                if pos + 2 > len(payload):
                    return
                size = int.from_bytes(payload[pos:pos + 2], "little")
                pos += 2
                if size <= 0 or size >= total or pos + size > len(payload):
                    return
                self._dispatch(payload[pos:pos + size], result, depth + 1, direction)
                pos += size
            return

        if opcode == 14:
            info = parse_myinfo(payload)
            if info:
                self.character.update(info)
                self.state.update_character(self.character)
                result["events"].append({"type": "myinfo"})
            return

        # Knight Online 1.298 loot paketleri; yon bilgisi zorunludur.
        if opcode == 0x23 and direction == "GELEN" and len(payload) >= 7:
            mob_id = struct.unpack_from("<h", payload, 1)[0]
            bundle_id = struct.unpack_from("<I", payload, 3)[0]
            result["events"].append({
                "type": "loot_drop",
                "mob_id": mob_id,
                "bundle_id": bundle_id,
            })
            return

        if opcode == 0x24 and direction == "GIDEN" and len(payload) >= 5:
            bundle_id = struct.unpack_from("<I", payload, 1)[0]
            result["events"].append({
                "type": "bundle_open_request",
                "bundle_id": bundle_id,
            })
            return

        if opcode == 0x24 and direction == "GELEN" and len(payload) >= 42:
            slots = []
            for index in range(6):
                offset = 1 + index * 6
                item_id, amount = struct.unpack_from("<Ih", payload, offset)
                if item_id or amount:
                    slots.append({
                        "slot": index,
                        "item_id": item_id,
                        "amount": amount,
                    })
            bundle_id = struct.unpack_from("<I", payload, 37)[0]
            status = payload[41]
            result["events"].append({
                "type": "bundle_contents",
                "bundle_id": bundle_id,
                "result": status,
                "slots": slots,
            })
            return

        if opcode == 0x26 and direction == "GIDEN" and len(payload) >= 9:
            bundle_id, item_id = struct.unpack_from("<II", payload, 1)
            result["events"].append({
                "type": "item_get_request",
                "bundle_id": bundle_id,
                "item_id": item_id,
            })
            return

        if opcode == 0x26 and direction == "GELEN" and len(payload) >= 2:
            status = payload[1]
            event = {"type": "item_get_result", "result": status}

            if status in (1, 2, 5):
                minimum = 15 if status == 2 else 17
                if len(payload) < minimum:
                    return
                event["slot"] = payload[2]
                event["item_id"] = struct.unpack_from("<I", payload, 3)[0]
                offset = 7
                if status != 2:
                    event["amount"] = struct.unpack_from("<h", payload, offset)[0]
                    offset += 2
                event["total_gold"] = struct.unpack_from("<I", payload, offset)[0]
                offset += 4
                event["bundle_id"] = struct.unpack_from("<I", payload, offset)[0]
            elif status in (0, 7) and len(payload) >= 10:
                event["item_id"] = struct.unpack_from("<I", payload, 2)[0]
                event["bundle_id"] = struct.unpack_from("<I", payload, 6)[0]
            elif status in (3, 4):
                # Source order: item_id (u32), text2 (u16 length + KoText bytes), box (u32).
                if len(payload) < 12:
                    return
                name_length = struct.unpack_from("<H", payload, 6)[0]
                name_start = 8
                name_end = name_start + name_length
                if name_end + 4 > len(payload):
                    return
                event["item_id"] = struct.unpack_from("<I", payload, 2)[0]
                event["taker_name"] = decode_ko_text(payload[name_start:name_end])
                event["bundle_id"] = struct.unpack_from("<I", payload, name_end)[0]

            result["events"].append(event)
            return


        if opcode == 34 and len(payload) >= 14:
            target_id = struct.unpack_from("<h", payload, 1)[0]
            maximum, current = struct.unpack_from("<ii", payload, 4)
            change = struct.unpack_from("<h", payload, 12)[0]

            damage = self.target_tracker.update_hp(
                target_id, current, maximum
            )
            self.state.update_target(target_id, current, maximum)

            if damage:
                self.combat_tracker.add_damage(
                    target_id, damage, current
                )

            result["events"].append({
                "type": "target_hp",
                "target_id": target_id,
                "hp": current,
                "max_hp": maximum,
                "change": change,
                "damage": damage,
            })
            return

        if opcode == 74 and len(payload) >= 10:
            change_type = payload[1]
            amount, total = struct.unpack_from("<II", payload, 2)
            self.character["gold"] = total
            self.state.update_character(self.character)
            result["events"].append({
                "type": "gold",
                "amount": amount,
                "total": total,
                "change_type": change_type,
            })
            return

        if opcode == 6 and len(payload) >= 12:
            mover_id = struct.unpack_from("<h", payload, 1)[0]
            if mover_id == self.character.get("id"):
                x = struct.unpack_from("<H", payload, 3)[0] / 10.0
                z = struct.unpack_from("<H", payload, 5)[0] / 10.0
                y = struct.unpack_from("<h", payload, 7)[0] / 10.0
                self.character.update({"x": x, "y": y, "z": z})
                self.state.update_character(self.character)
                result["events"].append({"type": "movement"})
            return

        if opcode == 49 and len(payload) >= 22:
            stage = payload[1]
            skill_id, source_id, target_id = struct.unpack_from("<Ihh", payload, 2)
            data = struct.unpack_from("<6h", payload, 10)

            skill = self.skills.get(str(skill_id), {})

            result["events"].append({
                "type": "magic_process",
                "stage": stage,
                "stage_name": {
                    1: "CASTING",
                    2: "FLYING",
                    3: "EFFECTING",
                    4: "FAIL",
                    6: "CANCEL",
                    7: "CANCEL_TRANSFORMATION",
                    10: "FAIL_TRANSFORMATION",
                }.get(stage, "UNKNOWN"),
                "skill_id": skill_id,
                "skill_name": skill.get("name", "Bilinmeyen"),
                "source_id": source_id,
                "target_id": target_id,
                "data": list(data),
            })
            return

# --- capture/service.py ---
class CaptureService(QThread):
    packet_received = Signal(dict)
    status_changed = Signal(str)
    error_occurred = Signal(str)

    def __init__(self, parent=None):
        super().__init__(parent)

        self.root = Path(__file__).resolve().parent

        self.stop_event = threading.Event()
        self.socket_lock = threading.Lock()
        self.sockets = []
        self.active_targets = set()
        self.active_lock = threading.Lock()

    def stop(self):
        self.stop_event.set()

        with self.socket_lock:
            active = list(self.sockets)

        for ws in active:
            try:
                ws.close()
            except Exception:
                pass


    def run(self):
        self.stop_event.clear()
        self.status_changed.emit("Myko ana sayfasi araniyor...")

        while not self.stop_event.is_set():
            ws = None

            try:
                with urllib.request.urlopen(
                    "http://127.0.0.1:9222/json/list",
                    timeout=5
                ) as response:
                    targets = json.loads(
                        response.read().decode("utf-8")
                    )

                pages = [
                    target for target in targets
                    if target.get("type") == "page"
                    and "play.mykoretro.com" in target.get("url", "")
                    and target.get("webSocketDebuggerUrl")
                ]

                if not pages:
                    self.status_changed.emit(
                        "Myko sayfasi bekleniyor..."
                    )
                    self.stop_event.wait(2)
                    continue

                page = pages[0]
                name = "PAGE " + page.get("url", "")

                ws = websocket.create_connection(
                    page["webSocketDebuggerUrl"],
                    timeout=5,
                    suppress_origin=True
                )
                ws.settimeout(1)

                with self.socket_lock:
                    self.sockets.append(ws)

                self.status_changed.emit(
                    "Ana sayfaya baglandi; Worker takibi baslatiliyor..."
                )

                next_id = 1
                cdp_pending = {}
                cdp_results = {}

                def send_command(method, params=None, session_id=None):
                    nonlocal next_id
                    command_id = next_id
                    command = {
                        "id": command_id,
                        "method": method,
                        "params": params or {}
                    }
                    if session_id:
                        command["sessionId"] = session_id

                    ws.send(json.dumps(command))
                    cdp_pending[command_id] = {
                        "method": method,
                        "session_id": session_id,
                        "sent_at": time.monotonic()
                    }
                    next_id += 1
                    return command_id

                def evaluate_js(expression, session_id=None):
                    command_id = send_command(
                        "Runtime.evaluate",
                        {
                            "expression": expression,
                            "returnByValue": True,
                            "awaitPromise": True
                        },
                        session_id
                    )
                    return command_id

                # --- __KO_WASM_EARLY_PROBE__: sayfa kodundan once WASM export indekslerini yakala ---
                wasm_probe_script = r"""
(() => {
    if (window.__KO_WASM_EARLY_PROBE_V2__) return;
    window.__KO_WASM_EARLY_PROBE_V2__ = true;

    const TARGETS = new Set([43550, 2316, 7421, 56560]);
    const moduleMaps = new WeakMap();
    const createdTables = [];
    const MAX_TABLE_SAMPLES = 48;

    function report(type, data) {
        try {
            if (typeof window.__koTrackerReport === "function") {
                window.__koTrackerReport(JSON.stringify({
                    type, time: new Date().toISOString(), ...data
                }));
            }
        } catch (_) {}
    }

    function safeKeys(value) {
        try { return value ? Reflect.ownKeys(value).map(String).slice(0, 100) : []; }
        catch (_) { return []; }
    }

    function koSnapshot(ko) {
        if (!ko || typeof ko !== "object") return null;
        const result = {};
        for (const key of safeKeys(ko)) {
            let value;
            try { value = ko[key]; } catch (_) { result[key] = {readError: true}; continue; }
            const item = {type: typeof value};
            if (value && (typeof value === "object" || typeof value === "function")) {
                item.keys = safeKeys(value);
                if (typeof value === "function") {
                    try { item.source = Function.prototype.toString.call(value).slice(0, 500); }
                    catch (_) {}
                }
            } else if (value === null || ["string", "number", "boolean"].includes(typeof value)) {
                item.value = value;
            }
            result[key] = item;
        }
        return result;
    }

    const hookedKoSockets = new WeakSet();
    let koSocketSendCount = 0;
    const MAX_KO_SOCKET_SEND_REPORTS = 100;

    function hookKoSocket(ko) {
        const socket = ko && ko.socket;
        if (!socket || typeof socket.send !== "function" || hookedKoSockets.has(socket)) return;
        const original = socket.send;
        const wrapped = function(id, text, ...rest) {
            const callId = ++koSocketSendCount;
            let stack = "";
            if (callId <= MAX_KO_SOCKET_SEND_REPORTS) {
                try { stack = String(new Error().stack || "").split("\n").slice(0, 14).join("\n"); } catch (_) {}
                report("ko_socket_send_call", {
                    callId,
                    socketId: id,
                    payloadType: typeof text,
                    payloadLength: typeof text === "string" ? text.length : null,
                    payloadPreview: typeof text === "string" ? text.slice(0, 120) : "",
                    extraArgs: rest.map(summarizeCallValue),
                    stack
                });
            } else if (callId === MAX_KO_SOCKET_SEND_REPORTS + 1) {
                report("ko_socket_send_limit", {limit: MAX_KO_SOCKET_SEND_REPORTS});
            }
            return Reflect.apply(original, this, [id, text, ...rest]);
        };
        try {
            Object.defineProperty(wrapped, "name", {value: original.name || "send"});
            socket.send = wrapped;
            if (socket.send === wrapped) {
                hookedKoSockets.add(socket);
                report("ko_socket_send_hook_installed", {socketKeys: safeKeys(socket)});
            } else {
                report("ko_socket_send_hook_failed", {error: "socket.send assignment did not stick"});
            }
        } catch (error) {
            report("ko_socket_send_hook_failed", {error: String(error)});
        }
    }

    function startKoPolling(ko) {
        if (!ko || window.__KO_WASM_KO_POLLING__) return;
        hookKoSocket(ko);
        window.__KO_WASM_KO_POLLING__ = true;
        let previous = "";
        let count = 0;
        const timer = setInterval(() => {
            count++;
            const snapshot = koSnapshot(ko);
            const serialized = JSON.stringify(snapshot);
            if (serialized !== previous) {
                previous = serialized;
                report("ko_runtime_snapshot", {poll: count, snapshot});
            }
            if (count >= 40) {
                clearInterval(timer);
                report("ko_runtime_poll_finished", {polls: count});
            }
        }, 750);
    }

    document.addEventListener("ko-hub", event => {
        const ko = event && event.detail;
        window.__KO_EARLY_HUB__ = ko;
        report("ko_hub", {
            koKeys: safeKeys(ko),
            socketKeys: safeKeys(ko && ko.socket)
        });
        hookKoSocket(ko);
        startKoPolling(ko);
    }, true);

    function readU32(bytes, state) {
        let value = 0, shift = 0, byte;
        do {
            if (state.p >= bytes.length || shift > 35) throw new Error("LEB128 invalid");
            byte = bytes[state.p++];
            value |= (byte & 0x7f) << shift;
            shift += 7;
        } while (byte & 0x80);
        return value >>> 0;
    }

    function readName(bytes, state) {
        const n = readU32(bytes, state);
        if (state.p + n > bytes.length) throw new Error("name out of bounds");
        const name = new TextDecoder().decode(bytes.subarray(state.p, state.p + n));
        state.p += n;
        return name;
    }

    function parseExportSection(source) {
        const bytes = source instanceof Uint8Array ? source : new Uint8Array(source);
        if (bytes.length < 8 || bytes[0] !== 0 || bytes[1] !== 0x61 ||
            bytes[2] !== 0x73 || bytes[3] !== 0x6d) return [];
        const state = {p: 8};
        while (state.p < bytes.length) {
            const sectionId = bytes[state.p++];
            const sectionSize = readU32(bytes, state);
            const end = state.p + sectionSize;
            if (end > bytes.length) throw new Error("section out of bounds");
            if (sectionId === 7) {
                const count = readU32(bytes, state);
                const exports = [];
                for (let i = 0; i < count; i++) {
                    const name = readName(bytes, state);
                    const kind = bytes[state.p++];
                    const index = readU32(bytes, state);
                    exports.push({name, kind, index});
                }
                return exports;
            }
            state.p = end;
        }
        return [];
    }

    function asBytes(source) {
        if (source instanceof ArrayBuffer) return new Uint8Array(source);
        if (ArrayBuffer.isView(source)) {
            return new Uint8Array(source.buffer, source.byteOffset, source.byteLength);
        }
        return null;
    }

    function tableSummary(table, origin) {
        let length = 0;
        try { length = table.length >>> 0; } catch (_) {}
        const indexes = [];
        const limit = Math.min(length, MAX_TABLE_SAMPLES);
        for (let i = 0; i < limit; i++) indexes.push(i);
        if (length > limit && length > 0) indexes.push(length - 1);
        // Tablo yuvasi indeksi ile WASM fonksiyon adi farkli olabilir.
        // Bu nedenle tum tabloyu tarayip cagri izindeki fonksiyon adlarini eslestir.
        for (const target of TARGETS) {
            if (Number.isInteger(target) && target >= 0 && target < length) {
                indexes.push(target);
            }
        }
        const uniqueIndexes = [...new Set(indexes)].sort((a, b) => a - b);
        const entries = [];
        const targetFunctionMatches = [];
        for (const index of uniqueIndexes) {
            try {
                const value = table.get(index);
                const name = typeof value === "function" ? (value.name || "") : "";
                entries.push({
                    index,
                    type: typeof value,
                    isNull: value === null,
                    name,
                    source: typeof value === "function"
                        ? Function.prototype.toString.call(value).slice(0, 180)
                        : undefined
                });
            } catch (error) {
                entries.push({index, error: String(error)});
            }
        }
        for (let index = 0; index < length; index++) {
            try {
                const value = table.get(index);
                if (typeof value === "function" && TARGETS.has(Number(value.name))) {
                    targetFunctionMatches.push({index, name: value.name});
                }
            } catch (_) {}
        }
        return {
            origin, length, sampled: entries.length, entries,
            targetFunctionMatches
        };
    }

    const TARGET_TABLE_INDEXES = new Set([2316, 7421, 43550, 56560]);
    function inspectInstance(result, source, exportMap, meta, importsObject) {
        try {
            const instance = result && result.instance ? result.instance : result;
            const module = result && result.module ? result.module : null;
            const exportsObject = instance && instance.exports;
            const runtimeNames = exportsObject ? Object.keys(exportsObject) : [];
            let imports = [], moduleExports = [];
            if (module) {
                try { imports = WebAssembly.Module.imports(module); } catch (_) {}
                try { moduleExports = WebAssembly.Module.exports(module); } catch (_) {}
            }
            const mapped = exportMap || [];
            const targetMatches = mapped.filter(item => item.kind === 0 && TARGETS.has(item.index));
            const exportedTables = [];
            const exportedMemories = [];
            if (exportsObject) {
                for (const name of runtimeNames) {
                    const value = exportsObject[name];
                    if (typeof WebAssembly.Table === "function" && value instanceof WebAssembly.Table) {
                        const summary = tableSummary(value, "export:" + name);
                        summary.targetEntries = summary.entries.filter(entry => TARGET_TABLE_INDEXES.has(entry.index));
                        exportedTables.push(summary);
                    }
                    if (typeof WebAssembly.Memory === "function" && value instanceof WebAssembly.Memory) {
                        try {
                            const memoryBuffer = value.buffer;
                            exportedMemories.push({
                                name,
                                accessible: !!memoryBuffer,
                                byteLength: memoryBuffer ? memoryBuffer.byteLength : null,
                                pages: memoryBuffer ? memoryBuffer.byteLength / 65536 : null,
                                shared: typeof SharedArrayBuffer === "function" &&
                                    memoryBuffer instanceof SharedArrayBuffer
                            });
                        } catch (memoryError) {
                            exportedMemories.push({
                                name,
                                accessible: false,
                                error: String(memoryError)
                            });
                        }
                    }
                }
            }
            const importedMemoryDescriptors = imports
                .filter(item => item.kind === "memory")
                .map(item => ({module: item.module, name: item.name, kind: item.kind}));

            const importedMemories = [];
            for (const descriptor of importedMemoryDescriptors) {
                try {
                    const namespace = importsObject &&
                        importsObject[descriptor.module];
                    const memory = namespace &&
                        namespace[descriptor.name];

                    if (typeof WebAssembly.Memory === "function" &&
                        memory instanceof WebAssembly.Memory) {
                        const buffer = memory.buffer;
                        importedMemories.push({
                            module: descriptor.module,
                            name: descriptor.name,
                            accessible: true,
                            byteLength: buffer.byteLength,
                            pages: buffer.byteLength / 65536,
                            shared: typeof SharedArrayBuffer === "function" &&
                                buffer instanceof SharedArrayBuffer
                        });
                        window.__KO_IMPORTED_MEMORIES__ =
                            window.__KO_IMPORTED_MEMORIES__ || {};
                        window.__KO_IMPORTED_MEMORIES__[
                            descriptor.module + "." + descriptor.name
                        ] = memory;
                    } else {
                        importedMemories.push({
                            module: descriptor.module,
                            name: descriptor.name,
                            accessible: false,
                            actualType: typeof memory
                        });
                    }
                } catch (memoryError) {
                    importedMemories.push({
                        module: descriptor.module,
                        name: descriptor.name,
                        accessible: false,
                        error: String(memoryError)
                    });
                }
            }
            report("wasm_instance_v2", {
                source,
                responseUrl: meta && meta.url || "",
                byteLength: meta && meta.byteLength || null,
                moduleImportCount: imports.length,
                moduleImports: imports,
                importedMemoryDescriptors,
                importedMemories,
                exportedMemoryCount: exportedMemories.length,
                exportedMemories,
                moduleExportCount: moduleExports.length,
                moduleExports,
                runtimeExportNames: runtimeNames,
                functionExportCount: mapped.filter(item => item.kind === 0).length,
                targetMatches,
                exports: mapped.map(item => ({
                    index: item.index,
                    name: item.name,
                    kind: item.kind,
                    runtimeType: typeof (exportsObject && exportsObject[item.name])
                })),
                exportedTables,
                createdTableCount: createdTables.length,
                createdTables: createdTables.slice(-12).map((table, i) => {
                    const summary = tableSummary(
                        table,
                        "created:" + (createdTables.length - Math.min(12, createdTables.length) + i)
                    );
                    summary.targetEntries = summary.entries.filter(entry => TARGET_TABLE_INDEXES.has(entry.index));
                    return summary;
                })
            });
        } catch (error) {
            report("wasm_probe_error_v2", {source, error: String(error)});
        }
    }

    // WebAssembly.Table örneklerini, oyun başlarken oluşturuldukları anda kaydet.
    try {
        const OriginalTable = WebAssembly.Table;
        WebAssembly.Table = new Proxy(OriginalTable, {
            construct(target, args, newTarget) {
                const table = Reflect.construct(target, args, newTarget);
                createdTables.push(table);
                report("wasm_table_created", {
                    count: createdTables.length,
                    descriptor: args && args[0] ? args[0] : null,
                    length: table.length
                });
                return table;
            }
        });
    } catch (error) {
        report("wasm_table_hook_error", {error: String(error)});
    }

    const wasm = WebAssembly;

    if (typeof wasm.instantiateStreaming === "function") {
        const original = wasm.instantiateStreaming;
        wasm.instantiateStreaming = function(source, imports) {
            const prepared = Promise.resolve(source).then(async response => {
                let map = [], byteLength = null;
                try {
                    const copy = await response.clone().arrayBuffer();
                    byteLength = copy.byteLength;
                    map = parseExportSection(copy);
                } catch (error) {
                    report("wasm_bytes_error_v2", {
                        source: "instantiateStreaming",
                        responseUrl: response && response.url || "",
                        error: String(error)
                    });
                }
                return {response, map, byteLength, url: response && response.url || ""};
            });
            return prepared.then(({response, map, byteLength, url}) =>
                original.call(this, response, imports).then(result => {
                    inspectInstance(result, "instantiateStreaming", map, {byteLength, url}, imports);
                    return result;
                })
            );
        };
    }

    if (typeof wasm.instantiate === "function") {
        const original = wasm.instantiate;
        wasm.instantiate = function(source, imports) {
            let map = [], byteLength = null;
            try {
                const bytes = asBytes(source);
                if (bytes) {
                    byteLength = bytes.byteLength;
                    map = parseExportSection(bytes);
                } else if (source instanceof wasm.Module) {
                    map = moduleMaps.get(source) || [];
                }
            } catch (error) {
                report("wasm_bytes_error_v2", {source: "instantiate", error: String(error)});
            }
            return original.call(this, source, imports).then(result => {
                inspectInstance(result, "instantiate", map, {byteLength, url: ""}, imports);
                return result;
            });
        };
    }

    if (typeof wasm.compile === "function") {
        const original = wasm.compile;
        wasm.compile = function(source) {
            let map = [], byteLength = null;
            try {
                const bytes = asBytes(source);
                if (bytes) {
                    byteLength = bytes.byteLength;
                    map = parseExportSection(bytes);
                }
            } catch (error) {
                report("wasm_bytes_error_v2", {source: "compile", error: String(error)});
            }
            return original.call(this, source).then(module => {
                moduleMaps.set(module, map);
                let imports = [], exports = [];
                try { imports = WebAssembly.Module.imports(module); } catch (_) {}
                try { exports = WebAssembly.Module.exports(module); } catch (_) {}
                report("wasm_compiled_v2", {
                    source: "compile", byteLength, moduleImports: imports,
                    moduleExports: exports, parsedExports: map.length,
                    targetMatches: map.filter(item => item.kind === 0 && TARGETS.has(item.index))
                });
                return module;
            });
        };
    }

    if (typeof wasm.compileStreaming === "function") {
        const original = wasm.compileStreaming;
        wasm.compileStreaming = function(source) {
            const prepared = Promise.resolve(source).then(async response => {
                let map = [], byteLength = null;
                try {
                    const copy = await response.clone().arrayBuffer();
                    byteLength = copy.byteLength;
                    map = parseExportSection(copy);
                } catch (error) {
                    report("wasm_bytes_error_v2", {
                        source: "compileStreaming",
                        responseUrl: response && response.url || "",
                        error: String(error)
                    });
                }
                return {response, map, byteLength, url: response && response.url || ""};
            });
            return prepared.then(({response, map, byteLength, url}) =>
                original.call(this, response).then(module => {
                    moduleMaps.set(module, map);
                    let imports = [], exports = [];
                    try { imports = WebAssembly.Module.imports(module); } catch (_) {}
                    try { exports = WebAssembly.Module.exports(module); } catch (_) {}
                    report("wasm_compiled_v2", {
                        source: "compileStreaming", responseUrl: url, byteLength,
                        moduleImports: imports, moduleExports: exports,
                        parsedExports: map.length,
                        targetMatches: map.filter(item => item.kind === 0 && TARGETS.has(item.index))
                    });
                    return module;
                })
            );
        };
    }

    report("probe_installed_v2", {
        instantiateStreaming: typeof wasm.instantiateStreaming,
        instantiate: typeof wasm.instantiate,
        compileStreaming: typeof wasm.compileStreaming,
        compile: typeof wasm.compile,
        tableHooked: WebAssembly.Table !== undefined
    });
})();
"""
                send_command("Runtime.enable")
                send_command("Runtime.addBinding", {"name": "__koTrackerReport"})
                send_command("Page.enable")
                send_command(
                    "Page.addScriptToEvaluateOnNewDocument",
                    {"source": wasm_probe_script}
                )
                self.status_changed.emit(
                    "WASM erken izleme kuruldu. Yakalama icin oyun sayfasini bir kez yenile."
                )

                send_command("Network.enable")
                send_command(
                    "Target.setAutoAttach",
                    {
                        "autoAttach": True,
                        "waitForDebuggerOnStart": False,
                        "flatten": True
                    }
                )

                session_names = {}
                session_sockets = {}
                enabled_sessions = set()
                attached_count = 0

                self.status_changed.emit(
                    "Worker otomatik takibi aktif."
                )

                while not self.stop_event.is_set():
                    try:
                        raw = ws.recv()
                        if not raw:
                            with (self.root / "capture_error.log").open("a", encoding="utf-8") as f:
                                f.write("\nWS_RECV_EMPTY: Chrome bos veri dondurdu\n")
                            break
                        message = json.loads(raw)

                    except websocket.WebSocketTimeoutException:
                        continue

                    except websocket.WebSocketConnectionClosedException as exc:
                        with (self.root / "capture_error.log").open("a", encoding="utf-8") as f:
                            f.write(f"\nWS_CONNECTION_CLOSED: {exc!r}\n")
                        break

                    method = message.get("method", "")
                    params = message.get("params", {})
                    session_id = message.get("sessionId")

                    if method == "Runtime.bindingCalled" and params.get("name") == "__koTrackerReport":
                        try:
                            probe_item = json.loads(params.get("payload", "{}"))
                            probe_path = self.root / "data" / "ko_wasm_probe.jsonl"
                            probe_path.parent.mkdir(parents=True, exist_ok=True)
                            with probe_path.open("a", encoding="utf-8") as probe_file:
                                probe_file.write(
                                    json.dumps(probe_item, ensure_ascii=False) + "\n"
                                )
                            if probe_item.get("type") == "wasm_instance":
                                matches = probe_item.get("targetMatches", [])
                                if matches:
                                    summary = ", ".join(
                                        f'{item.get("index")}={item.get("name")}'
                                        for item in matches
                                    )
                                    self.status_changed.emit(
                                        "WASM hedef fonksiyon export eslesmesi: " + summary
                                    )
                                else:
                                    self.status_changed.emit(
                                        "WASM yakalandi; hedef fonksiyonlar export tablosunda yok."
                                    )
                        except Exception as probe_exc:
                            with (self.root / "capture_error.log").open("a", encoding="utf-8") as error_file:
                                error_file.write(
                                    "\nWASM_PROBE_EVENT_ERROR: " + repr(probe_exc) + "\n"
                                )
                        continue

                    if method == "Target.attachedToTarget":
                        child_session = params.get("sessionId")
                        info = params.get("targetInfo", {})
                        target_type = info.get("type", "?")
                        target_url = info.get("url", "")
                        target_name = target_type + " " + target_url

                        if child_session:
                            session_names[child_session] = target_name
                            session_sockets[child_session] = {}

                            if child_session not in enabled_sessions:
                                send_command(
                                    "Network.enable",
                                    session_id=child_session
                                )
                                enabled_sessions.add(child_session)

                            attached_count += 1
                            self.status_changed.emit(
                                f"Worker baglandi ({attached_count}): "
                                f"{target_name}"
                            )

                        continue

                    if method == "Target.detachedFromTarget":
                        detached = params.get("sessionId")
                        session_names.pop(detached, None)
                        session_sockets.pop(detached, None)
                        enabled_sessions.discard(detached)
                        continue

                    if method == "Network.webSocketCreated":
                        request_id = params.get("requestId")
                        url = params.get("url", "")

                        if session_id:
                            sockets = session_sockets.setdefault(
                                session_id, {}
                            )
                        else:
                            sockets = session_sockets.setdefault(
                                "__page__", {}
                            )

                        sockets[request_id] = url
                        continue

                    if method not in (
                        "Network.webSocketFrameReceived",
                        "Network.webSocketFrameSent"
                    ):
                        continue

                    request_id = params.get("requestId")

                    if session_id:
                        sockets = session_sockets.get(session_id, {})
                        target_name = session_names.get(
                            session_id, "WORKER"
                        )
                    else:
                        sockets = session_sockets.setdefault(
                            "__page__", {}
                        )
                        target_name = name

                    url = sockets.get(request_id, "")

                    if "/tcp/" not in url:
                        continue

                    response_data = params.get("response", {})

                    item = {
                        "time": datetime.now().isoformat(),
                        "target": target_name,
                        "url": url,
                        "direction": (
                            "GELEN"
                            if method.endswith("Received")
                            else "GIDEN"
                        ),
                        "opcode": response_data.get("opcode"),
                        "payload": response_data.get("payloadData", "")
                    }

                    self.packet_received.emit(item)

            except Exception as exc:
                if not self.stop_event.is_set():
                    import traceback
                    error_path = self.root / "capture_error.log"
                    with error_path.open("a", encoding="utf-8") as error_file:
                        error_file.write(
                            "\n===== "
                            + datetime.now().isoformat()
                            + " =====\n"
                            + traceback.format_exc()
                            + "\n"
                        )
                    self.error_occurred.emit(
                        f"CDP yakalama hatasi: {exc}"
                    )

            finally:
                if ws is not None:
                    with self.socket_lock:
                        if ws in self.sockets:
                            self.sockets.remove(ws)
                    try:
                        ws.close()
                    except Exception:
                        pass

            if not self.stop_event.is_set():
                self.status_changed.emit(
                    "Chrome baglantisi yenileniyor..."
                )
                self.stop_event.wait(2)

        self.status_changed.emit("Paket yakalama durduruldu")

# --- control/tracker_server.py ---
class TrackerServer(QObject):
    message_received = Signal(dict)
    command_result_received = Signal(dict)

    # Kopruye yalnizca oyun sayfasi / tarayici eklentisi erisebilir.
    # Ek origin icin: KO_BRIDGE_ORIGINS="https://a.com,https://b.com"
    ALLOWED_ORIGINS = tuple(
        {"https://play.mykoretro.com", "http://play.mykoretro.com"}
        | {o.strip() for o in os.environ.get("KO_BRIDGE_ORIGINS", "").split(",") if o.strip()}
    )
    ALLOWED_HOSTS = ("127.0.0.1:8766", "localhost:8766")
    MAX_HTTP_BYTES = 4 * 1024 * 1024
    # Istege bagli: ayarlanirsa Tampermonkey tarafi X-KO-Token basligini
    # (WebSocket icin ?token=...) gondermek zorundadir.
    BRIDGE_TOKEN = os.environ.get("KO_BRIDGE_TOKEN", "")

    def _origin_allowed(self, origin):
        if not origin:
            return True
        return (
            origin in self.ALLOWED_ORIGINS
            or origin.startswith(("chrome-extension://", "moz-extension://"))
        )

    def _token_ok(self, supplied):
        if not self.BRIDGE_TOKEN:
            return True
        return hmac.compare_digest(str(supplied), self.BRIDGE_TOKEN)

    def _check_bridge_request(self, method, path, headers):
        """(izinli_mi, cors_origin, red_nedeni) dondurur."""
        host = headers.get("host", "").lower()
        if host and host not in self.ALLOWED_HOSTS:
            return False, "", f"gecersiz Host: {host}"

        origin = headers.get("origin", "")
        if origin and not self._origin_allowed(origin):
            return False, "", f"izinsiz Origin: {origin}"

        if not origin:
            # Baska bir sitenin <img>/no-cors/yonlendirme ile kuyrugu bosaltmasini engelle.
            site = headers.get("sec-fetch-site", "")
            mode = headers.get("sec-fetch-mode", "")
            if site == "cross-site" and mode in ("no-cors", "navigate"):
                return False, "", "capraz-site istek (Origin yok)"

        if method != "OPTIONS" and not self._token_ok(headers.get("x-ko-token", "")):
            return False, "", "token eksik veya yanlis"

        return True, origin, ""

    def __init__(self, parent=None):
        super().__init__(parent)

        self.enabled = False
        self.clients = []
        self.http_buffers = {}
        self._http_origin = {}
        self.http_messages = []
        self.command_queue = deque()
        self.command_results = []
        self.connected_clients = {}
        self.active_client_id = "legacy"
        self.pending_commands = {}
        self.command_timeout_seconds = 10
        self.command_timer = QTimer(self)
        self.command_timer.setInterval(1000)
        self.command_timer.timeout.connect(self._expire_commands)
        self.command_timer.start()

        self.server = QWebSocketServer(
            "KO_Tracker",
            QWebSocketServer.SslMode.NonSecureMode,
            self
        )
        self.server.newConnection.connect(self._accept_connections)
        self.started = self.server.listen(QHostAddress("127.0.0.1"), 8765)

        self.http_server = QTcpServer(self)
        self.http_server.newConnection.connect(self._accept_http_connections)
        self.http_started = self.http_server.listen(
            QHostAddress("127.0.0.1"), 8766
        )

    # WEBSOCKET

    def _accept_connections(self):
        while self.server.hasPendingConnections():
            socket = self.server.nextPendingConnection()
            query = parse_qs(socket.requestUrl().query())
            token = (query.get("token") or [""])[0]
            if not self._origin_allowed(socket.origin()) or not self._token_ok(token):
                print(f"[WS BRIDGE] Reddedildi | Origin={socket.origin()}")
                socket.close()
                socket.deleteLater()
                continue
            self.clients.append(socket)
            socket.disconnected.connect(
                lambda s=socket: self._remove_client(s)
            )
            self._send_state(socket)

    def _remove_client(self, socket):
        if socket in self.clients:
            self.clients.remove(socket)
        socket.deleteLater()

    def _send_state(self, socket):
        socket.sendTextMessage(json.dumps({
            "type": "auto_loot",
            "enabled": self.enabled
        }, ensure_ascii=False))

    def set_enabled(self, enabled):
        self.enabled = bool(enabled)
        message = json.dumps({
            "type": "auto_loot",
            "enabled": self.enabled
        }, ensure_ascii=False)

        for socket in list(self.clients):
            if socket.state() == socket.SocketState.ConnectedState:
                socket.sendTextMessage(message)

    # PYTHON -> BROWSER COMMAND QUEUE

    def set_active_client(self, client_id):
        self.active_client_id = str(client_id or "legacy")

    def register_client(self, client_id, name="", metadata=None):
        client_id = str(client_id or "").strip()
        if not client_id:
            return
        entry = self.connected_clients.get(client_id, {})
        entry.update({
            "client_id": client_id,
            "name": str(name or entry.get("name") or client_id),
            "metadata": metadata if isinstance(metadata, dict) else entry.get("metadata", {}),
            "last_seen": time.monotonic(),
        })
        self.connected_clients[client_id] = entry

    def enqueue_command(self, command_type, payload=None, client_id=None):
        target_id = str(client_id or self.active_client_id or "legacy")
        command = {
            "id": uuid.uuid4().hex,
            "client_id": target_id,
            "type": str(command_type),
            "payload": payload or {}
        }
        self.command_queue.append(command)
        return command["id"]

    # HTTP BRIDGE

    def _accept_http_connections(self):
        while self.http_server.hasPendingConnections():
            socket = self.http_server.nextPendingConnection()
            self.http_buffers[socket] = b""
            socket.readyRead.connect(lambda s=socket: self._read_http(s))
            socket.disconnected.connect(lambda s=socket: self._remove_http(s))

    def _remove_http(self, socket):
        self.http_buffers.pop(socket, None)
        self._http_origin.pop(socket, None)
        socket.deleteLater()

    def _read_http(self, socket):
        if socket not in self.http_buffers:
            return

        self.http_buffers[socket] += bytes(socket.readAll())
        data = self.http_buffers[socket]

        if len(data) > self.MAX_HTTP_BYTES:
            self._http_response(socket, 413, {"ok": False, "error": "Too large"})
            return

        if b"\r\n\r\n" not in data:
            return

        header, body = data.split(b"\r\n\r\n", 1)
        lines = header.decode("iso-8859-1", errors="replace").split("\r\n")

        if not lines:
            return

        parts = lines[0].split()
        if len(parts) < 2:
            self._http_response(socket, 400, {"ok": False, "error": "Invalid request"})
            return

        method, request_target = parts[0], parts[1]
        path, _, query_string = request_target.partition("?")
        query = parse_qs(query_string)
        headers = {}

        for line in lines[1:]:
            if ":" in line:
                key, value = line.split(":", 1)
                headers[key.strip().lower()] = value.strip()

        allowed, cors_origin, reason = self._check_bridge_request(method, path, headers)
        if not allowed:
            print(
                f"[HTTP BRIDGE] Reddedildi: {reason} | {method} {path} "
                f"| Origin={headers.get('origin', '')}"
            )
            self._http_response(socket, 403, {"ok": False, "error": "Forbidden"})
            return
        self._http_origin[socket] = cors_origin

        if method == "OPTIONS":
            self._http_response(socket, 200, {"ok": True})
            return

        if method == "GET" and path == "/health":
            self._http_response(socket, 200, {
                "ok": True,
                "service": "KO_Tracker_HTTP",
                "http_port": 8766,
                "websocket_port": 8765,
                "enabled": self.enabled
            })
            return

        if method == "GET" and path == "/messages":
            self._http_response(socket, 200, {
                "ok": True,
                "messages": self.http_messages[-50:]
            })
            return

        if method == "GET" and path == "/commands":
            try:
                client_id = str((query.get("client_id") or ["legacy"])[0] or "legacy")
                self.register_client(client_id)
                commands = [
                    command for command in self.command_queue
                    if str(command.get("client_id", "legacy")) == client_id
                ]
                selected_ids = {command["id"] for command in commands}
                self.command_queue = deque(
                    command for command in self.command_queue
                    if command["id"] not in selected_ids
                )
                now = time.monotonic()

                for command in commands:
                    self.pending_commands[command["id"]] = {
                        "command": command,
                        "sent_at": now
                    }

                self._http_response(socket, 200, {
                    "ok": True,
                    "client_id": client_id,
                    "commands": commands
                })

            except Exception as exc:
                error = f"/commands: {type(exc).__name__}: {exc}"
                print(f"[HTTP BRIDGE ERROR] {error}")
                self._http_response(socket, 500, {
                    "ok": False,
                    "error": error
                })
            return
        if method == "POST" and path == "/bridge":
            try:
                length = int(headers.get("content-length", "0"))
            except ValueError:
                length = 0

            if len(body) < length:
                return

            try:
                message = json.loads(body[:length].decode("utf-8"))
                if not isinstance(message, dict):
                    raise ValueError("JSON object required")

                client_id = str(message.get("client_id") or "legacy")
                message["client_id"] = client_id
                if message.get("type") == "client_hello":
                    self.register_client(
                        client_id,
                        message.get("name", ""),
                        message.get("metadata", {})
                    )
                else:
                    self.register_client(client_id)
                self.http_messages.append(message)
                self.http_messages = self.http_messages[-500:]

                if message.get("type") == "command_result":
                    command_id = message.get("command_id") or message.get("id")
                    if command_id:
                        pending = self.pending_commands.pop(str(command_id), None)
                        if pending:
                            expected_client = str(pending["command"].get("client_id", "legacy"))
                            if expected_client != client_id:
                                print(
                                    f"[BRIDGE] Yanlış istemciden komut sonucu reddedildi: "
                                    f"{command_id} | beklenen={expected_client} gelen={client_id}"
                                )
                                self._http_response(socket, 409, {"ok": False, "error": "client_id mismatch"})
                                return

                    self.command_results.append(message)
                    self.command_results = self.command_results[-200:]
                    self.command_result_received.emit(message)
                else:
                    self.message_received.emit(message)

                self._http_response(socket, 200, {
                    "ok": True,
                    "received": True,
                    "count": len(self.http_messages)
                })

            except Exception as exc:
                self._http_response(socket, 400, {
                    "ok": False,
                    "error": str(exc)
                })
            return

        self._http_response(socket, 404, {"ok": False, "error": "Not found"})

    def _expire_commands(self):
        now = time.monotonic()
        expired = []

        for command_id, entry in list(self.pending_commands.items()):
            elapsed = now - entry["sent_at"]
            if elapsed >= self.command_timeout_seconds:
                expired.append((command_id, entry))

        for command_id, entry in expired:
            self.pending_commands.pop(command_id, None)
            command = entry["command"]

            result = {
                "type": "command_timeout",
                "command_id": command_id,
                "command_type": command.get("type", ""),
                "client_id": command.get("client_id", "legacy"),
                "message": "Komut 10 saniye icinde yanitlanmadi."
            }
            self.command_results.append(result)
            self.command_results = self.command_results[-200:]
            self.command_result_received.emit(result)

    def _http_response(self, socket, status, payload):
        body = json.dumps(payload, ensure_ascii=False).encode("utf-8")
        reasons = {
            200: "OK",
            400: "Bad Request",
            403: "Forbidden",
            404: "Not Found",
            413: "Payload Too Large",
            500: "Internal Server Error"
        }

        # CORS: yalnizca dogrulanmis origin'e izin ver ('*' degil).
        origin = self._http_origin.pop(socket, "")
        cors_headers = ""
        if origin:
            cors_headers = (
                f"Access-Control-Allow-Origin: {origin}\r\n"
                "Vary: Origin\r\n"
                "Access-Control-Allow-Methods: GET, POST, OPTIONS\r\n"
                "Access-Control-Allow-Headers: Content-Type, X-KO-Token\r\n"
                "Access-Control-Allow-Private-Network: true\r\n"
            )

        response = (
            f"HTTP/1.1 {status} {reasons.get(status, 'OK')}\r\n"
            "Content-Type: application/json; charset=utf-8\r\n"
            f"{cors_headers}"
            "Connection: close\r\n"
            f"Content-Length: {len(body)}\r\n\r\n"
        ).encode("ascii") + body

        socket.write(response)
        socket.flush()
        socket.disconnectFromHost()

    def close(self):
        self.command_timer.stop()

        for socket in list(self.clients):
            socket.close()
        self.clients.clear()
        self.server.close()
        self.http_server.close()

        for socket in list(self.http_buffers):
            socket.close()
        self.http_buffers.clear()

# --- interface/main_window.py ---
STYLE = """
QMainWindow, QWidget {
    background: #11151c;
    color: #e5eaf2;
    font-family: Segoe UI;
}
QFrame#Sidebar {
    background: #191f29;
    border-right: 1px solid #293241;
}
QLabel#Logo {
    color: #58a6ff;
    font-size: 23px;
    font-weight: bold;
}
QLabel#Subtitle {
    color: #8995a7;
    font-size: 11px;
}
QPushButton#Nav {
    background: transparent;
    color: #aeb9c9;
    text-align: left;
    padding: 13px;
    border: none;
    border-radius: 6px;
    font-size: 13px;
}
QPushButton#Nav:hover, QPushButton#Nav:checked {
    background: #26364b;
    color: #ffffff;
}
QPushButton#Action {
    background: #245c91;
    color: white;
    padding: 9px 18px;
    border: none;
    border-radius: 5px;
    font-weight: bold;
}
QPushButton#Action:hover {
    background: #3278b8;
}
QPushButton#Stop {
    background: #8b343d;
    color: white;
    padding: 9px 18px;
    border: none;
    border-radius: 5px;
    font-weight: bold;
}
QPushButton#Stop:hover {
    background: #ad4650;
}
QPushButton:disabled {
    background: #303946;
    color: #778292;
}
QFrame#Card {
    background: #1a222e;
    border: 1px solid #2b3748;
    border-radius: 9px;
}
QLabel#CardTitle {
    color: #9aa8ba;
    font-size: 12px;
}
QLabel#CardValue {
    color: #ffffff;
    font-size: 24px;
    font-weight: bold;
}
QLabel#PageTitle {
    font-size: 23px;
    font-weight: bold;
}
QTableWidget {
    background: #171e28;
    alternate-background-color: #1c2531;
    gridline-color: #2b3748;
    border: 1px solid #2b3748;
    border-radius: 6px;
}
QHeaderView::section {
    background: #222d3b;
    color: #b9c6d8;
    padding: 9px;
    border: none;
}
"""

# --- interface/main_window.py ---

# KOF potion selection order (Find* methods reverse these source arrays).
# Automatic mode: Quest first, then ordinary HP/MP potions.
_KOF_HP_QUEST = [910012000, 910001000, 900770000, 389060000, 910002000, 900780000, 389061000, 930664000, 910003000, 900790000, 389062000, 931786000, 930665000, 910004000, 899996000, 890229000, 810272000, 810269000, 810267000, 810265000, 399014000, 389063000, 910005000, 389064000]
_KOF_HP_NORMAL = [389010000, 389011000, 389012000, 389013000, 389014000, 389015000]
_KOF_MP_QUEST = [389082000, 399020000, 899997000, 910010000, 900820000, 389081000, 910009000, 900810000, 389080000, 910008000, 900800000, 389079000, 910007000, 389078000, 910006000]
_KOF_MP_NORMAL = [389016000, 389017000, 389018000, 389019000, 389020000]
_KOF_HP_IBEX = [900486000, 814679000, 811008000, 811006000, 810247000, 810189000, 800126000, 800124000, 389071000, 389070000]
_KOF_MP_CRISIS = [900486000, 814679000, 811008000, 811006000, 900487000, 810248000, 810192000, 800127000, 800125000, 389072000]
_KOF_HP_PREMIUM = [900817000, 389390000, 389330000, 389320000, 389310000]
_KOF_MP_PREMIUM = [900818000, 389400000, 389360000, 389350000, 389340000]


class MainWindow(QMainWindow):
    def __init__(self):
        super().__init__()
        self.setWindowTitle("KO_Tracker")
        # KOF benzeri kompakt, kullanıcının yeniden boyutlandırabildiği ana pencere.
        # KOF Dispatcher ölçülerine yakın kompakt başlangıç; pencere yeniden boyutlandırılabilir.
        self.resize(595, 589)
        self.setMinimumSize(520, 500)
        self.setStyleSheet(STYLE + """
            QMainWindow { background: #e9edf2; }
            QWidget {
                background: #f4f6f8; color: #26384d;
                font-family: Segoe UI; font-size: 9pt;
            }
            QFrame#Card {
                background: #ffffff; border: 1px solid #b7c1cd;
                border-radius: 3px;
            }
            QLabel#CardTitle, QLabel#Subtitle { color: #536579; font-size: 8pt; }
            QLabel#CardValue { color: #203b5b; font-size: 18pt; font-weight: bold; }
            QLabel#PageTitle { color: #203b5b; font-size: 14pt; font-weight: bold; }
            QPushButton:disabled { background: #e2e6eb; color: #8a96a3; }
            QFrame#KofSidebar {
                background: #e4e9ef; border: 1px solid #aab6c4;
                border-radius: 2px;
            }
            QFrame#TopBar {
                background: #dce3ec; border: 1px solid #9eacbd;
                border-radius: 3px;
            }
            QLabel#Logo { color: #203b5b; font-size: 14pt; font-weight: bold; }
            QLabel#TopTitle { color: #26384d; font-size: 10pt; font-weight: bold; }
            QLabel#TopStatus { color: #40556d; font-size: 8pt; }
            QTabWidget#MainTabs::pane {
                border: 1px solid #9eacbd; background: #f4f6f8; top: -1px;
            }
            QTabBar::tab {
                background: #d9e0e8; color: #26384d; padding: 4px 5px;
                margin-right: 1px; border: 1px solid #aab6c4;
                border-bottom: none; min-width: 0; font-size: 8pt;
            }
            QTabBar::tab:selected {
                background: #f4f6f8; color: #173b63;
                border-color: #8295aa; font-weight: bold;
            }
            QTabBar::tab:hover { background: #e8edf3; color: #173b63; }
            QGroupBox {
                background: #f7f8fa; border: 1px solid #aab6c4;
                border-radius: 3px; margin-top: 10px; padding: 7px;
                color: #26384d; font-weight: bold;
            }
            QGroupBox::title { subcontrol-origin: margin; left: 8px; padding: 0 4px; }
            QPushButton {
                background: #e2e8ef; color: #20364f;
                border: 1px solid #9eacbd; border-radius: 3px;
                padding: 5px 10px;
            }
            QPushButton:hover { background: #d3dfec; border-color: #718ba8; }
            QPushButton:pressed { background: #c3d2e2; }
            QLineEdit, QComboBox, QTableWidget, QPlainTextEdit, QTextEdit {
                background: #ffffff; color: #202b38;
                border: 1px solid #aab6c4; border-radius: 2px;
                selection-background-color: #315b86;
            }
            QHeaderView::section {
                background: #dce3ec; color: #26384d;
                border: 1px solid #b7c1cd; padding: 5px;
            }
        """)

        self.capture_service = None
        self.native_live_analyzer = LiveAnalyzer()
        self.kof_skill_catalog = KofSkillCatalog(self.native_live_analyzer.skills)
        # Skillbar kaynagi: data/skills.json (tam oyun ici skill ID'leri).
        self.skill_database = SkillDatabase()
        self.kof_skillbar_store = KofSkillBarStore(
            Path(__file__).resolve().parent / "data" / "ko_tracker.sqlite3"
        )
        self.kof_target_store = KofTargetStore(
            Path(__file__).resolve().parent / "data" / "ko_tracker.sqlite3"
        )
        self.kof_automation_skill_store = KofAutomationSkillStore(
            Path(__file__).resolve().parent / "data" / "ko_tracker.sqlite3"
        )
        self.settings_profile_store = KofSettingsProfileStore(
            Path(__file__).resolve().parent / "data" / "ko_tracker.sqlite3"
        )
        self.kof_skillbar_platform = "MYKORETRO"
        self._target_allowlist_refreshing = False
        self.packet_count = 0
        self.auto_loot_enabled = False
        self.auto_loot_approach_enabled = True
        self.auto_loot_manager = AutoLootManager()
        self.client_sessions = {
            "legacy": {
                "client_id": "legacy",
                "name": "Eski köprü / varsayılan",
                "analyzer": self.native_live_analyzer,
                "loot_manager": self.auto_loot_manager,
                "auto_loot_enabled": False,
                "auto_loot_approach_enabled": True,
                "auto_loot_collected_count": 0,
            }
        }
        self.active_client_id = "legacy"
        self.tracker_server = TrackerServer(self)
        self.bridge_message_count = 0
        self.game_socket_connected = False
        self.game_socket_url = None
        self.runtime_probe_snapshot = None
        # Gönderim, açık kullanıcı onayıyla tarayıcıdaki rtenv.ko.socket adaptörüne
        # tek seferlik loot_action komutu olarak kuyruğa alınır. Sayaç senkronu garanti edilmez.
        self.tracker_server.message_received.connect(self.handle_bridge_message)
        self.tracker_server.command_result_received.connect(
            self.handle_bridge_command_result
        )
        self.auto_loot_collected_count = 0


        central = QWidget()
        self.setCentralWidget(central)
        root = QHBoxLayout(central)
        root.setContentsMargins(2, 2, 2, 2)
        root.setSpacing(3)

        self.page_widgets = {}
        self.page_titles = [
            "Genel Bakış", "Paket İzleme", "Karakter / Savaş", "Beceriler",
            "Saldırı", "Loot", "Survival", "Party", "Geliştirici"
        ]
        page_factories = [
            self.dashboard_page, self.packet_page, self.character_page,
            self.skills_page, self.automation_page, self.loot_page,
            self.survival_page, self.party_page, self.developer_page
        ]
        for page_index, factory in enumerate(page_factories):
            self.page_widgets[page_index] = factory()

        # Parti/survival secenekleri degistiginde yalnizca ayar payload'i gonderilir.
        for control_name in (
            "kof_party_allowed", "kof_party_hp_buff_skill", "kof_party_ac_skill",
            "kof_party_mind_skill", "kof_party_heal_threshold",
            "kof_party_group_threshold", "kof_party_group_count",
            "kof_party_heal_skill", "kof_party_group_heal_enabled",
            "kof_party_cure_enabled", "kof_party_cure_disease_enabled",
            "kof_party_hp_buff_enabled", "kof_party_ac_enabled",
            "kof_party_mind_enabled", "kof_party_strength_enabled",
            "kof_party_minor_enabled", "kof_party_swift_enabled",
            "kof_party_pull_enabled", "kof_party_lightning",
            "kof_party_fire", "kof_party_cold", "survival_hp_threshold",
            "survival_mp_threshold", "survival_hp_type", "survival_mp_type",
        ):
            control = getattr(self, control_name, None)
            if isinstance(control, QComboBox):
                control.currentIndexChanged.connect(self.send_auto_combat_settings)
            elif isinstance(control, QLineEdit):
                control.textChanged.connect(self.send_auto_combat_settings)
            elif isinstance(control, QCheckBox):
                control.toggled.connect(self.send_auto_combat_settings)

        # Sol kontrol/oturum paneli: KOF Dispatcher'in sol sütunu gibi.
        self.sidebar = QFrame()
        self.sidebar.setObjectName("KofSidebar")
        self.sidebar.setFixedWidth(272)
        sidebar_layout = QVBoxLayout(self.sidebar)
        sidebar_layout.setContentsMargins(5, 5, 5, 5)
        sidebar_layout.setSpacing(4)
        brand = QLabel("KO_TRACKER")
        brand.setObjectName("Logo")
        sidebar_layout.addWidget(brand)
        self.top_page_title = QLabel("Genel")
        self.top_page_title.setObjectName("TopTitle")
        sidebar_layout.addWidget(self.top_page_title)
        self.top_connection_status = QLabel("● GODOT İSTEMCİSİ BEKLENİYOR")
        self.top_connection_status.setObjectName("TopStatus")
        self.top_connection_status.setWordWrap(True)
        sidebar_layout.addWidget(self.top_connection_status)
        self.client_selector = QComboBox()
        self.client_selector.setObjectName("ClientSelector")
        self.client_selector.addItem("Eski köprü / varsayılan", "legacy")
        self.client_selector.currentIndexChanged.connect(self._on_client_selected)
        sidebar_layout.addWidget(QLabel("Aktif oyun istemcisi"))
        sidebar_layout.addWidget(self.client_selector)
        sidebar_scroll = QScrollArea()
        sidebar_scroll.setWidgetResizable(True)
        sidebar_scroll.setFrameShape(QFrame.NoFrame)
        sidebar_scroll.setHorizontalScrollBarPolicy(Qt.ScrollBarAlwaysOff)
        sidebar_scroll.setWidget(self.page_widgets[0])
        sidebar_layout.addWidget(sidebar_scroll, 1)
        root.addWidget(self.sidebar)

        # Sağ sütun: KOF'taki gibi tek katmanlı yedi ana sekme.
        self.category_tabs = QTabWidget()
        self.category_tabs.setObjectName("MainTabs")
        self.category_tabs.setDocumentMode(False)
        self.category_tabs.setMovable(False)
        self.category_tabs.setMinimumWidth(0)
        self.category_pages = {
            "Genel": [2],
            "Saldırı": [4, 3],
            "Party": [7],
            "Tedarik": [5],
            "Araçlar": [1],
            "Diğer": [6],
            "Developer": [8],
        }
        self.page_locations = {}
        self.category_indices = {}
        for category, page_indices in self.category_pages.items():
            page = QWidget()
            page_layout = QVBoxLayout(page)
            page_layout.setContentsMargins(3, 3, 3, 3)
            page_layout.setSpacing(4)
            content = QWidget()
            content_layout = QVBoxLayout(content)
            content_layout.setContentsMargins(0, 0, 0, 0)
            content_layout.setSpacing(5)
            for page_index in page_indices:
                panel = self.page_widgets[page_index]
                panel.setMinimumWidth(0)
                content_layout.addWidget(panel)
                self.page_locations[page_index] = self.category_tabs.count()
            content_layout.addStretch(1)
            scroll = QScrollArea(page)
            scroll.setWidgetResizable(True)
            scroll.setFrameShape(QFrame.NoFrame)
            scroll.setHorizontalScrollBarPolicy(Qt.ScrollBarAsNeeded)
            scroll.setWidget(content)
            page_layout.addWidget(scroll)
            self.category_indices[category] = self.category_tabs.count()
            self.category_tabs.addTab(page, category)
        self.category_tabs.currentChanged.connect(self._on_main_tab_changed)
        root.addWidget(self.category_tabs, 1)

        self.change_page(2)
        self.loot_panel_timer = QTimer(self)
        self.loot_panel_timer.setInterval(500)
        self.loot_panel_timer.timeout.connect(self.update_auto_loot_panel)
        self.loot_panel_timer.start()
        self.update_auto_loot_panel()
        QTimer.singleShot(1500, self.send_bridge_ping)
        self.kof_party_snapshot = []
        self.kof_party_snapshot_command_id = None
        self.kof_party_pending = {}
        self.kof_party_last_action = 0.0
        self.kof_party_resist_times = {}
        self.kof_party_buff_attempts = {}
        self.kof_party_skill_cooldowns = {}
        self.kof_last_class_id = 0
        self.kof_party_next_snapshot_at = 0.0
        self.survival_snapshot_command_id = None
        self.survival_next_snapshot_at = 0.0
        self.survival_pending = {}
        self.survival_last_action_at = 0.0
        self.survival_last_snapshot = {}
        self.multi_client_automation_timer = QTimer(self)
        self.multi_client_automation_timer.setInterval(500)
        self.multi_client_automation_timer.timeout.connect(self._multi_client_automation_tick)
        self.multi_client_automation_timer.start()

    _CLIENT_RUNTIME_FIELDS = (
        "kof_party_snapshot", "kof_party_snapshot_command_id",
        "kof_party_next_snapshot_at", "kof_party_pending", "kof_party_last_action",
        "kof_party_resist_times", "kof_party_buff_attempts",
        "kof_party_skill_cooldowns", "kof_last_class_id",
        "survival_snapshot_command_id", "survival_next_snapshot_at",
        "survival_pending", "survival_last_action_at", "survival_last_snapshot",
    )
    _CLIENT_CONTROL_FIELDS = (
        "kof_job_combo", "kof_party_enabled", "kof_party_allowed",
        "kof_party_heal_enabled", "kof_party_group_heal_enabled",
        "kof_party_cure_enabled", "kof_party_cure_disease_enabled",
        "kof_party_hp_buff_enabled", "kof_party_ac_enabled",
        "kof_party_mind_enabled", "kof_party_strength_enabled",
        "kof_party_minor_enabled", "kof_party_swift_enabled",
        "kof_party_pull_enabled", "kof_party_lightning",
        "kof_party_fire", "kof_party_cold",
        "kof_party_hp_buff_skill", "kof_party_ac_skill",
        "kof_party_mind_skill", "kof_party_heal_threshold",
        "kof_party_group_threshold", "kof_party_group_count",
        "kof_party_heal_skill", "survival_hp_enabled",
        "survival_mp_enabled", "survival_hp_threshold",
        "survival_mp_threshold", "survival_hp_type",
        "survival_mp_type",
    )

    def _capture_client_controls(self):
        values = {}
        for name in self._CLIENT_CONTROL_FIELDS:
            widget = getattr(self, name, None)
            if widget is None:
                continue
            if isinstance(widget, QCheckBox):
                values[name] = {"kind": "check", "value": widget.isChecked()}
            elif isinstance(widget, QComboBox):
                values[name] = {
                    "kind": "combo",
                    "data": widget.currentData(),
                    "text": widget.currentText(),
                }
            elif isinstance(widget, QLineEdit):
                values[name] = {"kind": "text", "value": widget.text()}
            elif isinstance(widget, QSpinBox):
                values[name] = {"kind": "spin", "value": widget.value()}
        return values

    def _apply_client_controls(self, values):
        if not isinstance(values, dict):
            return
        for name, state in values.items():
            widget = getattr(self, name, None)
            if widget is None or not isinstance(state, dict):
                continue
            widget.blockSignals(True)
            if state.get("kind") == "check" and isinstance(widget, QCheckBox):
                widget.setChecked(bool(state.get("value", False)))
            elif state.get("kind") == "text" and isinstance(widget, QLineEdit):
                widget.setText(str(state.get("value", "")))
            elif state.get("kind") == "combo" and isinstance(widget, QComboBox):
                data = state.get("data")
                index = widget.findData(data) if data is not None else -1
                if index < 0:
                    index = widget.findText(str(state.get("text", "")))
                if index >= 0:
                    widget.setCurrentIndex(index)
            elif state.get("kind") == "spin" and isinstance(widget, QSpinBox):
                widget.setValue(int(state.get("value", widget.value())))
            widget.blockSignals(False)

    def _save_client_runtime(self, session=None):
        session = session or self.client_sessions.get(self.active_client_id)
        if not session:
            return
        session["runtime"] = {
            name: getattr(self, name)
            for name in self._CLIENT_RUNTIME_FIELDS
            if hasattr(self, name)
        }
        session["controls"] = self._capture_client_controls()
        session["auto_loot_enabled"] = bool(self.auto_loot_enabled)
        session["auto_loot_approach_enabled"] = bool(self.auto_loot_approach_enabled)
        session["auto_loot_collected_count"] = int(self.auto_loot_collected_count)

    def _load_client_runtime(self, session):
        runtime = session.get("runtime", {})
        defaults = {
            "kof_party_snapshot": [],
            "kof_party_snapshot_command_id": None,
            "kof_party_next_snapshot_at": 0.0,
            "kof_party_pending": {},
            "kof_party_last_action": 0.0,
            "kof_party_resist_times": {},
            "kof_party_buff_attempts": {},
            "kof_party_skill_cooldowns": {},
            "kof_last_class_id": 0,
            "survival_snapshot_command_id": None,
            "survival_next_snapshot_at": 0.0,
            "survival_pending": {},
            "survival_last_action_at": 0.0,
            "survival_last_snapshot": {},
        }
        for name, default in defaults.items():
            setattr(self, name, runtime.get(name, default.copy() if isinstance(default, (dict, list)) else default))
        self._apply_client_controls(session.get("controls", {}))
        self.auto_loot_enabled = bool(session.get("auto_loot_enabled", False))
        self.auto_loot_approach_enabled = bool(session.get("auto_loot_approach_enabled", True))
        self.auto_loot_collected_count = int(session.get("auto_loot_collected_count", 0))
        self.auto_loot_manager = session.get("loot_manager", self.auto_loot_manager)

    def _multi_client_automation_tick(self):
        if not hasattr(self, "client_sessions") or not self.client_sessions:
            return
        active_id = self.active_client_id
        active_session = self.client_sessions.get(active_id)
        if active_session:
            self._save_client_runtime(active_session)
        try:
            for client_id, session in list(self.client_sessions.items()):
                if client_id == "legacy" or not session.get("registered", False):
                    continue
                connection = self.tracker_server.connected_clients.get(client_id, {})
                online = bool(connection) and (
                    time.monotonic() - float(connection.get("last_seen", 0.0)) <= 5.0
                )
                session["online"] = online
                if not online:
                    self.tracker_server.command_queue = deque(
                        command for command in self.tracker_server.command_queue
                        if str(command.get("client_id", "legacy")) != client_id
                    )
                    continue
                self.active_client_id = client_id
                self.tracker_server.set_active_client(client_id)
                self.native_live_analyzer = session["analyzer"]
                self._load_client_runtime(session)
                self._save_client_runtime(session)
        finally:
            self.active_client_id = active_id
            self.tracker_server.set_active_client(active_id)
            if active_session:
                self.native_live_analyzer = active_session["analyzer"]
                self._load_client_runtime(active_session)

    def _on_client_selected(self, index):
        if index < 0:
            return
        client_id = str(self.client_selector.itemData(index) or "legacy")
        self._activate_client(client_id)

    def _activate_client(self, client_id):
        client_id = str(client_id or "legacy")
        session = self.client_sessions.get(client_id)
        if not session:
            return
        previous_session = self.client_sessions.get(self.active_client_id)
        if previous_session and self.active_client_id != client_id:
            self._save_client_runtime(previous_session)
        self.active_client_id = client_id
        self.tracker_server.set_active_client(client_id)
        self.native_live_analyzer = session["analyzer"]
        self._load_client_runtime(session)
        self.auto_loot_manager = session["loot_manager"]
        self.auto_loot_enabled = bool(session.get("auto_loot_enabled", False))
        self.auto_loot_approach_enabled = bool(session.get("auto_loot_approach_enabled", True))
        self.auto_loot_collected_count = int(session.get("auto_loot_collected_count", 0))
        if hasattr(self, "top_connection_status"):
            self.top_connection_status.setText(
                "● AKTİF İSTEMCİ: " + str(session.get("name", client_id))
                + " | " + client_id[:8]
            )
        self._update_live_game_state_display(client_id)
        character = self.native_live_analyzer.state.character or {}
        class_prefix = str(int(character.get("class", 0) or 0))
        job_by_prefix = {
            "101": "Warrior", "105": "Warrior", "106": "Warrior",
            "201": "Warrior", "205": "Warrior", "206": "Warrior",
            "102": "Rogue", "107": "Rogue", "108": "Rogue",
            "202": "Rogue", "207": "Rogue", "208": "Rogue",
            "103": "Mage", "109": "Mage", "110": "Mage",
            "203": "Mage", "209": "Mage", "210": "Mage",
            "104": "Priest", "111": "Priest", "112": "Priest",
            "204": "Priest", "211": "Priest", "212": "Priest",
        }
        detected_job = job_by_prefix.get(class_prefix)
        if detected_job and hasattr(self, "kof_job_combo"):
            self.kof_job_combo.setCurrentText(detected_job)
        self.kof_skill_catalog.tracker_skills = self.native_live_analyzer.skills
        if hasattr(self, "kof_job_combo") and detected_job:
            self.kof_job_combo.blockSignals(True)
            self.kof_job_combo.setCurrentText(detected_job)
            self.kof_job_combo.blockSignals(False)
        if hasattr(self, "kof_tracker_id_combo"):
            self.refresh_kof_tracker_ids()
        if hasattr(self, "kof_skillbar_combo"):
            self.refresh_kof_skillbar()
        if hasattr(self, "kof_attack_skill_list"):
            self.refresh_kof_automation_skill_lists()
        if hasattr(self, "target_allowlist"):
            self.refresh_target_allowlist()
        settings = session.get("automation_settings")
        if not isinstance(settings, dict):
            settings = {
                "enabled": False,
                "r_attack": False,
                "follow_leader": False,
                "stay_in_place": False,
                "mode": "pve",
                "attack_distance": 50,
                "target_names": [],
                "attack_skills": [],
                "timed_skills": [],
                "timed_skills_enabled": False,
                "attack_skill_interval_ms": 800,
                "area_enabled": False,
                "area_x": 0.0,
                "area_z": 0.0,
            }
            session["automation_settings"] = dict(settings)
        settings.setdefault("follow_leader", False)
        party_settings, survival_settings = self._current_native_support_settings()
        settings["party_settings"] = party_settings
        settings["survival_settings"] = survival_settings
        self._apply_client_automation_settings(settings)
        self.tracker_server.enqueue_command(
            "automation_settings", settings, client_id=client_id
        )
        if hasattr(self, "auto_loot_checkbox"):
            self.auto_loot_checkbox.blockSignals(True)
            self.auto_loot_checkbox.setChecked(self.auto_loot_enabled)
            self.auto_loot_checkbox.blockSignals(False)
            self.auto_loot_approach_checkbox.blockSignals(True)
            self.auto_loot_approach_checkbox.setChecked(self.auto_loot_approach_enabled)
            self.auto_loot_approach_checkbox.blockSignals(False)
        if hasattr(self, "update_auto_loot_panel"):
            self.update_auto_loot_panel()

    def _apply_client_automation_settings(self, settings):
        controls = {
            "enabled": getattr(self, "auto_combat_checkbox", None),
            "r_attack": getattr(self, "r_attack_checkbox", None),
            "follow_leader": getattr(self, "follow_leader_checkbox", None),
            "stay_in_place": getattr(self, "stay_in_place_checkbox", None),
            "timed_skills_enabled": getattr(self, "kof_timed_skills_enabled", None),
            "area_enabled": getattr(self, "area_anchor_enabled", None),
        }
        for key, widget in controls.items():
            if widget is None or key not in settings:
                continue
            widget.blockSignals(True)
            widget.setChecked(bool(settings[key]))
            widget.blockSignals(False)
        numeric = {
            "attack_distance": getattr(self, "attack_distance_spin", None),
            "attack_skill_interval_ms": getattr(self, "attack_skill_interval_spin", None),
            "area_x": getattr(self, "area_anchor_x", None),
            "area_z": getattr(self, "area_anchor_z", None),
        }
        for key, widget in numeric.items():
            if widget is None or key not in settings:
                continue
            widget.blockSignals(True)
            widget.setValue(type(widget.value())(settings[key]))
            widget.blockSignals(False)
        mode_widget = getattr(self, "auto_combat_mode", None)
        if mode_widget is not None and "mode" in settings:
            mode_widget.blockSignals(True)
            index = mode_widget.findData(str(settings["mode"]))
            if index >= 0:
                mode_widget.setCurrentIndex(index)
            mode_widget.blockSignals(False)

    def _register_game_client(self, message):
        client_id = str(message.get("client_id") or "").strip()
        if not client_id:
            return
        session = self.client_sessions.get(client_id)
        if session is None:
            session = {
                "client_id": client_id,
                "name": str(message.get("name") or client_id),
                "analyzer": LiveAnalyzer(),
                "loot_manager": AutoLootManager(),
                "auto_loot_enabled": False,
                "auto_loot_approach_enabled": True,
                "auto_loot_collected_count": 0,
                "registered": True,
                "controls": {
                    "kof_job_combo": {"kind": "combo", "data": None, "text": "Rogue"},
                    "kof_party_enabled": {"kind": "check", "value": False},
                    "kof_party_allowed": {"kind": "text", "value": ""},
                    "kof_party_heal_enabled": {"kind": "check", "value": False},
                    "kof_party_group_heal_enabled": {"kind": "check", "value": False},
                    "kof_party_cure_enabled": {"kind": "check", "value": False},
                    "kof_party_cure_disease_enabled": {"kind": "check", "value": False},
                    "kof_party_hp_buff_enabled": {"kind": "check", "value": False},
                    "kof_party_ac_enabled": {"kind": "check", "value": False},
                    "kof_party_mind_enabled": {"kind": "check", "value": False},
                    "kof_party_strength_enabled": {"kind": "check", "value": False},
                    "kof_party_minor_enabled": {"kind": "check", "value": False},
                    "kof_party_swift_enabled": {"kind": "check", "value": False},
                    "kof_party_pull_enabled": {"kind": "check", "value": False},
                    "kof_party_lightning": {"kind": "check", "value": False},
                    "kof_party_fire": {"kind": "check", "value": False},
                    "kof_party_cold": {"kind": "check", "value": False},
                    "kof_party_hp_buff_skill": {"kind": "combo", "data": "auto", "text": "Otomatik (skill puanına göre)"},
                    "kof_party_ac_skill": {"kind": "combo", "data": "auto", "text": "Otomatik (skill puanına göre)"},
                    "kof_party_mind_skill": {"kind": "combo", "data": "auto", "text": "Otomatik (skill puanına göre)"},
                    "kof_party_heal_threshold": {"kind": "combo", "data": None, "text": "70"},
                    "kof_party_group_threshold": {"kind": "combo", "data": None, "text": "60"},
                    "kof_party_group_count": {"kind": "combo", "data": None, "text": "3"},
                    "kof_party_heal_skill": {"kind": "combo", "data": "Complete Healing", "text": "Complete Healing (varsayilan)"},
                    "survival_hp_enabled": {"kind": "check", "value": False},
                    "survival_mp_enabled": {"kind": "check", "value": False},
                    "survival_hp_threshold": {"kind": "combo", "data": None, "text": "75"},
                    "survival_mp_threshold": {"kind": "combo", "data": None, "text": "25"},
                    "survival_hp_type": {"kind": "combo", "data": None, "text": "Otomatik"},
                    "survival_mp_type": {"kind": "combo", "data": None, "text": "Otomatik"},
                },
            }
            self.client_sessions[client_id] = session
        else:
            session["name"] = str(message.get("name") or session.get("name") or client_id)
        index = self.client_selector.findData(client_id)
        if index < 0:
            self.client_selector.addItem(
                str(session.get("name", client_id)) + " [" + client_id[:8] + "]",
                client_id
            )
            index = self.client_selector.findData(client_id)
        else:
            self.client_selector.setItemText(
                index, str(session.get("name", client_id)) + " [" + client_id[:8] + "]"
            )
        if self.active_client_id == "legacy":
            self.client_selector.setCurrentIndex(index)
            if self.active_client_id != client_id:
                self._activate_client(client_id)

    def change_page(self, index):
        if index not in self.page_locations:
            return
        tab_index = self.page_locations[index]
        if self.category_tabs.currentIndex() != tab_index:
            self.category_tabs.setCurrentIndex(tab_index)
        self._set_active_page_title(index)

    def _set_active_page_title(self, index):
        if 0 <= index < len(self.page_titles):
            self.top_page_title.setText(self.page_titles[index])

    def _on_main_tab_changed(self, tab_index):
        if tab_index < 0:
            return
        category = self.category_tabs.tabText(tab_index)
        page_indices = self.category_pages.get(category, [])
        if page_indices:
            self._set_active_page_title(page_indices[0])

    def page_container(self, title, description):
        page = QWidget()
        layout = QVBoxLayout(page)
        layout.setContentsMargins(0, 0, 0, 0)
        layout.setSpacing(18)

        heading = QLabel(title)
        heading.setObjectName("PageTitle")
        layout.addWidget(heading)

        desc = QLabel(description)
        desc.setStyleSheet("color:#8995a7;")
        layout.addWidget(desc)
        return page, layout

    def make_card(self, title, value, detail):
        card = QFrame()
        card.setObjectName("Card")
        layout = QVBoxLayout(card)
        layout.setContentsMargins(17, 15, 17, 15)

        name = QLabel(title)
        name.setObjectName("CardTitle")
        number = QLabel(value)
        number.setObjectName("CardValue")
        info = QLabel(detail)
        info.setObjectName("Subtitle")

        layout.addWidget(name)
        layout.addSpacing(8)
        layout.addWidget(number)
        layout.addSpacing(5)
        layout.addWidget(info)
        return card

    def dashboard_page(self):
        page, layout = self.page_container(
            "Genel Bakış",
            "Godot istemcisinin oyun içi canlı değişkenleri."
        )

        def live_card(title, initial):
            card = QFrame()
            card.setObjectName("Card")
            box = QVBoxLayout(card)
            box.setContentsMargins(17, 15, 17, 15)
            caption = QLabel(title)
            caption.setObjectName("CardTitle")
            value = QLabel(initial)
            value.setObjectName("CardValue")
            value.setWordWrap(True)
            box.addWidget(caption)
            box.addSpacing(6)
            box.addWidget(value)
            layout.addWidget(card)
            return value

        self.dashboard_connection_value = live_card("BAĞLANTI", "Oyun istemcisi bekleniyor")
        self.dashboard_character_value = live_card("KARAKTER", "—")
        self.dashboard_vitals_value = live_card("HP / MP", "—")
        self.dashboard_position_value = live_card("KONUM", "—")
        self.dashboard_update_value = live_card("CANLI VERİ", "Henüz veri alınmadı")

        layout.addStretch()
        return page

    def _update_live_game_state_display(self, client_id=None):
        client_id = str(client_id or self.active_client_id or "legacy")
        session = self.client_sessions.get(client_id, {})
        state = session.get("live_game_state", {}) if isinstance(session, dict) else {}
        if not isinstance(state, dict):
            state = {}

        character = state.get("character", {})
        survival = state.get("survival", {})
        position = state.get("position", {})
        world = state.get("world", {})
        if not isinstance(character, dict):
            character = {}
        if not isinstance(survival, dict):
            survival = {}
        if not isinstance(position, dict):
            position = {}
        if not isinstance(world, dict):
            world = {}

        connected = bool(world.get("in_world", False)) and not bool(world.get("dead", False))
        name = str(character.get("name") or session.get("name") or client_id)
        level = character.get("level", "?")
        hp_text = "—"
        mp_text = "—"
        if survival.get("valid"):
            hp_text = f'{survival.get("hp", "?")} / {survival.get("max_hp", "?")}'
            mp_text = f'{survival.get("mp", "?")} / {survival.get("max_mp", "?")}'
        pos_text = "—"
        if position.get("valid", False):
            try:
                pos_text = f'X: {float(position.get("x", 0.0)):.2f} | Z: {float(position.get("z", 0.0)):.2f}'
            except (TypeError, ValueError):
                pos_text = "Konum verisi geçersiz"

        if hasattr(self, "dashboard_connection_value"):
            self.dashboard_connection_value.setText("OYUN İÇİNDE" if connected else "Bağlı / oyun dışında")
            self.dashboard_character_value.setText(f"{name} | Seviye {level}")
            self.dashboard_vitals_value.setText(f"HP {hp_text}    MP {mp_text}")
            self.dashboard_position_value.setText(pos_text)
            received = session.get("live_game_state_received_at", "—")
            count = int(session.get("live_game_state_count", 0) or 0)
            self.dashboard_update_value.setText(f"Son güncelleme: {received} | Mesaj: {count}")

        if client_id == self.active_client_id and hasattr(self, "hp_value"):
            if survival.get("valid"):
                self.hp_value.setText(hp_text)
                self.mp_value.setText(mp_text)
                self.hp_detail.setText("Godot oyun belleği")
                self.mp_detail.setText("Godot oyun belleği")
            if character:
                self.character_info.setText(
                    f"Karakter: {name} | Seviye: {level} | Sınıf: {character.get('class', '?')}\\n"
                    f"Konum: {pos_text}"
                )

    def packet_page(self):
        page, layout = self.page_container(
            "Paket İzleme",
            "Chrome üzerinden gelen ve giden oyun paketlerini canlı izle."
        )

        controls = QHBoxLayout()

        self.start_button = QPushButton("▶  YAKALAMAYI BAŞLAT")
        self.start_button.setObjectName("Action")
        self.start_button.clicked.connect(self.start_capture)

        self.stop_button = QPushButton("■  DURDUR")
        self.stop_button.setObjectName("Stop")
        self.stop_button.setEnabled(False)
        self.stop_button.clicked.connect(self.stop_capture)

        self.capture_status = QLabel("Hazır - Yakalama başlatılmadı")
        self.capture_status.setStyleSheet("color:#aebbd0;")

        controls.addWidget(self.start_button)
        controls.addWidget(self.stop_button)
        controls.addSpacing(12)
        controls.addWidget(self.capture_status, 1)
        layout.addLayout(controls)

        self.packet_table = QTableWidget(0, 5)
        self.packet_table.setHorizontalHeaderLabels([
            "Zaman", "Yön", "Opcode", "Uzunluk", "Paket İçeriği"
        ])
        self.packet_table.horizontalHeader().setSectionResizeMode(
            QHeaderView.ResizeMode.Stretch
        )
        self.packet_table.setAlternatingRowColors(True)
        self.packet_table.setEditTriggers(
            QTableWidget.EditTrigger.NoEditTriggers
        )
        self.packet_table.setSelectionBehavior(
            QTableWidget.SelectionBehavior.SelectRows
        )
        self.packet_table.verticalHeader().setVisible(False)
        layout.addWidget(self.packet_table)

        self.packet_total = QLabel("Toplam yakalanan paket: 0")
        self.packet_total.setStyleSheet("color:#8995a7;")
        layout.addWidget(self.packet_total)

        return page

    def start_capture(self):
        if self.capture_service is not None:
            if self.capture_service.isRunning():
                return

        self.packet_count = 0
        self.packet_table.setRowCount(0)
        self.packet_total.setText("Toplam yakalanan paket: 0")

        self.live_analyzer = LiveAnalyzer()

        self.start_button.setEnabled(False)
        self.stop_button.setEnabled(True)
        self.capture_status.setText("Başlatılıyor...")

        self.capture_service = CaptureService(self)
        self.capture_service.packet_received.connect(self.add_packet)
        self.capture_service.status_changed.connect(self.set_capture_status)
        self.capture_service.error_occurred.connect(self.show_capture_error)
        self.capture_service.finished.connect(self.capture_finished)
        self.capture_service.start()

    def stop_capture(self):
        if self.capture_service is not None:
            self.stop_button.setEnabled(False)
            self.capture_status.setText("Durduruluyor...")
            self.capture_service.stop()

    def set_capture_status(self, message):
        self.capture_status.setText(message)

    def show_capture_error(self, message):
        self.capture_status.setText("Hata: " + message)

    def capture_finished(self):
        self.start_button.setEnabled(True)
        self.stop_button.setEnabled(False)
        if self.capture_status.text() != "Bağlantı kurulamadı":
            self.capture_status.setText("Yakalama durduruldu")

    def add_packet(self, item, display=True):
        self.packet_count += 1

        payload = str(item.get("payload", ""))
        if display:
            preview = payload.replace("\\n", " ")[:180]
            values = [
                item.get("time", ""),
                item.get("direction", ""),
                str(item.get("opcode", "")),
                str(len(payload)),
                preview
            ]

            row = self.packet_table.rowCount()
            self.packet_table.insertRow(row)

            for column, value in enumerate(values):
                cell = QTableWidgetItem(str(value))
                if column == 1:
                    color = (
                        QColor("#68b98a")
                        if value == "GELEN"
                        else QColor("#e0ae62")
                    )
                    cell.setForeground(color)
                if column == 4:
                    cell.setToolTip(payload)
                self.packet_table.setItem(row, column, cell)

            if self.packet_table.rowCount() > 1000:
                self.packet_table.removeRow(0)

            self.packet_table.scrollToBottom()
            self.packet_total.setText(
                f"Toplam yakalanan paket: {self.packet_count}"
            )

        if self.live_analyzer is not None:
            result = self.live_analyzer.process(item)
            self.update_character_display(result)

            if any(
                isinstance(e, dict) and e.get("type") == "key_received"
                for e in result.get("events", [])
            ):
                # Yeni oturum: eski giden sayac/dis baslik artik gecersiz.
                self._outgoing_transport_header = None
                self._outgoing_packet_counter = None
                self._outgoing_transport_seen_at = None
                self._frame_selftest_count = 0
                print("[SESSION] Yeni oturum anahtari alindi; giden takip sifirlandi.")

            decoded = result.get("decoded_packets", [])
            events = result.get("events", [])
            errors = result.get("errors", [])

    

    def add_native_telemetry_record(self, record, client_id="legacy"):
        """Analyze payload in its owning game-client session; never mix character state."""
        if not isinstance(record, dict):
            return

        direction = record.get("direction")
        payload_b64 = record.get("payload_base64", "")
        if direction not in ("GELEN", "GIDEN") or not isinstance(payload_b64, str):
            return

        try:
            payload = base64.b64decode(payload_b64, validate=True)
        except (ValueError, TypeError) as exc:
            print("[NATIVE TELEMETRY] Base64 hatası:", exc)
            return

        if not payload or len(payload) > 65536:
            print("[NATIVE TELEMETRY] Boş veya 64 KiB üzeri payload atlandı.")
            return

        session = self.client_sessions.get(str(client_id))
        if session is None:
            self._register_game_client({"client_id": str(client_id)})
            session = self.client_sessions.get(str(client_id))
        analyzer = session["analyzer"]
        result = analyzer.process_native_payload(payload, direction)
        skill_count = len(analyzer.skills)
        if session.get("skill_count") != skill_count:
            session["skill_count"] = skill_count
            if str(client_id) == self.active_client_id and hasattr(self, "kof_tracker_id_combo"):
                self.kof_skill_catalog.tracker_skills = analyzer.skills
                self.refresh_kof_tracker_ids()
        character = result.get("character") or {}
        if character.get("name"):
            session["name"] = str(character["name"])
            selector_index = self.client_selector.findData(str(client_id))
            if selector_index >= 0:
                self.client_selector.setItemText(
                    selector_index,
                    str(character["name"]) + " [" + str(client_id)[:8] + "]"
                )
        if str(client_id) == self.active_client_id:
            self.native_live_analyzer = analyzer
            self.auto_loot_manager = session["loot_manager"]
            self.auto_loot_enabled = bool(session.get("auto_loot_enabled", False))
            self.auto_loot_approach_enabled = bool(session.get("auto_loot_approach_enabled", True))
            self.auto_loot_collected_count = int(session.get("auto_loot_collected_count", 0))
            self.update_native_display(result)
        else:
            loot_manager = session["loot_manager"]
            loot_manager.process_events(result.get("events", []))
            self.dispatch_auto_loot_action(str(client_id))
        if result.get("character"):
            character = result.get("character") or {}
            class_id = int(character.get("class", 0) or 0)
            if class_id > 0:
                session["kof_last_class_id"] = class_id
            if (str(client_id) == self.active_client_id
                    and class_id > 0 and class_id != self.kof_last_class_id):
                self.kof_last_class_id = class_id
                class_prefix = str(class_id)
                job_by_prefix = {
                    "101": "Warrior", "105": "Warrior", "106": "Warrior",
                    "201": "Warrior", "205": "Warrior", "206": "Warrior",
                    "102": "Rogue", "107": "Rogue", "108": "Rogue",
                    "202": "Rogue", "207": "Rogue", "208": "Rogue",
                    "103": "Mage", "109": "Mage", "110": "Mage",
                    "203": "Mage", "209": "Mage", "210": "Mage",
                    "104": "Priest", "111": "Priest", "112": "Priest",
                    "204": "Priest", "211": "Priest", "212": "Priest",
                }
                detected_job = job_by_prefix.get(class_prefix)
                if detected_job:
                    if str(client_id) == self.active_client_id:
                        self.kof_job_combo.setCurrentText(detected_job)
                        self.refresh_kof_tracker_ids()
                    else:
                        session.setdefault("controls", {})["kof_job_combo"] = {
                            "kind": "combo", "data": None, "text": detected_job
                        }
        # Ham paketler diske yazılmaz ve her paket için UI tablosu/console güncellenmez.
        # Analyzer olayları (loot, skill vb.) canlı işlenmeye devam eder.

    def update_native_display(self, result):
        """Render native analyzer state without invoking automation or game actions."""
        if not isinstance(result, dict):
            return

        character = result.get("character")
        target = result.get("target")

        if character and hasattr(self, "hp_value"):
            hp = character.get("hp", "?")
            max_hp = character.get("max_hp", "?")
            mp = character.get("mp", "?")
            max_mp = character.get("max_mp", "?")
            exp = character.get("exp", "?")
            max_exp = character.get("max_exp", "?")

            self.hp_value.setText(f"{hp} / {max_hp}")
            self.mp_value.setText(f"{mp} / {max_mp}")
            self.exp_value.setText(str(exp))
            self.hp_detail.setText("Can puanı (native)")
            self.mp_detail.setText("Mana puanı (native)")
            self.exp_detail.setText(f"Maksimum: {max_exp}")

            name = character.get("name", "Bilinmiyor")
            level = character.get("level", "?")
            gold = character.get("gold", "?")
            x = character.get("x", "?")
            y = character.get("y", "?")
            z = character.get("z", "?")
            self.character_info.setText(
                f"Karakter: {name} | Seviye: {level} | Gold: {gold}\n"
                f"Konum: X: {x} | Y: {y} | Z: {z}"
            )

        if target and hasattr(self, "target_value"):
            hp = target.get("hp", "?")
            maximum = target.get("max_hp", "?")
            damage = target.get("damage", 0)
            self.target_value.setText(f"{hp} / {maximum}")
            self.target_detail.setText(f"Toplam hasar: {damage} (native)")

            summary = self.native_live_analyzer.combat_tracker.get_summary(
                target.get("id")
            )
            self.combat_info.setText(
                f"HEDEF ID: {target.get('id', '?')}\n"
                f"Hedef HP: {hp} / {maximum}\n"
                f"Bu hedefe toplam hasar: {summary['total_damage']}\n"
                f"Vuruş sayısı: {summary['hit_count']} (native)"
            )

        # Native Godot paketlerinden çıkan loot olayları da ortak
        # AutoLootManager'a verilir. Eylem yalnızca tracker_bridge üzerinden
        # Godot istemcisinin mevcut loot fonksiyonlarına devredilir.
        events = result.get("events", [])
        self.auto_loot_manager.process_events(events)
        self.dispatch_auto_loot_action()

        for event in events:
            if not isinstance(event, dict):
                continue
            if event.get("type") == "item_get_result":
                try:
                    if int(event.get("result", 0)) in (1, 2, 3, 4, 5):
                        self.auto_loot_collected_count += 1
                except (TypeError, ValueError):
                    pass

            if event.get("type", "").startswith(
                ("loot_", "bundle_", "item_get_")
            ):
                self.add_loot_event(event)

        active_session = self.client_sessions.get(self.active_client_id)
        if active_session is not None:
            active_session["auto_loot_collected_count"] = self.auto_loot_collected_count

        if events and hasattr(self, "capture_status"):
            self.capture_status.setText(
                f"Native paket çözümlendi: {len(result['events'])} olay"
            )

    def character_page(self):
        page, layout = self.page_container(
            "Karakter ve Savaş",
            "Canlı yakalanan oyun paketlerinden çözümlenen karakter ve hedef bilgileri."
        )

        cards = QHBoxLayout()
        cards.setSpacing(14)

        def live_card(title):
            card = QFrame()
            card.setObjectName("Card")
            box = QVBoxLayout(card)
            box.setContentsMargins(17, 15, 17, 15)

            name = QLabel(title)
            name.setObjectName("CardTitle")
            value = QLabel("?")
            value.setObjectName("CardValue")
            detail = QLabel("Veri bekleniyor")
            detail.setObjectName("Subtitle")

            box.addWidget(name)
            box.addSpacing(8)
            box.addWidget(value)
            box.addSpacing(5)
            box.addWidget(detail)

            cards.addWidget(card)
            return value, detail

        self.hp_value, self.hp_detail = live_card("KARAKTER HP")
        self.mp_value, self.mp_detail = live_card("KARAKTER MP")
        self.exp_value, self.exp_detail = live_card("EXP")
        self.target_value, self.target_detail = live_card("HEDEF HP")

        layout.addLayout(cards)

        self.character_info = QLabel("Karakter bilgisi bekleniyor.")
        self.character_info.setObjectName("Card")
        self.character_info.setStyleSheet(
            "background:#1a222e; padding:16px; color:#c5d0df;"
        )
        self.character_info.setWordWrap(True)
        layout.addWidget(self.character_info)

        self.combat_info = QLabel("Henüz hedef veya hasar verisi yok.")
        self.combat_info.setObjectName("Card")
        self.combat_info.setStyleSheet(
            "background:#1a222e; padding:16px; color:#c5d0df;"
        )
        self.combat_info.setWordWrap(True)
        layout.addWidget(self.combat_info)

        loot_panel = QFrame()
        loot_panel.setObjectName("Card")
        loot_grid = QGridLayout(loot_panel)
        loot_grid.setContentsMargins(16, 12, 16, 12)
        loot_grid.setHorizontalSpacing(24)
        loot_grid.setVerticalSpacing(10)

        self._loot_panel_labels = {}

        def loot_metric(title, initial, row, column):
            cell = QVBoxLayout()
            caption = QLabel(title)
            caption.setObjectName("CardTitle")
            value = QLabel(initial)
            value.setStyleSheet(
                "color:#ffffff;font-size:16px;font-weight:bold;"
            )
            cell.addWidget(caption)
            cell.addWidget(value)
            loot_grid.addLayout(cell, row, column)
            self._loot_panel_labels[title] = value

        loot_metric("Otomatik Loot", "Kapalı", 0, 0)
        loot_metric("Aktif sandık", "-", 0, 1)
        loot_metric("Kuyruktaki sandık", "0", 1, 0)
        loot_metric("Bekleyen işlem", "Yok", 1, 1)
        loot_metric("Toplanan eşya", "0", 2, 0)
        loot_metric("Tamamlanan sandık", "0", 2, 1)

        loot_metric("Yöneticiye gelen olay", "0", 3, 0)
        loot_metric("Kutu durumları", "Yok", 3, 1)
        layout.addWidget(loot_panel)

        loot_title = QLabel("YER EŞYALARI / LOOT TAKİBİ")
        loot_title.setObjectName("CardTitle")
        layout.addWidget(loot_title)

        self.loot_table = QTableWidget(0, 5)
        self.loot_table.setHorizontalHeaderLabels([
            "Zaman", "İşlem", "Sandık ID", "Eşya ID", "Miktar / Detay"
        ])
        self.loot_table.setEditTriggers(QTableWidget.NoEditTriggers)
        self.loot_table.setSelectionBehavior(QTableWidget.SelectRows)
        self.loot_table.setSelectionMode(QTableWidget.SingleSelection)
        self.loot_table.verticalHeader().setVisible(False)
        self.loot_table.horizontalHeader().setSectionResizeMode(
            QHeaderView.ResizeToContents
        )
        self.loot_table.horizontalHeader().setStretchLastSection(True)
        self.loot_table.setMinimumHeight(190)
        self.loot_table.setMaximumHeight(260)
        layout.addWidget(self.loot_table)

        layout.addStretch()
        return page

    def update_character_display(self, result):
        if not hasattr(self, "hp_value"):
            return

        character = result.get("character")
        target = result.get("target")

        if character:
            hp = character.get("hp", "?")
            max_hp = character.get("max_hp", "?")
            mp = character.get("mp", "?")
            max_mp = character.get("max_mp", "?")
            exp = character.get("exp", "?")
            max_exp = character.get("max_exp", "?")

            self.hp_value.setText(f"{hp} / {max_hp}")
            self.mp_value.setText(f"{mp} / {max_mp}")
            self.exp_value.setText(str(exp))

            self.hp_detail.setText("Can puanı")
            self.mp_detail.setText("Mana puanı")
            self.exp_detail.setText(f"Maksimum: {max_exp}")

            name = character.get("name", "Bilinmiyor")
            level = character.get("level", "?")
            gold = character.get("gold", "?")
            x = character.get("x", "?")
            y = character.get("y", "?")
            z = character.get("z", "?")

            self.character_info.setText(
                f"Karakter: {name} | Seviye: {level} | Gold: {gold}\n"
                f"Konum: X: {x} | Y: {y} | Z: {z}"
            )

        if target:
            hp = target.get("hp", "?")
            maximum = target.get("max_hp", "?")
            damage = target.get("damage", 0)

            self.target_value.setText(f"{hp} / {maximum}")
            self.target_detail.setText(f"Toplam hasar: {damage}")

            summary = self.live_analyzer.combat_tracker.get_summary(
                target.get("id")
            )

            self.combat_info.setText(
                f"HEDEF ID: {target.get('id', '?')}\n"
                f"Hedef HP: {hp} / {maximum}\n"
                f"Bu hedefe toplam hasar: {summary['total_damage']}\n"
                f"Vuruş sayısı: {summary['hit_count']}"
            )

        events = result.get("events", [])
        self.auto_loot_manager.process_events(events)
        self.dispatch_auto_loot_action()

        for event in events:
            if not isinstance(event, dict):
                continue
            if event.get("type") == "item_get_result":
                try:
                    if int(event.get("result", 0)) in (1, 2, 5):
                        self.auto_loot_collected_count += 1
                except (TypeError, ValueError):
                    pass

        for event in events:
            if isinstance(event, dict) and event.get("type", "").startswith(
                ("loot_", "bundle_", "item_get_")
            ):
                self.add_loot_event(event)

        if events and not character and not target:
            self.capture_status.setText(
                f"Paket çözümlendi: {len(events)} olay"
            )



    def update_auto_loot_panel(self):
        labels = getattr(self, "_loot_panel_labels", None)
        if not labels:
            return

        snapshot = self.auto_loot_manager.snapshot()
        active_id = snapshot.get("active_bundle_id")
        pending = snapshot.get("pending_action") or {}

        if pending.get("type") == "open_bundle":
            pending_text = f"Sandık açma: {pending.get('bundle_id')}"
        elif pending.get("type") == "get_item":
            pending_text = (
                f"Eşya alma: {pending.get('item_id')} "
                f"(Slot: {pending.get('slot')})"
            )
        else:
            pending_text = "Yok"

        completed = sum(
            1 for state in snapshot.get("states", {}).values()
            if state.get("state") == "completed"
        )

        state_counts = {}
        for state in snapshot.get("states", {}).values():
            name = state.get("state", "unknown")
            state_counts[name] = state_counts.get(name, 0) + 1

        states_text = " | ".join(
            f"{name}: {count}" for name, count in sorted(state_counts.items())
        ) or "Yok"

        values = {
            "Yöneticiye gelen olay": str(snapshot.get("events_seen", 0)),
            "Kutu durumları": states_text,
            "Otomatik Loot": "Açık" if snapshot.get("enabled") else "Kapalı",
            "Aktif sandık": str(active_id) if active_id is not None else "-",
            "Kuyruktaki sandık": str(snapshot.get("queued", 0)),
            "Bekleyen işlem": pending_text,
            "Toplanan eşya": str(self.auto_loot_collected_count),
            "Tamamlanan sandık": str(completed),
        }

        for key, value in values.items():
            label = labels.get(key)
            if label:
                label.setText(value)

    def add_loot_event(self, event):
        if not hasattr(self, "loot_table"):
            return

        event_type = event.get("type", "")
        bundle_id = event.get("bundle_id", "")
        item_id = ""
        detail = ""
        action = ""

        if event_type == "loot_drop":
            action = "Sandık düştü"
            detail = f"Yaratık ID: {event.get('mob_id', '?')}"

        elif event_type == "bundle_open_request":
            action = "Sandık açılıyor"

        elif event_type == "bundle_contents":
            slots = event.get("slots", [])
            added = False

            for slot in slots:
                slot_item = slot.get("item_id", 0)
                amount = slot.get("amount", 0)
                if not slot_item:
                    continue

                self._insert_loot_row(
                    "Sandık içeriği",
                    bundle_id,
                    slot_item,
                    str(amount)
                )
                added = True

            if not added:
                self._insert_loot_row(
                    "Sandık içeriği",
                    bundle_id,
                    "",
                    f"Boş veya sonuç: {event.get('result', '?')}"
                )
            return

        elif event_type == "item_get_request":
            action = "Eşya alınıyor"
            item_id = event.get("item_id", "")

        elif event_type == "item_get_result":
            result_code = event.get("result", "?")
            action = "Eşya alındı" if result_code == 1 else "Eşya alma sonucu"
            item_id = event.get("item_id", "")
            detail = (
                f"Miktar: {event.get('amount', '?')} | "
                f"Gold: {event.get('total_gold', '?')} | "
                f"Sonuç: {result_code}"
            )

        else:
            return

        self._insert_loot_row(action, bundle_id, item_id, detail)

    def _insert_loot_row(self, action, bundle_id, item_id, detail):
        table = self.loot_table
        row = table.rowCount()
        table.insertRow(row)

        values = [
            datetime.now().strftime("%H:%M:%S"),
            str(action),
            str(bundle_id),
            str(item_id),
            str(detail)
        ]

        for column, value in enumerate(values):
            table.setItem(row, column, QTableWidgetItem(value))

        while table.rowCount() > 200:
            table.removeRow(0)

        table.scrollToBottom()


    def automation_page(self):
        page, layout = self.page_container(
            "Saldırı",
            "Hedef tarama ve otomatik PvE/PvP kontrolü. Beceri ve parti ayarları kendi sekmelerindedir."
        )
        self.bridge_status = QLabel("HTTP köprüsü: Hazır - mesaj bekleniyor")
        self.bridge_status.setObjectName("Card")
        self.bridge_status.setStyleSheet("background:#1a222e;padding:12px;color:#aebbd0;")
        layout.addWidget(self.bridge_status)

        profile_box = QFrame()
        profile_box.setObjectName("Card")
        profile_layout = QVBoxLayout(profile_box)
        profile_layout.setContentsMargins(12, 10, 12, 10)
        profile_layout.setSpacing(6)
        profile_layout.addWidget(QLabel("İsimlendirilmiş ayar profilleri"))
        profile_row = QHBoxLayout()
        self.settings_profile_name = QLineEdit()
        self.settings_profile_name.setPlaceholderText("Profil adı (ör. Priest)")
        self.settings_profile_combo = QComboBox()
        self.settings_profile_combo.setMinimumWidth(110)
        self.settings_profile_combo.currentIndexChanged.connect(
            self._on_settings_profile_selected
        )
        profile_row.addWidget(self.settings_profile_name, 2)
        profile_row.addWidget(self.settings_profile_combo, 2)
        profile_layout.addLayout(profile_row)
        profile_buttons = QHBoxLayout()
        save_profile_button = QPushButton("KAYDET")
        save_profile_button.clicked.connect(self.save_settings_profile)
        load_profile_button = QPushButton("YÜKLE")
        load_profile_button.clicked.connect(self.load_settings_profile)
        delete_profile_button = QPushButton("SİL")
        delete_profile_button.clicked.connect(self.delete_settings_profile)
        for button in (save_profile_button, load_profile_button, delete_profile_button):
            profile_buttons.addWidget(button)
        profile_layout.addLayout(profile_buttons)
        self.settings_profile_status = QLabel("Profiller seçili oyun istemcisine uygulanır.")
        self.settings_profile_status.setObjectName("Subtitle")
        profile_layout.addWidget(self.settings_profile_status)
        layout.addWidget(profile_box)
        self.refresh_settings_profiles()

        # Godot istemcisinin kendi PvE eylem fonksiyonlarini kullanan otomasyon.
        combat_box = QFrame()
        combat_box.setObjectName("Card")
        combat_layout = QVBoxLayout(combat_box)
        combat_layout.setContentsMargins(16, 14, 16, 14)
        combat_layout.setSpacing(8)

        combat_title = QLabel("Otomatik PvE Saldiri")
        combat_title.setObjectName("CardTitle")
        combat_layout.addWidget(combat_title)

        self.auto_combat_checkbox = QCheckBox(
            "Otomatik hedef secimi ve saldiri"
        )
        self.auto_combat_checkbox.setChecked(False)
        self.auto_combat_checkbox.toggled.connect(
            self.send_auto_combat_settings
        )
        combat_layout.addWidget(self.auto_combat_checkbox)

        r_attack_row = QHBoxLayout()
        self.r_attack_checkbox = QCheckBox("R atak — normal saldırı")
        self.r_attack_checkbox.setChecked(False)
        self.r_attack_checkbox.setToolTip(
            "Açıksa seçili beceriler kullanılamadığında normal saldırı yapılır."
        )
        self.r_attack_checkbox.toggled.connect(
            self.send_auto_combat_settings
        )
        r_attack_row.addWidget(self.r_attack_checkbox)

        self.follow_leader_checkbox = QCheckBox("Lideri takip et")
        self.follow_leader_checkbox.setChecked(False)
        self.follow_leader_checkbox.setToolTip(
            "Açıksa party lideri hareket ettiğinde karakter de onu takip eder."
        )
        self.follow_leader_checkbox.toggled.connect(
            self.send_auto_combat_settings
        )
        r_attack_row.addWidget(self.follow_leader_checkbox)
        r_attack_row.addStretch()
        combat_layout.addLayout(r_attack_row)

        self.auto_combat_mode = QComboBox()
        self.auto_combat_mode.addItem("PvE — en yakin uygun yaratik", "pve")
        self.auto_combat_mode.addItem("PvP — en yakin dusman oyuncu", "pvp")
        self.auto_combat_mode.currentIndexChanged.connect(
            self.send_auto_combat_settings
        )
        combat_layout.addWidget(self.auto_combat_mode)

        self.stay_in_place_checkbox = QCheckBox("Yerinde kal")
        self.stay_in_place_checkbox.setChecked(False)
        self.stay_in_place_checkbox.toggled.connect(
            self.send_auto_combat_settings
        )
        combat_layout.addWidget(self.stay_in_place_checkbox)

        self.auto_combat_status = QLabel(
            "Kapali. Mod secimine gore PvE'de yaratik veya PvP'de dusman oyuncu "
            "secilir. PvP acikken PvE hedefe geri donulmez. 'Yerinde kal' "
            "aciksa yaklasma yapilmaz; yalnizca menzilde saldirilir."
        )
        self.auto_combat_status.setObjectName("Subtitle")
        self.auto_combat_status.setWordWrap(True)
        combat_layout.addWidget(self.auto_combat_status)

        distance_row = QHBoxLayout()
        distance_row.addWidget(QLabel("Hedef mesafesi (M):"))
        self.attack_distance_spin = QSpinBox()
        self.attack_distance_spin.setRange(0, 999999)
        self.attack_distance_spin.setSingleStep(5)
        self.attack_distance_spin.setValue(50)
        self.attack_distance_spin.valueChanged.connect(
            self.send_auto_combat_settings
        )
        distance_row.addWidget(self.attack_distance_spin)
        distance_row.addStretch(1)
        combat_layout.addLayout(distance_row)

        interval_row = QHBoxLayout()
        interval_row.addWidget(QLabel("Beceri aralığı (ms):"))
        self.attack_skill_interval_spin = QSpinBox()
        self.attack_skill_interval_spin.setRange(100, 5000)
        self.attack_skill_interval_spin.setSingleStep(100)
        self.attack_skill_interval_spin.setValue(800)
        self.attack_skill_interval_spin.valueChanged.connect(self.send_auto_combat_settings)
        interval_row.addWidget(self.attack_skill_interval_spin)
        interval_row.addStretch(1)
        combat_layout.addLayout(interval_row)

        self.area_anchor_enabled = QCheckBox("KOF Alan Kontrolü — merkezden fazla uzaklaşma")
        self.area_anchor_enabled.setChecked(False)
        self.area_anchor_enabled.toggled.connect(self.send_auto_combat_settings)
        combat_layout.addWidget(self.area_anchor_enabled)
        anchor_row = QHBoxLayout()
        self.area_anchor_x = QSpinBox()
        self.area_anchor_x.setRange(-999999, 999999)
        self.area_anchor_z = QSpinBox()
        self.area_anchor_z.setRange(-999999, 999999)
        self.area_anchor_x.valueChanged.connect(self.send_auto_combat_settings)
        self.area_anchor_z.valueChanged.connect(self.send_auto_combat_settings)
        anchor_row.addWidget(QLabel("Merkez X:"))
        anchor_row.addWidget(self.area_anchor_x)
        anchor_row.addWidget(QLabel("Z:"))
        anchor_row.addWidget(self.area_anchor_z)
        capture_anchor_button = QPushButton("MEVCUT KONUMU MERKEZ YAP")
        capture_anchor_button.clicked.connect(self.request_area_anchor_position)
        anchor_row.addWidget(capture_anchor_button)
        combat_layout.addLayout(anchor_row)
        layout.addWidget(combat_box)

        # KOF TargetList: yaratık/oyuncu adları taranır; işaretlenen adlar
        # varsa yalnızca onlar hedeflenir. Hiçbiri işaretli değilse filtre yoktur.
        allowlist_box = QFrame()
        allowlist_box.setObjectName("Card")
        allowlist_layout = QVBoxLayout(allowlist_box)
        allowlist_layout.setContentsMargins(16, 14, 16, 14)
        allowlist_layout.setSpacing(8)
        allowlist_title = QLabel("Hedef İzin Listesi")
        allowlist_title.setObjectName("CardTitle")
        allowlist_layout.addWidget(allowlist_title)

        allowlist_buttons = QHBoxLayout()
        scan_mobs_button = QPushButton("YARATIK TARA")
        scan_mobs_button.clicked.connect(
            lambda: self.request_target_catalog("npc")
        )
        scan_players_button = QPushButton("OYUNCU TARA")
        scan_players_button.clicked.connect(
            lambda: self.request_target_catalog("player")
        )
        add_current_button = QPushButton("MEVCUT HEDEFİ EKLE")
        add_current_button.clicked.connect(
            lambda: self.request_target_catalog("current")
        )
        clear_targets_button = QPushButton("TEMİZLE")
        clear_targets_button.clicked.connect(self.clear_target_allowlist)
        for button in (
            scan_mobs_button, scan_players_button,
            add_current_button, clear_targets_button
        ):
            allowlist_buttons.addWidget(button)
        allowlist_layout.addLayout(allowlist_buttons)

        self.target_allowlist = QListWidget()
        self.target_allowlist.setMaximumHeight(190)
        self.target_allowlist.itemChanged.connect(
            self.on_target_allowlist_changed
        )
        allowlist_layout.addWidget(self.target_allowlist)
        self.target_filter_status = QLabel(
            "Liste boş. KOF mantığı: hiçbir isim işaretli değilse tüm uygun hedefler serbesttir."
        )
        self.target_filter_status.setObjectName("Subtitle")
        self.target_filter_status.setWordWrap(True)
        allowlist_layout.addWidget(self.target_filter_status)
        layout.addWidget(allowlist_box)
        self.refresh_target_allowlist()

        layout.addStretch()
        return page

    def skills_page(self):
        page, layout = self.page_container(
            "Beceriler",
            "KOF beceri kataloğu ve karakterin beceri çubuğu. Kullanım Godot istemcisinin normal beceri yolundan geçer."
        )
        # KOF beceri cubugu: sinif katalugu + karaktere ait secili beceriler.
        kof_box = QFrame()
        kof_box.setObjectName("Card")
        kof_layout = QVBoxLayout(kof_box)
        kof_layout.setContentsMargins(16, 14, 16, 14)
        kof_layout.setSpacing(8)
        kof_title = QLabel("Oyun Beceri Yönetimi (skills.json)")
        kof_title.setObjectName("CardTitle")
        kof_layout.addWidget(kof_title)

        kof_row = QHBoxLayout()
        self.kof_job_combo = QComboBox()
        self.kof_job_combo.addItems(self.kof_skill_catalog.jobs())
        self.kof_job_combo.setToolTip("Parti otomasyonunun sınıf bağlamı")
        self.kof_skill_search = QLineEdit()
        self.kof_skill_search.setPlaceholderText("Beceri adı veya tam ID ara...")
        self.kof_skill_search.textChanged.connect(self.refresh_kof_skill_choices)
        self.kof_skill_combo = QComboBox()
        self.kof_skill_combo.setToolTip("skills.json içindeki tam beceri ID'sini seç")
        self.kof_add_skill_button = QPushButton("BECERI CUBUGUNA EKLE")
        self.kof_add_skill_button.setObjectName("Action")
        self.kof_add_skill_button.clicked.connect(self.add_kof_skill_to_bar)
        kof_row.addWidget(QLabel("Parti sınıfı:"))
        kof_row.addWidget(self.kof_job_combo, 1)
        kof_row.addWidget(self.kof_skill_search, 2)
        kof_row.addWidget(self.kof_skill_combo, 3)
        kof_row.addWidget(self.kof_add_skill_button)
        kof_layout.addLayout(kof_row)

        self.kof_skillbar_combo = QComboBox()
        self.kof_remove_skill_button = QPushButton("SECILIYI KALDIR")
        self.kof_remove_skill_button.clicked.connect(self.remove_kof_skill_from_bar)
        self.kof_use_skill_button = QPushButton("GODOT NORMAL YOLUYLA KULLAN")
        self.kof_use_skill_button.setObjectName("Action")
        self.kof_use_skill_button.clicked.connect(self.request_kof_skill_from_bar)
        self.kof_stage3_button = QPushButton("NORMAL OKUMA + VURUŞ")
        self.kof_stage3_button.setObjectName("Action")
        self.kof_stage3_button.clicked.connect(self.request_kof_stage3_from_bar)
        kof_actions = QHBoxLayout()
        kof_actions.addWidget(self.kof_skillbar_combo, 1)
        kof_actions.addWidget(self.kof_remove_skill_button)
        kof_actions.addWidget(self.kof_use_skill_button)
        kof_actions.addWidget(self.kof_stage3_button)
        kof_layout.addLayout(kof_actions)

        self.kof_skillbar_status = QLabel(
            f"Kaynak: {self.skill_database.path} | "
            f"{len(self.skill_database.main)} beceri yüklendi. "
            "Bar'a eklemeden önce tam oyun skill ID'sini listeden seç."
        )
        self.kof_skillbar_status.setObjectName("Subtitle")
        self.kof_skillbar_status.setWordWrap(True)
        kof_layout.addWidget(self.kof_skillbar_status)
        layout.addWidget(kof_box)
        self.refresh_kof_skill_choices()
        self.refresh_kof_skillbar()

        rotation_box = QFrame()
        rotation_box.setObjectName("Card")
        rotation_layout = QVBoxLayout(rotation_box)
        rotation_layout.setContentsMargins(16, 12, 16, 12)
        rotation_layout.setSpacing(6)
        rotation_layout.addWidget(QLabel("Otomatik beceri listeleri"))
        rotation_layout.addWidget(QLabel("Önce yukarıdaki beceri çubuğuna ekle; seçili beceriyi uygun listeye aktar. Sıra korunur."))
        self.kof_timed_skills_enabled = QCheckBox("Zamanlı beceri otomasyonunu etkinleştir")
        self.kof_timed_skills_enabled.setChecked(False)
        self.kof_timed_skills_enabled.toggled.connect(self.send_auto_combat_settings)
        rotation_layout.addWidget(self.kof_timed_skills_enabled)
        lists_row = QHBoxLayout()
        attack_col = QVBoxLayout()
        attack_col.addWidget(QLabel("Saldırı becerileri"))
        self.kof_attack_skill_list = QListWidget()
        self.kof_attack_skill_list.setMaximumHeight(120)
        attack_col.addWidget(self.kof_attack_skill_list)
        timed_col = QVBoxLayout()
        timed_col.addWidget(QLabel("Zamanlı / destek becerileri"))
        self.kof_timed_skill_list = QListWidget()
        self.kof_timed_skill_list.setMaximumHeight(120)
        timed_col.addWidget(self.kof_timed_skill_list)
        lists_row.addLayout(attack_col)
        lists_row.addLayout(timed_col)
        rotation_layout.addLayout(lists_row)
        rotation_buttons = QGridLayout()
        for col, (label, mode) in enumerate((("Saldırıya ekle", "attack"), ("Zamanlıya ekle", "timed"))):
            button = QPushButton(label)
            button.clicked.connect(lambda _=False, m=mode: self.add_kof_automation_skill(m))
            rotation_buttons.addWidget(button, 0, col)
        for col, (label, mode, offset) in enumerate((
            ("Saldırı ↑", "attack", -1), ("Saldırı ↓", "attack", 1),
            ("Zamanlı ↑", "timed", -1), ("Zamanlı ↓", "timed", 1)
        )):
            button = QPushButton(label)
            button.clicked.connect(lambda _=False, m=mode, o=offset: self.move_kof_automation_skill(m, o))
            rotation_buttons.addWidget(button, 1 + col // 2, col % 2)
        remove_attack = QPushButton("Saldırı listesinden kaldır")
        remove_attack.clicked.connect(lambda: self.remove_kof_automation_skill("attack"))
        remove_timed = QPushButton("Zamanlı listesinden kaldır")
        remove_timed.clicked.connect(lambda: self.remove_kof_automation_skill("timed"))
        rotation_buttons.addWidget(remove_attack, 3, 0)
        rotation_buttons.addWidget(remove_timed, 3, 1)
        rotation_layout.addLayout(rotation_buttons)
        self.kof_rotation_status = QLabel("Listeler karakter profiline kaydedilir.")
        self.kof_rotation_status.setObjectName("Subtitle")
        rotation_layout.addWidget(self.kof_rotation_status)
        layout.addWidget(rotation_box)
        self.refresh_kof_automation_skill_lists()

        layout.addStretch()
        return page

    def _refresh_kof_automation_list(self, mode):
        widget = self.kof_attack_skill_list if mode == "attack" else self.kof_timed_skill_list
        widget.clear()
        for row in self.kof_automation_skill_store.list(
            self._kof_profile_key(), self.kof_skillbar_platform, mode
        ):
            item = QListWidgetItem(f'{row["name"]} | {row["tracker_skill_id"]}')
            item.setData(Qt.ItemDataRole.UserRole, int(row["tracker_skill_id"]))
            widget.addItem(item)

    def refresh_kof_automation_skill_lists(self):
        if not hasattr(self, "kof_attack_skill_list"):
            return
        self._refresh_kof_automation_list("attack")
        self._refresh_kof_automation_list("timed")

    def add_kof_automation_skill(self, mode):
        skill_id = self.kof_skillbar_combo.currentData()
        if skill_id is None:
            self.kof_rotation_status.setText("Önce beceri çubuğundan bir beceri seç.")
            return
        row = next((r for r in self.kof_skillbar_store.list(
            self._kof_profile_key(), self.kof_skillbar_platform
        ) if int(r["skillid"]) == int(skill_id)), None)
        if not row or int(row.get("tracker_skill_id", 0)) <= 0:
            self.kof_rotation_status.setText("Becerinin doğrulanmış Tracker ID eşleşmesi yok.")
            return
        expected_type = 1 if mode == "attack" else 2
        if int(row.get("skilltype", 0)) != expected_type:
            self.kof_rotation_status.setText(
                "Saldırı listesine yalnızca saldırı; zamanlı listeye destek/zamanlı beceri eklenebilir."
            )
            return
        skill_data = self.skill_database.get_skill(int(row["tracker_skill_id"]))
        name = str((skill_data or {}).get("name", f'Beceri {row["tracker_skill_id"]}'))
        saved = dict(row)
        saved["name"] = name
        added = self.kof_automation_skill_store.add(
            self._kof_profile_key(), self.kof_skillbar_platform, mode, saved
        )
        self.refresh_kof_automation_skill_lists()
        self.send_auto_combat_settings()
        self.kof_rotation_status.setText("Listeye eklendi." if added else "Bu beceri listede zaten var.")

    def move_kof_automation_skill(self, mode, offset):
        widget = self.kof_attack_skill_list if mode == "attack" else self.kof_timed_skill_list
        item = widget.currentItem()
        if item is None:
            return
        self.kof_automation_skill_store.move(
            self._kof_profile_key(), self.kof_skillbar_platform, mode,
            int(item.data(Qt.ItemDataRole.UserRole)), offset
        )
        self.refresh_kof_automation_skill_lists()
        self.send_auto_combat_settings()

    def remove_kof_automation_skill(self, mode):
        widget = self.kof_attack_skill_list if mode == "attack" else self.kof_timed_skill_list
        item = widget.currentItem()
        if item is None:
            return
        self.kof_automation_skill_store.remove(
            self._kof_profile_key(), self.kof_skillbar_platform, mode,
            int(item.data(Qt.ItemDataRole.UserRole))
        )
        self.refresh_kof_automation_skill_lists()
        self.send_auto_combat_settings()

    def party_page(self):
        page, layout = self.page_container(
            "Parti Yönetimi",
            "Priest, Rogue ve Mage parti destek rutinleri. Minor ayrı bir parti özelliği olarak kalır."
        )
        # KOF party support settings; all actions are delegated to Godot.
        party_box = QFrame()
        party_box.setObjectName("Card")
        party_layout = QVBoxLayout(party_box)
        party_layout.setContentsMargins(16, 14, 16, 14)
        party_layout.setSpacing(7)
        party_title = QLabel("KOF Parti Destek Otomasyonu")
        party_title.setObjectName("CardTitle")
        party_layout.addWidget(party_title)
        self.kof_party_enabled = QCheckBox("KOF parti destek rutinlerini etkinlestir")
        self.kof_party_enabled.setChecked(False)
        self.kof_party_enabled.toggled.connect(self.toggle_kof_party_automation)
        party_layout.addWidget(self.kof_party_enabled)
        self.kof_party_allowed = QLineEdit()
        self.kof_party_allowed.setPlaceholderText(
            "Izinli parti uyeleri (virgulle ayir); bos birakilirsa herkes"
        )
        party_layout.addWidget(self.kof_party_allowed)

        party_options = QGridLayout()
        self.kof_party_heal_enabled = QCheckBox("Priest: Parti Heal")
        self.kof_party_group_heal_enabled = QCheckBox("Priest: Group Heal")
        self.kof_party_cure_enabled = QCheckBox("Priest: Cure Curse")
        self.kof_party_cure_disease_enabled = QCheckBox("Priest: Cure Disease")
        self.kof_party_hp_buff_enabled = QCheckBox("Priest: HP buff")
        self.kof_party_ac_enabled = QCheckBox("Priest: AC")
        self.kof_party_mind_enabled = QCheckBox("Priest: Mind / Resist")
        self.kof_party_strength_enabled = QCheckBox("Priest: Strength")
        self.kof_party_minor_enabled = QCheckBox("Rogue: Party Minor")
        self.kof_party_swift_enabled = QCheckBox("Rogue: Party Swift")
        self.kof_party_pull_enabled = QCheckBox("Mage: Summon Friend")
        self.kof_party_lightning = QCheckBox("Mage: Lightning Resist")
        self.kof_party_fire = QCheckBox("Mage: Fire Resist")
        self.kof_party_cold = QCheckBox("Mage: Cold Resist")
        for index, widget in enumerate((
            self.kof_party_heal_enabled, self.kof_party_group_heal_enabled,
            self.kof_party_cure_enabled, self.kof_party_cure_disease_enabled,
            self.kof_party_hp_buff_enabled, self.kof_party_ac_enabled,
            self.kof_party_mind_enabled, self.kof_party_strength_enabled,
            self.kof_party_minor_enabled, self.kof_party_swift_enabled,
            self.kof_party_pull_enabled, self.kof_party_lightning,
            self.kof_party_fire, self.kof_party_cold
        )):
            party_options.addWidget(widget, index // 2, index % 2)
        party_layout.addLayout(party_options)

        buff_select_row = QHBoxLayout()
        self.kof_party_hp_buff_skill = QComboBox()
        self.kof_party_ac_skill = QComboBox()
        self.kof_party_mind_skill = QComboBox()
        buff_skill_names = {
            "hp": {"grace", "brave", "strong", "hardness", "mightness", "heapness", "massiveness", "undying", "imposingness"},
            "ac": {"insensibilityskin", "insensibilityshell", "insensibilityarmor", "insensibilityshield", "insensibilitybarrier", "insensibilityprotector", "insensibilitypeel", "insensibilityguard"},
            "mind": {"resistall", "brightmind", "calmmind", "freshmind"},
        }
        seen_buff_names = {"hp": set(), "ac": set(), "mind": set()}
        for combo in (self.kof_party_hp_buff_skill, self.kof_party_ac_skill, self.kof_party_mind_skill):
            combo.addItem("Otomatik (skill puanına göre)", "auto")
        for raw_id, entry in self.native_live_analyzer.skills.items():
            skill_name = str(entry.get("name", ""))
            normalized = _kof_normalize_name(skill_name)
            for kind, combo in (
                ("hp", self.kof_party_hp_buff_skill),
                ("ac", self.kof_party_ac_skill),
                ("mind", self.kof_party_mind_skill),
            ):
                if normalized in buff_skill_names[kind] and normalized not in seen_buff_names[kind]:
                    combo.addItem(skill_name, skill_name)
                    seen_buff_names[kind].add(normalized)
        buff_select_row.addWidget(QLabel("HP buff:"))
        buff_select_row.addWidget(self.kof_party_hp_buff_skill, 1)
        buff_select_row.addWidget(QLabel("AC:"))
        buff_select_row.addWidget(self.kof_party_ac_skill, 1)
        buff_select_row.addWidget(QLabel("Mind:"))
        buff_select_row.addWidget(self.kof_party_mind_skill, 1)
        party_layout.addLayout(buff_select_row)

        party_thresholds = QHBoxLayout()
        self.kof_party_heal_threshold = QComboBox()
        self.kof_party_heal_threshold.addItems([str(v) for v in (20, 30, 40, 50, 60, 70, 80, 90)])
        self.kof_party_heal_threshold.setCurrentText("70")
        self.kof_party_group_threshold = QComboBox()
        self.kof_party_group_threshold.addItems([str(v) for v in (20, 30, 40, 50, 60, 70, 80, 90)])
        self.kof_party_group_threshold.setCurrentText("60")
        self.kof_party_group_count = QComboBox()
        self.kof_party_group_count.addItems([str(v) for v in range(2, 9)])
        self.kof_party_group_count.setCurrentText("3")
        self.kof_party_heal_skill = QComboBox()
        self.kof_party_heal_skill.addItem("Complete Healing (varsayilan)", "Complete Healing")
        heal_names = sorted({
            str(entry.get("name", ""))
            for entry in self.native_live_analyzer.skills.values()
            if "heal" in _kof_normalize_name(entry.get("name", ""))
        })
        for heal_name in heal_names:
            if _kof_normalize_name(heal_name) != "completehealing":
                self.kof_party_heal_skill.addItem(heal_name, heal_name)
        party_thresholds.addWidget(QLabel("Heal %"))
        party_thresholds.addWidget(self.kof_party_heal_threshold)
        party_thresholds.addWidget(QLabel("Group %"))
        party_thresholds.addWidget(self.kof_party_group_threshold)
        party_thresholds.addWidget(QLabel("Uye"))
        party_thresholds.addWidget(self.kof_party_group_count)
        party_thresholds.addWidget(self.kof_party_heal_skill, 1)
        party_layout.addLayout(party_thresholds)
        self.kof_party_status = QLabel("Kapali. Canli parti verisi Godot istemcisinden okunur.")
        self.kof_party_status.setObjectName("Subtitle")
        self.kof_party_status.setWordWrap(True)
        party_layout.addWidget(self.kof_party_status)
        layout.addWidget(party_box)


        layout.addStretch()
        return page

    def survival_page(self):
        page, layout = self.page_container(
            "Survival",
            "HP ve MP iksirleri birbirinden bağımsızdır. Genie kullanılmaz; Minor parti desteğinden ayrıdır."
        )
        # Independent HP/MP potion automation (not Genie; Minor remains separate).
        survival_box = QFrame()
        survival_box.setObjectName("Card")
        survival_layout = QVBoxLayout(survival_box)
        survival_layout.setContentsMargins(16, 14, 16, 14)
        survival_layout.setSpacing(8)
        survival_title = QLabel("Otomatik HP / MP Pot")
        survival_title.setObjectName("CardTitle")
        survival_layout.addWidget(survival_title)

        survival_controls = QGridLayout()
        self.survival_hp_enabled = QCheckBox("HP iksiri")
        self.survival_mp_enabled = QCheckBox("MP iksiri")
        self.survival_hp_threshold = QComboBox()
        self.survival_mp_threshold = QComboBox()
        for control in (self.survival_hp_threshold, self.survival_mp_threshold):
            control.addItems([str(v) for v in range(10, 101, 5)])
            control.setCurrentText("75" if control is self.survival_hp_threshold else "25")
        self.survival_hp_type = QComboBox()
        self.survival_hp_type.addItems(["Otomatik", "Quest HP Potion", "Standart", "Water of favors", "Water of grace", "Water of love", "Water of life", "Holy water", "Water of Ibexs", "Premium Potion HP"])
        self.survival_mp_type = QComboBox()
        self.survival_mp_type.addItems(["Otomatik", "Quest MP Potion", "Standart", "Potion of Soul", "Potion of Wisdom", "Potion of Sagacity", "Potion of Intelligence", "Potion of Spirit", "Potion of Crisis", "Premium Potion MP"])
        survival_controls.addWidget(self.survival_hp_enabled, 0, 0)
        survival_controls.addWidget(QLabel("HP alt sınır %"), 0, 1)
        survival_controls.addWidget(self.survival_hp_threshold, 0, 2)
        survival_controls.addWidget(self.survival_hp_type, 0, 3)
        survival_controls.addWidget(self.survival_mp_enabled, 1, 0)
        survival_controls.addWidget(QLabel("MP alt sınır %"), 1, 1)
        survival_controls.addWidget(self.survival_mp_threshold, 1, 2)
        survival_controls.addWidget(self.survival_mp_type, 1, 3)
        survival_layout.addLayout(survival_controls)
        self.survival_hp_enabled.toggled.connect(self.toggle_survival_automation)
        self.survival_mp_enabled.toggled.connect(self.toggle_survival_automation)
        self.survival_status = QLabel("Kapalı. KOF varsayılanları: HP %75, MP %25; kontrol aralığı 2 saniye.")
        self.survival_status.setObjectName("Subtitle")
        self.survival_status.setWordWrap(True)
        survival_layout.addWidget(self.survival_status)
        layout.addWidget(survival_box)

        layout.addStretch()
        return page

    def loot_page(self):
        page, layout = self.page_container(
            "Loot Yönetimi",
            "Yerdeki eşya ve sandık olaylarının takibi. Loot ayarları saldırı ve parti kontrollerine karıştırılmaz."
        )
        self.auto_loot_checkbox = QCheckBox("Otomatik loot olaylarını ve eylem kuyruğunu etkinleştir")
        self.auto_loot_checkbox.setChecked(self.auto_loot_enabled)
        self.auto_loot_checkbox.toggled.connect(self.set_auto_loot_enabled)
        layout.addWidget(self.auto_loot_checkbox)
        self.auto_loot_approach_checkbox = QCheckBox("Kutuya koş")
        self.auto_loot_approach_checkbox.setChecked(self.auto_loot_approach_enabled)
        self.auto_loot_approach_checkbox.setToolTip(
            "Açıksa menzil dışındaki kutuya yaklaşır. Kapalıysa karakter yerinde kalır ve yalnızca menzildeki kutuları açar."
        )
        self.auto_loot_approach_checkbox.toggled.connect(self.set_auto_loot_approach_enabled)
        layout.addWidget(self.auto_loot_approach_checkbox)
        self.auto_loot_status = QLabel(
            "Etkinleştirildiğinde uygun loot olayları izlenir. Gerçek oyun sonucu ayrıca doğrulanmalıdır."
        )
        self.auto_loot_status.setObjectName("Subtitle")
        self.auto_loot_status.setWordWrap(True)
        layout.addWidget(self.auto_loot_status)
        layout.addStretch()
        return page

    def developer_page(self):
        page, layout = self.page_container(
            "Geliştirici Araçları",
            "Tek seferlik tanılama ve manuel test kontrolleri. Günlük otomasyon ayarlarından ayrı tutulur."
        )
        # Tek seferlik manuel 0x24 sandık açma denemesi.
        manual_box = QFrame()
        manual_box.setObjectName("Card")
        manual_layout = QHBoxLayout(manual_box)
        manual_layout.setContentsMargins(14, 10, 14, 10)

        manual_label = QLabel("Sandık ID:")
        self.manual_bundle_id = QLineEdit()
        self.manual_bundle_id.setPlaceholderText("Örn. 682180")
        self.manual_bundle_id.setMaximumWidth(180)

        self.manual_open_button = QPushButton("0x24  SANDIK AÇ GÖNDER")
        self.manual_open_button.setObjectName("Action")
        self.manual_open_button.clicked.connect(self.send_manual_open_bundle)

        manual_layout.addWidget(manual_label)
        manual_layout.addWidget(self.manual_bundle_id)
        manual_layout.addWidget(self.manual_open_button)

        self.manual_send_status = QLabel(
            "Tek seferlik deneme. Son canlı DATA offset'i kullanılır; "
            "Godot gönderim kuyruğu/sayaç senkronizasyonu henüz doğrulanmadı."
        )
        self.manual_send_status.setObjectName("Subtitle")
        self.manual_send_status.setWordWrap(True)

        layout.addWidget(manual_box)
        layout.addWidget(self.manual_send_status)

        # Ham oyun payload testi: hex -> Base64 -> mevcut HTTP komut kuyrugu.
        raw_box = QFrame()
        raw_box.setObjectName("Card")
        raw_layout = QVBoxLayout(raw_box)
        raw_layout.setContentsMargins(16, 14, 16, 14)
        raw_layout.setSpacing(8)

        raw_title = QLabel("Ham Paket Testi (Godot gönderim yolu)")
        raw_title.setObjectName("CardTitle")
        raw_layout.addWidget(raw_title)

        self.raw_packet_hex = QLineEdit()
        self.raw_packet_hex.setPlaceholderText("Hex baytlar: 24 01 00 00 00")
        raw_layout.addWidget(self.raw_packet_hex)

        raw_send_row = QHBoxLayout()
        self.raw_packet_send_button = QPushButton("HAM PAYLOAD GÖNDER")
        self.raw_packet_send_button.setObjectName("Action")
        self.raw_packet_send_button.clicked.connect(self.send_raw_packet)
        raw_send_row.addWidget(self.raw_packet_send_button)
        raw_layout.addLayout(raw_send_row)

        self.raw_packet_status = QLabel(
            "Yalnızca ham oyun payload'ı gir. Şifreleme, sayaç ve taşıma Godot'a aittir. "
            "Bilinmeyen opcode veya alanlarla deneme yapma."
        )
        self.raw_packet_status.setObjectName("Subtitle")
        self.raw_packet_status.setWordWrap(True)
        raw_layout.addWidget(self.raw_packet_status)
        layout.addWidget(raw_box)

        layout.addStretch()
        return page

    def _on_settings_profile_selected(self, index):
        if index < 0 or not hasattr(self, "settings_profile_name"):
            return
        name = str(self.settings_profile_combo.itemData(index) or self.settings_profile_combo.currentText())
        self.settings_profile_name.setText(name)

    def refresh_settings_profiles(self, selected_name=None):
        if not hasattr(self, "settings_profile_combo"):
            return
        names = self.settings_profile_store.names()
        self.settings_profile_combo.blockSignals(True)
        self.settings_profile_combo.clear()
        for name in names:
            self.settings_profile_combo.addItem(name, name)
        wanted = str(selected_name or "")
        if wanted:
            index = self.settings_profile_combo.findData(wanted)
            if index >= 0:
                self.settings_profile_combo.setCurrentIndex(index)
        self.settings_profile_combo.blockSignals(False)
        if wanted and hasattr(self, "settings_profile_name"):
            self.settings_profile_name.setText(wanted)

    def _capture_named_settings_profile(self):
        session = self.client_sessions.get(self.active_client_id, {})
        skill_user = self._kof_profile_key()
        target_user = self._kof_target_profile_key()
        return {
            "version": 1,
            "controls": self._capture_client_controls(),
            "automation_settings": self._current_auto_combat_settings(),
            "auto_loot_enabled": bool(session.get("auto_loot_enabled", self.auto_loot_enabled)),
            "auto_loot_approach_enabled": bool(session.get("auto_loot_approach_enabled", self.auto_loot_approach_enabled)),
            "skillbar": self.kof_skillbar_store.list(skill_user, self.kof_skillbar_platform),
            "attack_skills": self.kof_automation_skill_store.list(skill_user, self.kof_skillbar_platform, "attack"),
            "timed_skills": self.kof_automation_skill_store.list(skill_user, self.kof_skillbar_platform, "timed"),
            "target_entries": self.kof_target_store.entries(target_user, self.kof_skillbar_platform),
            "target_distance": self.kof_target_store.get_attack_distance(target_user, self.kof_skillbar_platform),
        }

    def save_settings_profile(self):
        name = self.settings_profile_name.text().strip()
        if not name:
            QMessageBox.warning(self, "Profil adı gerekli", "Kaydetmek için bir profil adı yaz.")
            return
        existing = name.casefold() in {item.casefold() for item in self.settings_profile_store.names()}
        if existing:
            answer = QMessageBox.question(
                self, "Profili güncelle",
                f"'{name}' profili zaten var. Üzerine kaydedilsin mi?",
                QMessageBox.StandardButton.Yes | QMessageBox.StandardButton.No,
                QMessageBox.StandardButton.No
            )
            if answer != QMessageBox.StandardButton.Yes:
                return
        session = self.client_sessions.get(self.active_client_id, {})
        if session:
            self._save_client_runtime(session)
        self.settings_profile_store.save(name, self._capture_named_settings_profile())
        self.refresh_settings_profiles(name)
        self.settings_profile_status.setText(f"'{name}' profili kaydedildi.")

    def load_settings_profile(self):
        name = str(self.settings_profile_combo.currentData() or self.settings_profile_name.text()).strip()
        if not name:
            QMessageBox.warning(self, "Profil seçilmedi", "Önce yüklenecek profili seç.")
            return
        profile = self.settings_profile_store.get(name)
        if not isinstance(profile, dict):
            QMessageBox.warning(self, "Profil okunamadı", "Seçilen profil bulunamadı veya bozuk.")
            return
        session = self.client_sessions.get(self.active_client_id)
        if session is None:
            QMessageBox.warning(self, "İstemci yok", "Önce uygulanacak oyun istemcisini seç.")
            return

        self._save_client_runtime(session)
        skill_user = self._kof_profile_key()
        target_user = self._kof_target_profile_key()
        self.kof_skillbar_store.replace(
            skill_user, profile.get("skillbar", []), self.kof_skillbar_platform
        )
        self.kof_automation_skill_store.replace(
            skill_user, self.kof_skillbar_platform, "attack", profile.get("attack_skills", [])
        )
        self.kof_automation_skill_store.replace(
            skill_user, self.kof_skillbar_platform, "timed", profile.get("timed_skills", [])
        )
        self.kof_target_store.replace(
            target_user, self.kof_skillbar_platform,
            profile.get("target_entries", {}),
            profile.get("target_distance", 50)
        )

        session["controls"] = profile.get("controls", {})
        session["automation_settings"] = profile.get("automation_settings", {})
        session["auto_loot_enabled"] = bool(profile.get("auto_loot_enabled", False))
        session["auto_loot_approach_enabled"] = bool(profile.get("auto_loot_approach_enabled", True))
        self._load_client_runtime(session)
        self._apply_client_controls(session.get("controls", {}))
        self._apply_client_automation_settings(session.get("automation_settings", {}))

        for widget_name, value in (
            ("auto_loot_checkbox", session["auto_loot_enabled"]),
            ("auto_loot_approach_checkbox", session["auto_loot_approach_enabled"]),
        ):
            widget = getattr(self, widget_name, None)
            if widget is not None:
                widget.blockSignals(True)
                widget.setChecked(bool(value))
                widget.blockSignals(False)

        self.refresh_kof_skill_choices()
        self.refresh_kof_skillbar()
        self.refresh_kof_automation_skill_lists()
        self.refresh_target_allowlist()
        self.set_auto_loot_enabled(session["auto_loot_enabled"])
        self.set_auto_loot_approach_enabled(session["auto_loot_approach_enabled"])
        self.send_auto_combat_settings()
        self.settings_profile_status.setText(
            f"'{name}' profili yalnızca {session.get('name', self.active_client_id)} istemcisine uygulandı."
        )

    def delete_settings_profile(self):
        name = str(self.settings_profile_combo.currentData() or "").strip()
        if not name:
            QMessageBox.warning(self, "Profil seçilmedi", "Silmek için bir profil seç.")
            return
        answer = QMessageBox.question(
            self, "Profili sil", f"'{name}' profili silinsin mi?",
            QMessageBox.StandardButton.Yes | QMessageBox.StandardButton.No,
            QMessageBox.StandardButton.No
        )
        if answer != QMessageBox.StandardButton.Yes:
            return
        self.settings_profile_store.delete(name)
        self.refresh_settings_profiles()
        self.settings_profile_name.clear()
        self.settings_profile_status.setText(f"'{name}' profili silindi.")

    def _kof_profile_key(self):
        character = self.native_live_analyzer.state.character or {}
        return str(character.get("id") or character.get("name") or "default")

    def _kof_target_profile_key(self):
        character = self.native_live_analyzer.state.character or {}
        return str(character.get("name") or character.get("id") or "default")

    def refresh_target_allowlist(self, discovered_names=None):
        if not hasattr(self, "target_allowlist"):
            return
        user = self._kof_target_profile_key()
        saved = self.kof_target_store.entries(user, self.kof_skillbar_platform)
        for name in discovered_names or []:
            clean_name = str(name).strip()
            if clean_name and clean_name not in saved:
                saved[clean_name] = False
                self.kof_target_store.set_checked(
                    user, self.kof_skillbar_platform, clean_name, False
                )

        if hasattr(self, "attack_distance_spin"):
            self.attack_distance_spin.blockSignals(True)
            self.attack_distance_spin.setValue(
                self.kof_target_store.get_attack_distance(user, self.kof_skillbar_platform)
            )
            self.attack_distance_spin.blockSignals(False)

        self._target_allowlist_refreshing = True
        self.target_allowlist.blockSignals(True)
        self.target_allowlist.clear()
        for name in sorted(saved, key=str.casefold):
            item = QListWidgetItem(name)
            item.setFlags(item.flags() | Qt.ItemIsUserCheckable)
            item.setCheckState(
                Qt.CheckState.Checked if saved[name] else Qt.CheckState.Unchecked
            )
            self.target_allowlist.addItem(item)
        self.target_allowlist.blockSignals(False)
        self._target_allowlist_refreshing = False
        self.update_target_filter_status()

    def update_target_filter_status(self):
        if not hasattr(self, "target_filter_status"):
            return
        names = self.kof_target_store.checked_names(
            self._kof_target_profile_key(), self.kof_skillbar_platform
        )
        if names:
            self.target_filter_status.setText(
                f"Hedef filtresi açık: {len(names)} isim seçili. Yalnızca işaretli isimler hedeflenir."
            )
        else:
            self.target_filter_status.setText(
                "Hedef filtresi kapalı: hiçbir isim işaretli değil; tüm uygun hedefler serbest."
            )

    def on_target_allowlist_changed(self, item):
        if self._target_allowlist_refreshing:
            return
        self.kof_target_store.set_checked(
            self._kof_target_profile_key(),
            self.kof_skillbar_platform,
            item.text(),
            item.checkState() == Qt.CheckState.Checked
        )
        self.update_target_filter_status()
        self.send_auto_combat_settings()

    def clear_target_allowlist(self):
        self.kof_target_store.clear(
            self._kof_target_profile_key(), self.kof_skillbar_platform
        )
        self.refresh_target_allowlist()
        self.send_auto_combat_settings()

    def request_target_catalog(self, mode):
        command_id = self.tracker_server.enqueue_command(
            "target_catalog", {"mode": str(mode)}
        )
        if hasattr(self, "target_filter_status"):
            labels = {"npc": "yaratık", "player": "oyuncu", "current": "mevcut hedef"}
            self.target_filter_status.setText(
                f"{labels.get(mode, mode)} listesi isteniyor ({command_id})..."
            )

    def refresh_kof_skill_choices(self, *_args):
        """Beceri seçimini doğrudan data/skills.json içindeki tam ID'lerden kur."""
        if not hasattr(self, "kof_skill_combo"):
            return
        query = str(getattr(self, "kof_skill_search", None).text()
                    if hasattr(self, "kof_skill_search") else "").strip().casefold()
        previous_id = self.kof_skill_combo.currentData()
        self.kof_skill_combo.blockSignals(True)
        self.kof_skill_combo.clear()
        rows = []
        for raw_id, raw in self.skill_database.main.items():
            try:
                skill_id = int(raw_id)
                name = str(raw.get("name", "")).strip()
                level = int(raw.get("need_level", 0) or 0)
                target = int(raw.get("target", 0) or 0)
                type1 = int(raw.get("type1", 0) or 0)
                type2 = int(raw.get("type2", 0) or 0)
            except (TypeError, ValueError):
                continue
            if not name:
                continue
            haystack = f"{name} {skill_id} {level} {raw.get('desc', '')}".casefold()
            if query and query not in haystack:
                continue
            rows.append((name.casefold(), skill_id, name, level, target, type1, type2))
        rows.sort(key=lambda item: (item[0], item[1]))
        for _, skill_id, name, level, target, type1, type2 in rows:
            label = (
                f"{name} | ID {skill_id} | Lv {level} | "
                f"Hedef {target} | Type {type1}/{type2}"
            )
            self.kof_skill_combo.addItem(label, skill_id)
        if previous_id is not None:
            index = self.kof_skill_combo.findData(int(previous_id))
            if index >= 0:
                self.kof_skill_combo.setCurrentIndex(index)
        self.kof_skill_combo.blockSignals(False)

    def refresh_kof_tracker_ids(self, *_args):
        # Eski otomatik KOF/RealId eşlemesi kullanılmıyor.
        # Sınıf değişimi yalnızca seçim listesini yeniden çizmek için kalır.
        self.refresh_kof_skill_choices()

    def refresh_kof_skillbar(self):
        self.kof_skill_catalog.tracker_skills = self.native_live_analyzer.skills
        if not hasattr(self, "kof_skillbar_combo"):
            return
        self.kof_skillbar_combo.clear()
        rows = self.kof_skillbar_store.list(
            self._kof_profile_key(), self.kof_skillbar_platform
        )
        for row in rows:
            full_id = int(row.get("tracker_skill_id", 0) or row["skillid"])
            skill = self.skill_database.get_skill(full_id)
            name = str((skill or {}).get("name", f'Beceri {full_id}'))
            label = f'{name} | ID {full_id} | Type {row["skilltype"]}'
            self.kof_skillbar_combo.addItem(label, row["skillid"])

    def add_kof_skill_to_bar(self):
        skill_id = self.kof_skill_combo.currentData()
        if skill_id is None:
            self.kof_skillbar_status.setText("Önce skills.json listesinden tam beceri ID'sini seç.")
            return
        skill_data = self.skill_database.get_skill(int(skill_id))
        if not skill_data:
            self.kof_skillbar_status.setText(f"skills.json içinde {skill_id} ID'si bulunamadı.")
            return
        skill = dict(skill_data)
        skill["id"] = int(skill_id)
        # Oyun hedef türü 7 düşman hedefidir; diğer hedef türleri destek/zamanlı listede sınıflanır.
        skill["type"] = 1 if int(skill.get("target", 0) or 0) == 7 else 2
        row, added = self.kof_skillbar_store.add(
            self._kof_profile_key(), skill, int(skill_id), self.kof_skillbar_platform
        )
        self.refresh_kof_skillbar()
        self.kof_skillbar_status.setText(
            "KOF skillbar kaydi eklendi." if added else
            "Bu KOF becerisi skillbar'da zaten kayitli; KOF duplicate davranisi korundu."
        )

    def remove_kof_skill_from_bar(self):
        skill_id = self.kof_skillbar_combo.currentData()
        if skill_id is None:
            return
        self.kof_skillbar_store.remove(self._kof_profile_key(), int(skill_id))
        self.refresh_kof_skillbar()
        self.kof_skillbar_status.setText("Secili beceri skillbar'dan kaldirildi.")

    def request_kof_skill_from_bar(self):
        skill_id = self.kof_skillbar_combo.currentData()
        if skill_id is None:
            self.kof_skillbar_status.setText("Once skillbar'a bir beceri ekle.")
            return
        row = next((item for item in self.kof_skillbar_store.list(
            self._kof_profile_key(), self.kof_skillbar_platform
        ) if item["skillid"] == int(skill_id)), None)
        if not row or int(row.get("tracker_skill_id", 0)) <= 0:
            self.kof_skillbar_status.setText("Secili becerinin Tracker ID eslesmesi eksik.")
            return
        target = self.native_live_analyzer.state.target or {}
        target_id = target.get("id")
        if target_id is None:
            target_id = -1
        payload = {"skill_id": int(row["tracker_skill_id"]), "target_id": int(target_id)}
        command_id = self.tracker_server.enqueue_command(
            "skill_use", payload, client_id=self.active_client_id
        )
        self.kof_party_pending[command_id] = {
            "skill_id": int(row["tracker_skill_id"]),
            "kof_skill_id": int(row["skillid"]),
            "skill_name": str((self.native_live_analyzer.skills.get(
                str(row["tracker_skill_id"]), {}
            ) or {}).get("name", "KOF skill")),
            "target_id": int(target_id),
            "member_name": "manual"
        }
        self._save_client_runtime()
        self.kof_skillbar_status.setText(
            f'Godot normal beceri yolu istegi kuyrukta: {payload["skill_id"]} / hedef {target_id} ({command_id})'
        )
        print(f"[KOF SKILLBAR] Komut kuyruga alindi: {command_id} | {payload}")

    def request_kof_stage3_from_bar(self):
        skill_id = self.kof_skillbar_combo.currentData()
        if skill_id is None:
            self.kof_skillbar_status.setText("Once skillbar'a bir beceri ekle.")
            return
        row = next((item for item in self.kof_skillbar_store.list(
            self._kof_profile_key(), self.kof_skillbar_platform
        ) if item["skillid"] == int(skill_id)), None)
        if not row or int(row.get("tracker_skill_id", 0)) <= 0:
            self.kof_skillbar_status.setText("Secili becerinin Tracker ID eslesmesi eksik.")
            return
        # Hedefi Python telemetry'deki son HP olayi belirlemesin.
        # -1, Godot'a o anda oyunda secili olan target_id degerini kullanmasini soyler.
        target_id = -1
        payload = {
            "skill_id": int(row["tracker_skill_id"]),
            "target_id": target_id
        }
        command_id = self.tracker_server.enqueue_command(
            "skill_use", payload, client_id=self.active_client_id
        )
        skill_name = str((self.native_live_analyzer.skills.get(
            str(row["tracker_skill_id"]), {}
        ) or {}).get("name", "KOF skill"))
        self.kof_skillbar_status.setText(
            f'Normal beceri akisi kuyrukta: {skill_name} | ID {payload["skill_id"]} '
            f'| oyun ici secili hedef ({command_id})'
        )
        print(f"[KOF NORMAL SKILL] Komut kuyruga alindi: {command_id} | skill={payload['skill_id']} | target=Godot-selected")

    def toggle_kof_party_automation(self, enabled):
        session = self.client_sessions.get(self.active_client_id)
        if session:
            self._save_client_runtime(session)
        self.kof_party_status.setText("Godot istemcisinde canlı parti otomasyonu " + ("etkin." if enabled else "kapalı."))
        self.send_auto_combat_settings()

    def request_kof_party_snapshot(self):
        """Son Godot canlı parti durumunu kullanır; tekrar snapshot komutu göndermez."""
        session = self.client_sessions.get(self.active_client_id, {})
        live_state = session.get("live_game_state", {}) if isinstance(session, dict) else {}
        party = live_state.get("party") if isinstance(live_state, dict) else None
        if isinstance(party, dict) and "members" in party:
            self._process_kof_party_snapshot(party)

    def _kof_find_tracker_skill(self, job, skill_name):
        character = self.native_live_analyzer.state.character or {}
        class_id = int(character.get("class", 0) or 0)
        if class_id <= 0:
            return None
        wanted = _kof_normalize_name(skill_name)
        candidates = [
            int(raw_id) for raw_id, entry in self.native_live_analyzer.skills.items()
            if str(raw_id).startswith(str(class_id))
            and _kof_normalize_name(entry.get("name", "")) == wanted
        ]
        return candidates[0] if len(candidates) == 1 else None

    def _kof_enqueue_party_skill(self, skill_name, member, now):
        job = self.kof_job_combo.currentText()
        skill_id = self._kof_find_tracker_skill(job, skill_name)
        if not skill_id or now - self.kof_party_last_action < 0.20:
            return False
        rows = [row for row in self.kof_skill_catalog.by_job(job)
                if _kof_normalize_name(row.get("name")) == _kof_normalize_name(skill_name)]
        if rows:
            cooldown = max((int(row.get("cooldown", 0)) for row in rows), default=0)
        else:
            game_skill = self.native_live_analyzer.skills.get(str(skill_id), {})
            cooldown = int(game_skill.get("cooldown", 0)) / 10.0
        if cooldown and now - self.kof_party_skill_cooldowns.get(skill_id, 0.0) < cooldown:
            return False
        target_id = int(member.get("id", -1))
        if target_id < 0:
            return False
        payload = {"skill_id": int(skill_id), "target_id": target_id}
        command_id = self.tracker_server.enqueue_command("skill_use", payload)
        self.kof_party_pending[command_id] = {
            "skill_id": int(skill_id),
            "kof_skill_id": int(rows[0]["id"]) if rows else None,
            "skill_name": skill_name,
            "target_id": target_id, "member_name": str(member.get("name", ""))
        }
        self.kof_party_skill_cooldowns[skill_id] = now
        self.kof_party_last_action = now
        self._save_client_runtime()
        self.kof_party_status.setText(
            f'{skill_name} istegi Godot kuyruguna eklendi: {member.get("name", target_id)}'
        )
        return True

    def _kof_select_priest_buff(self, kind, member, skill_points):
        points = int(skill_points[1]) if isinstance(skill_points, list) and len(skill_points) > 1 else 0
        max_hp = int(member.get("max_hp", 0))
        hp_sixty = int(max_hp * 0.60)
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
        else:
            return ""
        for candidate in candidates:
            if self._kof_find_tracker_skill("Priest", candidate):
                return candidate
        return ""

    def _process_kof_party_snapshot(self, details):
        members = details.get("members", [])
        if not isinstance(members, list):
            return
        self.kof_party_snapshot = members
        if not self.kof_party_enabled.isChecked():
            return
        now = time.monotonic()
        job = self.kof_job_combo.currentText()
        party_count = len(members)
        skill_points = details.get("skill_points", [])
        heal_limit = int(self.kof_party_heal_threshold.currentText())
        group_limit = int(self.kof_party_group_threshold.currentText())
        group_count = int(self.kof_party_group_count.currentText())
        for member in members:
            if not isinstance(member, dict):
                continue
            member_name = str(member.get("name", ""))
            allowed_names = {
                value.strip().casefold()
                for value in self.kof_party_allowed.text().split(",")
                if value.strip()
            }
            if allowed_names and member_name.casefold() not in allowed_names:
                continue
            hp, max_hp = int(member.get("hp", 0)), int(member.get("max_hp", 0))
            if max_hp <= 0:
                continue
            percent = round(hp * 100.0 / max_hp)
            is_self = bool(member.get("is_self", False))
            member_id = int(member.get("id", -1))
            if job == "Priest":
                if self.kof_party_heal_enabled.isChecked() and percent <= heal_limit:
                    heal_name = str(self.kof_party_heal_skill.currentData() or "Complete Healing")
                    if self._kof_enqueue_party_skill(heal_name, member, now):
                        return
                if (self.kof_party_group_heal_enabled.isChecked()
                        and percent <= group_limit and party_count >= group_count):
                    for name in ("Group Complete Healing", "Group Massive Healing"):
                        if self._kof_enqueue_party_skill(name, member, now):
                            return
                if (self.kof_party_cure_enabled.isChecked()
                        and bool(member.get("suffer_etc", False))):
                    if self._kof_enqueue_party_skill("Cure Curse", member, now):
                        return
                if (self.kof_party_cure_disease_enabled.isChecked()
                        and bool(member.get("suffer_hp", False))):
                    if self._kof_enqueue_party_skill("Cure Disease", member, now):
                        return
                for enabled, combo, fallback_name, buff_type in (
                    (self.kof_party_hp_buff_enabled.isChecked(), self.kof_party_hp_buff_skill, "Grace", 1),
                    (self.kof_party_ac_enabled.isChecked(), self.kof_party_ac_skill, "Insensibility Skin", 2),
                    (self.kof_party_mind_enabled.isChecked(), self.kof_party_mind_skill, "Resist All", 8),
                    (self.kof_party_strength_enabled.isChecked(), None, "Strength", 7),
                ):
                    if not enabled:
                        continue
                    if buff_type == 7 and not is_self and int(member.get("class", 0)) not in {
                        101, 105, 106, 201, 205, 206
                    }:
                        continue
                    buffs = member.get("buffs", {})
                    if isinstance(buffs, dict) and float(buffs.get(str(buff_type), 0.0)) > 0.0:
                        continue
                    # Buff yenileme icin sabit deneme kilidi yok; aktiflik canli
                    # snapshot'tan, kullanilabilirlik gercek skill cooldown'undan gelir.
                    selected_name = str(combo.currentData() or "auto") if combo is not None else "Strength"
                    if selected_name == "auto":
                        kind = "hp" if buff_type == 1 else "ac" if buff_type == 2 else "mind" if buff_type == 8 else "strength"
                        skill_name = self._kof_select_priest_buff(kind, member, skill_points) if kind != "strength" else "Strength"
                    else:
                        skill_name = selected_name
                    if skill_name and self._kof_enqueue_party_skill(skill_name, member, now):
                        return
            elif job == "Rogue":
                if self.kof_party_swift_enabled.isChecked():
                    buffs = member.get("buffs", {})
                    swift_active = isinstance(buffs, dict) and float(buffs.get("6", 0.0)) > 0.0
                    # Buff yoksa, yalnizca gercek beceri cooldown'u uygun oldugunda kullan.
                    if not swift_active:
                        if self._kof_enqueue_party_skill("Swift", member, now):
                            return
                if self.kof_party_minor_enabled.isChecked() and percent <= heal_limit:
                    char = self.native_live_analyzer.state.character or {}
                    class_id = int(char.get("class", 0) or 0)
                    minor_id = int(str(class_id) + "705") if class_id > 0 else 0
                    entry = self.native_live_analyzer.skills.get(str(minor_id), {})
                    if minor_id and "minor" in _kof_normalize_name(entry.get("name", "")):
                        if now - self.kof_party_skill_cooldowns.get(minor_id, 0.0) >= 0.03:
                            command_id = self.tracker_server.enqueue_command(
                                "skill_use", {"skill_id": minor_id, "target_id": member_id}
                            )
                            self.kof_party_pending[command_id] = {
                                "skill_id": minor_id, "skill_name": "Minor Healing",
                                "target_id": member_id, "member_name": str(member.get("name", ""))
                            }
                            self.kof_party_skill_cooldowns[minor_id] = now
                            self.kof_party_last_action = now
                            self._save_client_runtime()
                            return
            elif job == "Mage":
                distance = member.get("distance")
                base_found = bool(member.get("base_found", False))
                if (not is_self and self.kof_party_pull_enabled.isChecked()
                        and (not base_found or (distance is not None and float(distance) > 50.0))):
                    if self._kof_enqueue_party_skill("Summon Friend", member, now):
                        return
                if (self.kof_party_lightning.isChecked() or self.kof_party_fire.isChecked()
                        or self.kof_party_cold.isChecked()):
                    if (
                        is_self or (base_found and distance is not None and float(distance) < 30.0)
                    ):
                        for enabled, name in (
                            (self.kof_party_lightning.isChecked(), "Immunity Lightning"),
                            (self.kof_party_fire.isChecked(), "Immunity Fire"),
                            (self.kof_party_cold.isChecked(), "Immunity Cold")
                        ):
                            if enabled and self._kof_enqueue_party_skill(name, member, now):
                                return
        self.kof_party_status.setText(f"Parti izleniyor: {party_count} uye | {job} | uygun eylem yok.")


    def toggle_survival_automation(self, _checked=False):
        enabled = self.survival_hp_enabled.isChecked() or self.survival_mp_enabled.isChecked()
        if hasattr(self, "survival_status"):
            self.survival_status.setText("Godot istemcisinde canlı HP/MP otomasyonu " + ("etkin." if enabled else "kapalı."))
        session = self.client_sessions.get(self.active_client_id)
        if session:
            self._save_client_runtime(session)
        self.send_auto_combat_settings()

    def request_survival_snapshot(self):
        """Son Godot canlı HP/MP/envanter durumunu kullanır; snapshot polling yok."""
        if not (self.survival_hp_enabled.isChecked() or self.survival_mp_enabled.isChecked()):
            return
        session = self.client_sessions.get(self.active_client_id, {})
        live_state = session.get("live_game_state", {}) if isinstance(session, dict) else {}
        survival = live_state.get("survival") if isinstance(live_state, dict) else None
        if isinstance(survival, dict) and survival.get("valid"):
            self._process_survival_snapshot(survival)

    def _select_survival_potion(self, kind, inventory):
        if kind == "hp":
            mode = self.survival_hp_type.currentText()
            automatic = _KOF_HP_QUEST + _KOF_HP_NORMAL
            choices = {
                "Quest HP Potion": _KOF_HP_QUEST,
                "Standart": _KOF_HP_NORMAL,
                "Water of favors": [389014000],
                "Water of grace": [389013000],
                "Water of love": [389012000],
                "Water of life": [389011000],
                "Holy water": [389010000],
                "Water of Ibexs": _KOF_HP_IBEX,
                "Premium Potion HP": _KOF_HP_PREMIUM,
            }
        else:
            mode = self.survival_mp_type.currentText()
            automatic = _KOF_MP_QUEST + _KOF_MP_NORMAL
            choices = {
                "Quest MP Potion": _KOF_MP_QUEST,
                "Standart": _KOF_MP_NORMAL,
                "Potion of Soul": [389020000],
                "Potion of Wisdom": [389019000],
                "Potion of Sagacity": [389018000],
                "Potion of Intelligence": [389017000],
                "Potion of Spirit": [389016000],
                "Potion of Crisis": _KOF_MP_CRISIS,
                "Premium Potion MP": _KOF_MP_PREMIUM,
            }
        priority = automatic if mode == "Otomatik" else choices.get(mode, automatic)
        for item_id in priority:
            if int(inventory.get(int(item_id), 0)) > 0:
                return int(item_id)
        return 0

    def _process_survival_snapshot(self, details):
        if not isinstance(details, dict):
            return
        self.survival_last_snapshot = details
        hp, max_hp = int(details.get("hp", 0)), int(details.get("max_hp", 0))
        mp, max_mp = int(details.get("mp", 0)), int(details.get("max_mp", 0))
        raw_items = details.get("inventory", [])
        inventory = {}
        if isinstance(raw_items, list):
            for row in raw_items:
                if isinstance(row, dict):
                    item_id = int(row.get("id", 0))
                    count = int(row.get("count", 0))
                    if item_id > 0 and count > 0:
                        inventory[item_id] = count
        if max_hp <= 0 or max_mp <= 0:
            self.survival_status.setText("Karakter HP/MP verisi hazır değil; iksir kullanımı yapılmadı.")
            return
        hp_pct = round(hp * 100.0 / max_hp)
        mp_pct = round(mp * 100.0 / max_mp)
        actions = []
        if self.survival_hp_enabled.isChecked() and hp_pct <= int(self.survival_hp_threshold.currentText()):
            item_id = self._select_survival_potion("hp", inventory)
            if item_id:
                actions.append(("HP", item_id, hp_pct))
        if self.survival_mp_enabled.isChecked() and mp_pct <= int(self.survival_mp_threshold.currentText()):
            item_id = self._select_survival_potion("mp", inventory)
            if item_id:
                actions.append(("MP", item_id, mp_pct))
        if not actions:
            missing = []
            if self.survival_hp_enabled.isChecked() and hp_pct <= int(self.survival_hp_threshold.currentText()):
                missing.append("HP iksiri envanterde yok")
            if self.survival_mp_enabled.isChecked() and mp_pct <= int(self.survival_mp_threshold.currentText()):
                missing.append("MP iksiri envanterde yok")
            self.survival_status.setText(
                f"HP %{hp_pct} | MP %{mp_pct} | " + (", ".join(missing) if missing else "Eşik altında değil.")
            )
            return
        now = time.monotonic()
        if self.survival_pending or now - self.survival_last_action_at < 1.8:
            return
        kind, item_id, percent = actions[0]
        command_id = self.tracker_server.enqueue_command("tracker_use_item", {"item_id": item_id})
        self.survival_pending[command_id] = {"kind": kind, "item_id": item_id}
        self._save_client_runtime()
        self.survival_last_action_at = now
        self.survival_status.setText(
            f"{kind} %{percent} | İksir {item_id} seçildi; Godot normal istemci kuyruğu bekleniyor."
        )

    def send_raw_packet(self):
        """Hex ham payload'i mevcut Godot komut koprusune kuyruklar."""
        raw_text = self.raw_packet_hex.text().strip()
        compact = "".join(raw_text.split()).replace("0x", "").replace("0X", "")
        if not compact:
            QMessageBox.warning(self, "Bos payload", "Gonderilecek hex baytlarini gir.")
            return
        if len(compact) % 2 != 0:
            QMessageBox.warning(self, "Gecersiz hex", "Hex veri cift sayida karakter icermeli.")
            return
        if len(compact) > 128 * 1024:
            QMessageBox.warning(self, "Payload cok buyuk", "En fazla 64 KB ham payload gonderilebilir.")
            return
        try:
            raw_bytes = bytes.fromhex(compact)
        except ValueError:
            QMessageBox.warning(self, "Gecersiz hex", "Yalnizca 0-9 ve A-F karakterlerini kullan.")
            return
        if not raw_bytes or len(raw_bytes) > 64 * 1024:
            QMessageBox.warning(self, "Gecersiz payload", "Payload 1 ile 65536 bayt arasinda olmali.")
            return

        preview = " ".join(f"{b:02X}" for b in raw_bytes[:24])
        if len(raw_bytes) > 24:
            preview += " ..."
        answer = QMessageBox.question(
            self,
            "Ham payload gonderimi",
            f"{len(raw_bytes)} baytlik ham payload Godot istemcisinin aktif oyun "
            f"oturumuna verilsin mi?\n\n{preview}\n\n"
            "Bu işlem oyun sunucusunda gerçek bir eylem oluşturabilir.",
            QMessageBox.StandardButton.Yes | QMessageBox.StandardButton.No,
            QMessageBox.StandardButton.No
        )
        if answer != QMessageBox.StandardButton.Yes:
            return

        payload = {"payload_base64": base64.b64encode(raw_bytes).decode("ascii")}
        command_id = self.tracker_server.enqueue_command("raw_packet", payload)
        self.raw_packet_send_button.setEnabled(False)
        self.raw_packet_status.setText(
            f"{len(raw_bytes)} baytlik raw_packet komutu kuyrukta ({command_id}); "
            "Godot sonucu bekleniyor..."
        )
        print(f"[RAW PACKET] Kuyruga alindi: {command_id} | bytes={len(raw_bytes)} | {preview}")

    def request_area_anchor_position(self):
        session = self.client_sessions.get(self.active_client_id, {})
        live_state = session.get("live_game_state", {}) if isinstance(session, dict) else {}
        position = live_state.get("position") if isinstance(live_state, dict) else None
        if isinstance(position, dict) and position.get("valid"):
            self.area_anchor_x.blockSignals(True)
            self.area_anchor_z.blockSignals(True)
            self.area_anchor_enabled.blockSignals(True)
            self.area_anchor_x.setValue(int(round(float(position.get("x", 0)))))
            self.area_anchor_z.setValue(int(round(float(position.get("z", 0)))))
            self.area_anchor_enabled.setChecked(True)
            self.area_anchor_x.blockSignals(False)
            self.area_anchor_z.blockSignals(False)
            self.area_anchor_enabled.blockSignals(False)
            self.send_auto_combat_settings()
            self.auto_combat_status.setText("Alan merkezi canlı karakter konumundan ayarlandı.")
            return
        command_id = self.tracker_server.enqueue_command("position_snapshot", {})
        self.auto_combat_status.setText(f"İlk canlı konum bekleniyor; tek seferlik konum isteği gönderildi ({command_id}).")

    def _current_native_support_settings(self):
        allowed_names = [
            value.strip() for value in self.kof_party_allowed.text().split(",")
            if value.strip()
        ]
        party = {
            "enabled": self.kof_party_enabled.isChecked(),
            "allowed_names": allowed_names,
            "heal_enabled": self.kof_party_heal_enabled.isChecked(),
            "group_heal_enabled": self.kof_party_group_heal_enabled.isChecked(),
            "cure_enabled": self.kof_party_cure_enabled.isChecked(),
            "cure_disease_enabled": self.kof_party_cure_disease_enabled.isChecked(),
            "hp_buff_enabled": self.kof_party_hp_buff_enabled.isChecked(),
            "ac_enabled": self.kof_party_ac_enabled.isChecked(),
            "mind_enabled": self.kof_party_mind_enabled.isChecked(),
            "strength_enabled": self.kof_party_strength_enabled.isChecked(),
            "minor_enabled": self.kof_party_minor_enabled.isChecked(),
            "swift_enabled": self.kof_party_swift_enabled.isChecked(),
            "pull_enabled": self.kof_party_pull_enabled.isChecked(),
            "lightning_enabled": self.kof_party_lightning.isChecked(),
            "fire_enabled": self.kof_party_fire.isChecked(),
            "cold_enabled": self.kof_party_cold.isChecked(),
            "hp_buff_skill": str(self.kof_party_hp_buff_skill.currentData() or "auto"),
            "ac_skill": str(self.kof_party_ac_skill.currentData() or "auto"),
            "mind_skill": str(self.kof_party_mind_skill.currentData() or "auto"),
            "heal_skill": str(self.kof_party_heal_skill.currentData() or "Complete Healing"),
            "heal_threshold": int(self.kof_party_heal_threshold.currentText()),
            "group_threshold": int(self.kof_party_group_threshold.currentText()),
            "group_count": int(self.kof_party_group_count.currentText()),
        }
        hp_mode = self.survival_hp_type.currentText()
        mp_mode = self.survival_mp_type.currentText()
        hp_choices = {
            "Otomatik": _KOF_HP_QUEST + _KOF_HP_NORMAL,
            "Quest HP Potion": _KOF_HP_QUEST,
            "Standart": _KOF_HP_NORMAL,
            "Water of favors": [389014000],
            "Water of grace": [389013000],
            "Water of love": [389012000],
            "Water of life": [389011000],
            "Holy water": [389010000],
            "Water of Ibexs": _KOF_HP_IBEX,
            "Premium Potion HP": _KOF_HP_PREMIUM,
        }
        mp_choices = {
            "Otomatik": _KOF_MP_QUEST + _KOF_MP_NORMAL,
            "Quest MP Potion": _KOF_MP_QUEST,
            "Standart": _KOF_MP_NORMAL,
            "Potion of Soul": [389020000],
            "Potion of Wisdom": [389019000],
            "Potion of Sagacity": [389018000],
            "Potion of Intelligence": [389017000],
            "Potion of Spirit": [389016000],
            "Potion of Crisis": _KOF_MP_CRISIS,
            "Premium Potion MP": _KOF_MP_PREMIUM,
        }
        survival = {
            "hp_enabled": self.survival_hp_enabled.isChecked(),
            "mp_enabled": self.survival_mp_enabled.isChecked(),
            "hp_threshold": int(self.survival_hp_threshold.currentText()),
            "mp_threshold": int(self.survival_mp_threshold.currentText()),
            "hp_items": list(hp_choices.get(hp_mode, hp_choices["Otomatik"])),
            "mp_items": list(mp_choices.get(mp_mode, mp_choices["Otomatik"])),
        }
        return party, survival

    def _current_auto_combat_settings(self):
        target_profile = self._kof_target_profile_key()
        attack_distance = (
            self.attack_distance_spin.value()
            if hasattr(self, "attack_distance_spin") else 50
        )
        self.kof_target_store.set_attack_distance(
            target_profile, self.kof_skillbar_platform, attack_distance
        )
        party_settings, survival_settings = self._current_native_support_settings()
        return {
            "party_settings": party_settings,
            "survival_settings": survival_settings,
            "enabled": self.auto_combat_checkbox.isChecked(),
            "r_attack": self.r_attack_checkbox.isChecked(),
            "follow_leader": self.follow_leader_checkbox.isChecked(),
            "stay_in_place": self.stay_in_place_checkbox.isChecked(),
            "mode": str(self.auto_combat_mode.currentData() or "pve"),
            "attack_distance": attack_distance,
            "target_names": self.kof_target_store.checked_names(
                target_profile, self.kof_skillbar_platform
            ),
            "attack_skills": [
                int(row["tracker_skill_id"]) for row in self.kof_automation_skill_store.list(
                    self._kof_profile_key(), self.kof_skillbar_platform, "attack"
                )
            ],
            "timed_skills": [
                int(row["tracker_skill_id"]) for row in self.kof_automation_skill_store.list(
                    self._kof_profile_key(), self.kof_skillbar_platform, "timed"
                )
            ],
            "timed_skills_enabled": self.kof_timed_skills_enabled.isChecked(),
            "attack_skill_interval_ms": self.attack_skill_interval_spin.value(),
            "area_enabled": self.area_anchor_enabled.isChecked(),
            "area_x": self.area_anchor_x.value(),
            "area_z": self.area_anchor_z.value(),
        }

    def send_auto_combat_settings(self, _checked=False):
        """PvE otomasyon ayarlarini Godot istemcisine iletir."""
        if not hasattr(self, "auto_combat_checkbox"):
            return
        payload = self._current_auto_combat_settings()
        session = self.client_sessions.setdefault(self.active_client_id, {})
        session["automation_settings"] = dict(payload)
        command_id = self.tracker_server.enqueue_command(
            "automation_settings", payload, client_id=self.active_client_id
        )
        if hasattr(self, "auto_combat_status"):
            state = "Acma" if payload["enabled"] else "Kapatma"
            self.auto_combat_status.setText(
                f"{state} komutu kuyrukta ({command_id}). Godot sonucu bekleniyor..."
            )
        print(f"[AUTO COMBAT] Komut kuyruga alindi: {command_id} | {payload}")

    def send_manual_open_bundle(self):
        """Tek seferlik 0x24 sandık açma komutunu tarayıcı köprüsüne kuyruğa alır."""
        raw_id = self.manual_bundle_id.text().strip()
        try:
            bundle_id = int(raw_id, 10)
        except (TypeError, ValueError):
            QMessageBox.warning(self, "Geçersiz sandık ID", "Pozitif bir tam sayı gir.")
            return

        if not 0 < bundle_id <= 0xFFFFFFFF:
            QMessageBox.warning(
                self, "Geçersiz sandık ID",
                "Sandık ID 1 ile 4294967295 arasında olmalı."
            )
            return

        answer = QMessageBox.question(
            self,
            "Tek seferlik gönderim",
            f"0x24 sandık açma isteği gönderilsin mi?\\n\\n"
            f"Sandık ID: {bundle_id}\\n"
            "Bu deneme Godot _up kuyruğunu doğrudan güncellemez. "
            "Oturum senkronizasyonu doğrulanmamıştır.",
            QMessageBox.StandardButton.Yes | QMessageBox.StandardButton.No,
            QMessageBox.StandardButton.No
        )
        if answer != QMessageBox.StandardButton.Yes:
            return

        payload = {
            "action": "open_bundle",
            "bundle_id": bundle_id
        }
        command_id = self.tracker_server.enqueue_command("loot_action", payload)
        self.manual_open_button.setEnabled(False)
        self.manual_send_status.setText(
            f"Komut kuyruğa alındı: {command_id} | Sandık: {bundle_id}. "
            "Tarayıcı sonucu bekleniyor..."
        )
        print(
            f"[MANUAL LOOT] 0x24 komutu kuyruğa alındı: "
            f"{command_id} | {payload}"
        )

    def handle_bridge_message(self, message):
        """Tampermonkey koprusu ve oyun WebSocket durumunu yonetir."""
        if not isinstance(message, dict):
            return

        self.bridge_message_count += 1

        message_type = str(message.get("type", "unknown"))

        if message_type == "client_hello":
            self._register_game_client(message)
            return

        if message_type == "game_state":
            # Native Godot game_state mesajinda client_id bulunmaz.
            # Bu durumda veriyi secili oyun oturumuna bagla; aksi halde
            # tarayici client_hello ile acilan oturumdan kopup legacy'ye yazilir.
            client_id = str(message.get("client_id") or self.active_client_id or "legacy")
            state = message.get("state", {})
            if not isinstance(state, dict):
                return
            character = state.get("character", {})
            self._register_game_client({
                "client_id": client_id,
                "name": character.get("name", client_id) if isinstance(character, dict) else client_id
            })
            session = self.client_sessions.get(client_id)
            if session is None:
                return
            cached = session.setdefault("live_game_state", {})
            if not isinstance(cached, dict):
                cached = {}
                session["live_game_state"] = cached
            cached.update(state)
            session["live_game_state_count"] = int(session.get("live_game_state_count", 0) or 0) + 1
            session["live_game_state_received_at"] = time.strftime("%H:%M:%S")
            if client_id == self.active_client_id:
                self._update_live_game_state_display(client_id)
            world = state.get("world", {})
            if isinstance(world, dict) and bool(world.get("dead", False)):
                session["live_game_state"] = cached
                if client_id == self.active_client_id:
                    self.kof_party_snapshot = []
                    self.survival_last_snapshot = {}
                return
            return

        if message_type == "native_telemetry":
            client_id = str(message.get("client_id") or "legacy")
            self._register_game_client({
                "client_id": client_id,
                "name": message.get("character_name", client_id)
            })
            records = message.get("records", [])
            if not isinstance(records, list):
                print("[NATIVE TELEMETRY] records alanı liste değil.")
                return
            for record in records[:32]:
                self.add_native_telemetry_record(record, client_id)
            if len(records) > 32:
                print(
                    f"[NATIVE TELEMETRY] Batch sınırı aşıldı; "
                    f"{len(records) - 32} kayıt atlandı."
                )
            return

        if message_type == "runtime_probe":
            snapshot = message.get("runtime", {})
            self.runtime_probe_snapshot = (
                snapshot if isinstance(snapshot, dict) else {}
            )
            socket_entries = self.runtime_probe_snapshot.get("socketEntries", [])
            if not isinstance(socket_entries, list):
                socket_entries = []
            socket_ids = [
                str(entry.get("id"))
                for entry in socket_entries
                if isinstance(entry, dict) and entry.get("id") is not None
            ]
            print(
                "[GODOT RUNTIME] "
                f"Engine={self.runtime_probe_snapshot.get('enginePresent')} | "
                f"rtenv.ko.socket.send="
                f"{self.runtime_probe_snapshot.get('socketSendPresent')} | "
                f"adapter_registry="
                f"{self.runtime_probe_snapshot.get('socketRegistryPresent')} | "
                f"adapter_socket_ids={socket_ids}"
            )
            for entry in socket_entries:
                if isinstance(entry, dict):
                    print(
                        "[GODOT SOCKET ENTRY] "
                        + json.dumps(entry, ensure_ascii=False)
                    )

        if message_type in ("websocket_send_batch", "websocket_receive_batch"):
            records = message.get("records", [])
            if not isinstance(records, list):
                records = []

            is_incoming = message_type == "websocket_receive_batch"
            direction = "GELEN" if is_incoming else "GIDEN"
            for record in records:
                if not isinstance(record, dict):
                    continue
                packet_url = str(record.get("url", ""))
                payload_b64 = record.get("dataBase64")
                if "/tcp/" not in packet_url or not payload_b64:
                    continue

                item = {
                    "url": packet_url,
                    "direction": direction,
                    "payload": payload_b64,
                    "time": record.get("timestamp", ""),
                    "socket_id": record.get("socket_id"),
                    "data_type": record.get("dataType"),
                    "byte_length": record.get("byteLength"),
                }

                # WebSocket paketi canlı analiz edilir; ham paket tablosuna basılmaz.
                if getattr(self, "live_analyzer", None) is None:
                    self.live_analyzer = LiveAnalyzer()

                self.add_packet(item, display=False)


        source = str(message.get("source", "browser"))
        url = str(message.get("url", ""))

        if not hasattr(self, "game_socket_connections"):
            self.game_socket_connections = {}

        if not hasattr(self, "game_socket_pending"):
            self.game_socket_pending = {}

        is_game_socket = "/tcp/" in url

        if is_game_socket:
            socket_id = str(
                message.get("socket_id")
                or message.get("connection_id")
                or url
            )

            if message_type == "websocket_created":
                self.game_socket_pending[socket_id] = url

            elif message_type == "websocket_opened":
                self.game_socket_pending.pop(socket_id, None)
                self.game_socket_connections[socket_id] = url

            elif message_type in ("websocket_closed", "websocket_error"):
                self.game_socket_pending.pop(socket_id, None)
                self.game_socket_connections.pop(socket_id, None)

            self.game_socket_connected = bool(
                self.game_socket_connections
            )

            if self.game_socket_connected:
                self.game_socket_url = next(
                    iter(self.game_socket_connections.values())
                )
            else:
                self.game_socket_url = None

        if hasattr(self, "bridge_status"):
            runtime_suffix = ""
            if isinstance(self.runtime_probe_snapshot, dict):
                runtime_suffix = (
                    " | Engine: "
                    + ("OK" if self.runtime_probe_snapshot.get("enginePresent") else "YOK")
                    + " | socket.send: "
                    + ("OK" if self.runtime_probe_snapshot.get("socketSendPresent") else "YOK")
                )

            if self.game_socket_connected:
                self.bridge_status.setText(
                    "OYUN SUNUCUSU: BAGLI | 15001 | "
                    + str(self.game_socket_url)
                    + " | Aktif baglanti: "
                    + str(len(self.game_socket_connections))
                    + runtime_suffix
                )
            elif message_type == "runtime_probe":
                self.bridge_status.setText(
                    "GODOT RUNTIME TANISI" + runtime_suffix
                )
            elif is_game_socket and message_type == "websocket_created":
                self.bridge_status.setText(
                    "OYUN SUNUCUSU: BAGLANTI KURULUYOR | 15001"
                )
            elif is_game_socket and message_type == "websocket_error":
                self.bridge_status.setText(
                    "OYUN SUNUCUSU: BAGLANTI HATASI | 15001"
                )
            else:
                self.bridge_status.setText(
                    f"HTTP koprusu: BAGLI | Son mesaj: {message_type} | "
                    f"Kaynak: {source} | Toplam: {self.bridge_message_count}"
                )

        print(
            f"[HTTP BRIDGE] Mesaj #{self.bridge_message_count}: "
            f"{message_type} | {message}"
        )

    def send_bridge_ping(self):
        command_id = self.tracker_server.enqueue_command("bridge_ping")
        print(f"[HTTP BRIDGE] Tarayiciya ping komutu gonderildi: {command_id}")

    def handle_bridge_command_result(self, message):
        """Dispatch each command result inside the owning character's isolated state."""
        if not isinstance(message, dict):
            return
        client_id = str(message.get("client_id") or "legacy")
        session = self.client_sessions.get(client_id)
        if session is None or client_id == self.active_client_id:
            self._handle_bridge_command_result_for_context(message)
            if session is not None:
                self._save_client_runtime(session)
            return

        active_id = self.active_client_id
        active_session = self.client_sessions.get(active_id)
        if active_session:
            self._save_client_runtime(active_session)
        status_names = (
            "auto_combat_status", "target_filter_status", "survival_status",
            "kof_party_status", "kof_skillbar_status", "raw_packet_status",
            "manual_send_status", "bridge_status",
        )
        saved_status = {
            name: getattr(self, name).text()
            for name in status_names if hasattr(self, name)
        }
        try:
            self.active_client_id = client_id
            self.tracker_server.set_active_client(client_id)
            self.native_live_analyzer = session["analyzer"]
            self._load_client_runtime(session)
            self._handle_bridge_command_result_for_context(message)
            self._save_client_runtime(session)
        finally:
            self.active_client_id = active_id
            self.tracker_server.set_active_client(active_id)
            if active_session:
                self.native_live_analyzer = active_session["analyzer"]
                self._load_client_runtime(active_session)
            for name, value in saved_status.items():
                widget = getattr(self, name, None)
                if widget is not None:
                    widget.setText(value)

    def _handle_bridge_command_result_for_context(self, message):
        """Handle a result after its owning client state has been loaded."""
        if not isinstance(message, dict):
            return

        command_type = str(message.get("command_type", message.get("type", "unknown")))
        client_id = str(message.get("client_id") or "legacy")
        is_active_client = client_id == self.active_client_id
        success = bool(message.get("success", message.get("ok", False)))
        detail = message.get("message", message.get("error", ""))

        print(
            f"[BRIDGE COMMAND] {command_type} | "
            f"{'OK' if success else 'HATA'} | {detail}"
        )

        if command_type == "loot_action":
            loot_details = message.get("details") or {}
            session = self.client_sessions.get(client_id)
            manager = session.get("loot_manager") if session else None
            pending = manager.pending_action if manager is not None else None

            if manager is not None and pending and not success:
                bundle_id = int(pending.get("bundle_id", 0))
                bundle = manager.bundles.get(bundle_id)
                error_text = str(detail).casefold()

                # Godot istemcisi bundle kaydini veya acik loot penceresini
                # artik dogrulayamiyorsa eski kuyruk girdisini aninda dusur.
                stale_bundle_errors = (
                    "bundle artik istemcideki hicbir mob/ceset kaydina ait degil",
                    "aktif loot penceresinin bundle id'si eslesmiyor",
                    "slot esya id'si eslesmiyor",
                    "gecersiz loot slotu",
                    "istemci bundle acma istegini baslatmadi",
                )
                if any(error in error_text for error in stale_bundle_errors):
                    if bundle is not None:
                        bundle["state"] = "failed"
                    manager._clear_pending()
                    manager._sync_queue()
                    manager.active_bundle_id = None
                    manager._select_active()
                    self.dispatch_auto_loot_action(client_id)
                elif pending.get("type") == "open_bundle":
                    # Menzil/ani istemci durumu hatasi: kutuyu kaybetmeden
                    # kisa aralikla tekrar dene; diger kutulari bekletme.
                    manager._clear_pending()
                    if bundle is not None:
                        bundle["state"] = "dropped"
                        bundle["retry_after"] = unix_time() + 0.35
                    manager.active_bundle_id = None
                    manager._select_active()
                    self.dispatch_auto_loot_action(client_id)

            elif success and bool(loot_details.get("out_of_range", False)) and manager is not None:
                pending = manager.pending_action
                if pending and pending.get("type") == "open_bundle":
                    bundle_id = int(pending.get("bundle_id", 0))
                    manager._clear_pending()
                    bundle = manager.bundles.get(bundle_id)
                    if bundle:
                        bundle["state"] = "dropped"
                        bundle["retry_after"] = unix_time() + 0.35
                    manager.active_bundle_id = None
                    manager._select_active()
                    self.dispatch_auto_loot_action(client_id)

        if command_type == "automation_settings" and is_active_client:
            details = message.get("details") or {}
            if hasattr(self, "auto_combat_status"):
                if success:
                    enabled = bool(details.get("enabled", False))
                    stay = bool(details.get("stay_in_place", False))
                    mode = str(details.get("mode", "pve")).upper()
                    self.auto_combat_status.setText(
                        (f"Otomatik {mode} acik" if enabled else f"Otomatik {mode} kapali")
                        + (" | Yerinde kal acik." if stay else " | Yaklasma serbest.")
                    )
                else:
                    self.auto_combat_status.setText(
                        "Otomasyon ayari hatasi: " + str(detail)
                    )

        if command_type == "position_snapshot" and is_active_client:
            details = message.get("details") or {}
            if success and bool(details.get("valid", False)):
                self.area_anchor_x.blockSignals(True)
                self.area_anchor_z.blockSignals(True)
                self.area_anchor_enabled.blockSignals(True)
                self.area_anchor_x.setValue(int(round(float(details.get("x", 0)))))
                self.area_anchor_z.setValue(int(round(float(details.get("z", 0)))))
                self.area_anchor_enabled.setChecked(True)
                self.area_anchor_x.blockSignals(False)
                self.area_anchor_z.blockSignals(False)
                self.area_anchor_enabled.blockSignals(False)
                self.send_auto_combat_settings()
                self.auto_combat_status.setText("Alan merkezi mevcut karakter konumuna ayarlandı.")
            else:
                self.auto_combat_status.setText("Konum alınamadı: karakter dünyada değil veya istemci hazır değil.")

        if command_type == "target_catalog" and is_active_client:
            details = message.get("details") or {}
            if success:
                names = details.get("targets", [])
                if not isinstance(names, list):
                    names = []
                self.refresh_target_allowlist(names)
                mode = str(details.get("mode", ""))
                self.target_filter_status.setText(
                    f"{len(names)} isim bulundu ({mode}). İşaretli isimler hedef filtresine uygulanır."
                )
            elif hasattr(self, "target_filter_status"):
                self.target_filter_status.setText(
                    "Hedef listesi alınamadı: " + str(detail)
                )

        if command_type == "survival_snapshot":
            self.survival_snapshot_command_id = None
            if success:
                self._process_survival_snapshot(message.get("details") or {})
            elif hasattr(self, "survival_status"):
                self.survival_status.setText("HP/MP snapshot alınamadı: " + str(detail))

        if command_type == "tracker_use_item":
            pending = self.survival_pending.pop(str(message.get("command_id", "")), None)
            if hasattr(self, "survival_status") and pending:
                if success:
                    self.survival_status.setText(
                        f"{pending['kind']} iksiri {pending['item_id']} Godot beceri kuyruğuna kabul edildi; "
                        "oyun içi kullanım sonucu ayrıca doğrulanmalı."
                    )
                else:
                    self.survival_status.setText("İksir kullanımı reddedildi: " + str(detail))

        if command_type == "party_snapshot":
            self.kof_party_snapshot_command_id = None
            if success:
                self._process_kof_party_snapshot(message.get("details") or {})
            elif hasattr(self, "kof_party_status"):
                self.kof_party_status.setText("Parti verisi alinamadi: " + str(detail))

        if message.get("type") == "command_timeout":
            if command_type == "party_snapshot":
                self.kof_party_snapshot_command_id = None
            if command_type == "survival_snapshot":
                self.survival_snapshot_command_id = None
            if command_type == "tracker_use_item":
                timed_out_item = self.survival_pending.pop(str(message.get("command_id", "")), None)
                if timed_out_item and hasattr(self, "survival_status"):
                    self.survival_status.setText("İksir komutu zaman aşımına uğradı; tekrar denenecek.")
            timed_out = self.kof_party_pending.pop(str(message.get("command_id", "")), None)
            if timed_out:
                self.kof_party_skill_cooldowns.pop(int(timed_out["skill_id"]), None)
                if timed_out["skill_name"] in (
                    "Immunity Lightning", "Immunity Fire", "Immunity Cold"
                ):
                    self.kof_party_resist_times.pop(str(timed_out["target_id"]), None)
                if hasattr(self, "kof_skillbar_status") and timed_out.get("member_name") == "manual":
                    self.kof_skillbar_status.setText("Godot beceri komutu zaman asimina ugradi.")

        if command_type == "skill_use":
            details = message.get("details") or {}
            pending = self.kof_party_pending.pop(str(message.get("command_id", "")), None)
            if pending and success:
                skill_id = int(pending["skill_id"])
                if pending.get("kof_skill_id") is not None:
                    self.kof_skillbar_store.record_use(
                        self._kof_profile_key(), int(pending["kof_skill_id"])
                    )
                if pending["skill_name"] in (
                    "Immunity Lightning", "Immunity Fire", "Immunity Cold"
                ):
                    self.kof_party_resist_times[str(pending["target_id"])] = time.monotonic()
                if is_active_client and hasattr(self, "kof_skillbar_status") and pending.get("member_name") == "manual":
                    self.kof_skillbar_status.setText(
                        "Godot beceri istegini kabul etti; oyun ici cast sonucu ayrica dogrulanmali."
                    )
            elif pending:
                self.kof_party_skill_cooldowns.pop(int(pending["skill_id"]), None)
                if pending["skill_name"] in (
                    "Immunity Lightning", "Immunity Fire", "Immunity Cold"
                ):
                    self.kof_party_resist_times.pop(str(pending["target_id"]), None)
        if command_type == "raw_packet" and is_active_client:
            if hasattr(self, "raw_packet_status"):
                if success:
                    byte_count = (message.get("details") or {}).get("bytes", "?")
                    self.raw_packet_status.setText(
                        f"GODOT NET/KO CONNECTION YOLUNA VERILDI | {byte_count} bayt. "
                        "Bu, sunucunun kabul ettigi anlamina gelmez."
                    )
                else:
                    self.raw_packet_status.setText("GODOT GONDERIMI REDDETTI: " + str(detail))
                self.raw_packet_send_button.setEnabled(True)

        if command_type == "loot_action" and is_active_client:
            if hasattr(self, "manual_send_status"):
                details = message.get("details") or {}
                if success:
                    self.manual_send_status.setText(
                        "GODOT İSTEMCİSİNE DEVREDİLDİ | "
                        f"Eylem: {details.get('action', '?')} | "
                        f"Bundle: {details.get('bundle_id', '?')}"
                    )
                else:
                    self.manual_send_status.setText(
                        "GÖNDERİM BAŞARISIZ: " + str(detail)
                    )
                self.manual_open_button.setEnabled(True)

        if is_active_client and hasattr(self, "bridge_status"):
            if command_type == "loot_action" and success:
                state = "GODOT İSTEMCİ EYLEMİ KABUL ETTİ"
            else:
                state = "KÖPRÜ KOMUTU TAMAMLANDI" if success else "KÖPRÜ KOMUTU HATASI"
            self.bridge_status.setText(f"{state} | {command_type}: {detail}")

    def set_auto_loot_enabled(self, enabled):
        self.auto_loot_enabled = bool(enabled)
        session = self.client_sessions.setdefault(self.active_client_id, {})
        session["auto_loot_enabled"] = self.auto_loot_enabled
        session["auto_loot_approach_enabled"] = self.auto_loot_approach_enabled
        session["auto_loot_collected_count"] = self.auto_loot_collected_count
        self.auto_loot_manager.allow_approach = self.auto_loot_approach_enabled
        self.auto_loot_manager.set_enabled(self.auto_loot_enabled)
        self.tracker_server.enqueue_command(
            "loot_action",
            {"action": "start" if self.auto_loot_enabled else "stop", "bundle_id": 0},
            client_id=self.active_client_id
        )
        self.update_auto_loot_panel()

    def set_auto_loot_approach_enabled(self, enabled):
        self.auto_loot_approach_enabled = bool(enabled)
        session = self.client_sessions.setdefault(self.active_client_id, {})
        session["auto_loot_approach_enabled"] = self.auto_loot_approach_enabled
        session["auto_loot_enabled"] = self.auto_loot_enabled
        self.auto_loot_manager.allow_approach = self.auto_loot_approach_enabled
        pending = self.auto_loot_manager.pending_action
        if not self.auto_loot_approach_enabled and pending and pending.get("type") == "return_home":
            self.auto_loot_manager._clear_pending()
            self.auto_loot_manager.return_requested = False
        if self.auto_loot_enabled:
            self.tracker_server.enqueue_command(
                "loot_action",
                {"action": "set_approach", "allow_approach": self.auto_loot_approach_enabled},
                client_id=self.active_client_id
            )
            self.dispatch_auto_loot_action()

    def dispatch_auto_loot_action(self, client_id=None):
        """Siradaki loot eylemini yalnizca sahibi olan oyun istemcisine kuyruklar."""
        target_client_id = str(client_id or self.active_client_id or "legacy")
        session = self.client_sessions.get(target_client_id)
        if session is None:
            return
        manager = session["loot_manager"]
        if not bool(session.get("auto_loot_enabled", False)):
            return
        allow_approach = bool(session.get("auto_loot_approach_enabled", True))
        manager.allow_approach = allow_approach

        action = manager.next_action()
        if action is None:
            if target_client_id == self.active_client_id and hasattr(self, "auto_loot_status"):
                pending = manager.pending_action
                if pending:
                    status = (
                        f"İşlem bekleniyor: {pending.get('type')} | "
                        f"Sandık: {pending.get('bundle_id')}"
                    )
                else:
                    status = "Otomatik loot açık; uygun sandık/eşya bekleniyor."
                self.auto_loot_status.setText(status)
            return

        payload = {
            "action": action["type"],
            "bundle_id": int(action.get("bundle_id", 0)),
        }
        if action["type"] == "open_bundle":
            payload["mob_id"] = int(action["mob_id"])
            payload["allow_approach"] = allow_approach
        elif action["type"] == "get_item":
            payload["item_id"] = int(action["item_id"])
            payload["slot"] = int(action["slot"])
        elif action["type"] != "return_home":
            return

        command_id = self.tracker_server.enqueue_command(
            "loot_action", payload, client_id=target_client_id
        )
        print(
            f"[AUTO LOOT] Komut kuyruğa alındı: {command_id} | "
            f"{payload}"
        )
        if target_client_id == self.active_client_id and hasattr(self, "auto_loot_status"):
            self.auto_loot_status.setText(
                f"Komut kuyruğa alındı: {payload['action']} | "
                f"Sandık: {payload['bundle_id']}"
            )

    def closeEvent(self, event):
        print("[KO_TRACKER] Kapatma islemi baslatildi.")

        if self.capture_service is not None:
            if self.capture_service.isRunning():
                self.capture_service.stop()
                self.capture_service.wait(3000)

        if hasattr(self, "kof_target_store"):
            self.kof_target_store.close()

        if self.tracker_server is not None:
            self.tracker_server.close()

        if hasattr(self, "kof_skillbar_store"):
            self.kof_skillbar_store.close()
        if hasattr(self, "settings_profile_store"):
            self.settings_profile_store.close()

        print("[KO_TRACKER] Sunucular kapatildi.")
        event.accept()


def main():
    app = QApplication(sys.argv)
    app.setApplicationName("KO_Tracker")
    window = MainWindow()
    window.show()
    sys.exit(app.exec())


if __name__ == "__main__":
    main()
