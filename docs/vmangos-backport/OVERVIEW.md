# VMaNGOS fixes missing in Tortoise: overview and TODO

TortoiseWoW and VMaNGOS split around **2019-12-10**: the core and the world
database fork at the same point. Turtle kept syncing selected VMaNGOS changes
until about **June 2024**, and only a few single cherry-picks came after that.
This folder lists what VMaNGOS fixed since the split that Tortoise still lacks,
and tracks what this branch (`tortoise-extra-fixes`) has ported so far.

Example of the kind of bug this is about: the Raging Moonkins in Darkshore enrage
right away and hit far too hard. That was a bug in VMaNGOS's 2019 data, which
VMaNGOS fixed in 2026 (migration 20260525201527). Tortoise still had the 2019
rows, untouched.

| File | Content |
| --- | --- |
| `db_migrations.tsv` | Every VMaNGOS world migration after the split that Tortoise does not have in full (1,239 entries). Each one carries the analysis result, a category, and its port status |
| `core_commits.tsv` | Every VMaNGOS core commit after the split whose code is not fully in Tortoise (1,644 entries), with the share found and its port status |

The numbers come from automated comparisons, as of VMaNGOS `bf08db1c2`
(2026-11) and Tortoise `48cb227`. Read them as a worklist, not as a verdict.

## How it was determined

**World database.** Each VMaNGOS world migration was turned into read-only checks
against the Tortoise world DB. Is the new value there, does the row exist, are
the deleted rows gone? Anything Tortoise lacks was then compared with
**VMaNGOS's own database as of the split**:

| Analysis value (`analysis` column) | Meaning |
| --- | --- |
| missing, Turtle never changed the rows | Tortoise still holds exactly VMaNGOS's 2019 state. Turtle never touched the data and never got the fix (the Moonkin case) |
| Turtle changed the rows (probably deliberate) | Tortoise differs from both the old and the new VMaNGOS state. Treat it as Turtle's own change unless shown otherwise |
| no clear signal | Nothing testable, no 2019 baseline, or mixed results. Needs a manual look |

**Core.** For each VMaNGOS commit, its substantive added lines were looked up in
Tortoise's `src/`, normalized for whitespace and style. ≥ 80 % found counts as
present (not listed), ≤ 20 % as missing, and anything in between as partly
present. Turtle may have fixed a problem in a different way, so "missing" still
needs a look at the code.

## Status

World migrations after the split: 1,652.

| | Count |
| --- | --- |
| Already in Tortoise | 413 |
| Missing, Turtle never changed the rows | **866** |
| Turtle changed the rows | 179 |
| No clear signal | 194 |
| **Ported in this branch** | **91** (60 + 31 from "no clear signal") |
| Tried, but not ported (Turtle changed rows, IDs differ, schema differs; reason in the TSV) | 48 |

Open, among the 866 "missing, Turtle never changed the rows", by category:

| Category | Open |
| --- | --- |
| Spawns / waypoints / pools | 376 |
| Creature AI / scripts | 226 |
| Vendors / trainers / gossip | 46 |
| Quests | 33 |
| Spells | 33 |
| Creature / object templates (stats, flags) | 32 |
| Loot | 20 |
| Texts / locales | 19 |
| Other | 14 |

Core commits after the split that contain code: 2,238. About 594 of them are
present. In `core_commits.tsv`: 1,039 missing, 584 partly present, 21 ported in
this branch.

## How the ported DB fixes were checked

Every VMaNGOS migration was replayed, in order, against a copy of the Tortoise
world DB, while a full row history of VMaNGOS's own DB was kept. A change was
applied only if both of these held:

- every value it overwrites or deletes is one VMaNGOS itself had at some point,
  so Turtle never edited it;
- every spell (checked by name, since Turtle reuses some IDs), text, creature,
  condition, script, loot reference and spawn GUID it adds exists in Tortoise
  with the same meaning.

Script target types were translated to Tortoise's enum, which VMaNGOS renumbered
in 2025. Patch-specific rows were resolved to the 1.12 state. In large
migrations, single creatures or quests that Turtle had changed were left out,
and each update file lists them. Three fixes needed their C++ part too: Urok
Enforcers, Hex of Jammal'an, Razzashi Serpent. The update files are
`sql/database_updates/world/20261203120000_world.sql`, `…120100…` and
`…200000…`.

## TODO

### Core

Done in this branch:
- [x] gold cap on mail and trade (gold loss and duplication), mail request
  leaks: 9245ce2fd, f594f4000
- [x] group loot and leader exploits, quest drops in reference loot: b974755c0,
  4c51bb778, af30a92a9, 4bfeab97f, 827ea0765, dfdc28088
- [x] quest sharing exploits, quest log item counter corruption: 20273354e,
  a10102850, 61d328822, c9020ec9c
- [x] crashes: 2f1c62680, 666371ac3, d46341929, 2977b229a, 8ab331a9e, Ouro null
  check as in 150d3d7b9
- [x] realmd server proof padding: 206a481a2

Still open, worth doing first:
- [ ] realmd hardening: 6da41d495 (oversized auth packets, heap overflow),
  e876cbab3 (crashes, password brute force), a87eb41ea, 3c66e9056 (ban and IP
  lock on reconnect), fa66075c2 (session key length)
- [ ] crashes and deadlocks: b58d6a1f7 (transport boarding), 963be40a6 and
  0a85bfe70 (cell guid guards), f9686f443 (loot iterator), f6371ac4f
  (Infernal), 3d8a13bca (Blade Flurry), 34f232881 (Mutating Injection),
  fe1699bf1 (blink at map edge), bf8d6ad13 (account data deadlock)
- [ ] memory leaks: ed2da0582, 5887d67fe
- [ ] exploits: f90b7a63b (cancelling auras), 961832a32 (Whitemane and
  Mograine respawn)
- [ ] pets: 2add4aa2e (cooldowns not saved), d2a9e2c6d (stabling), 165377484
  (Revive Pet and Call Pet)

Creature and world behaviour (check against Turtle changes first):
- [ ] chests: 033b4dca0 (opening a chest alerts sapped mobs), 2ba8c25a7 (chest
  aggro rework), 8dc3d4541 (5 min respawn after opening)
- [ ] blink: 7ae72b32e and c02ddcffa (through closed doors)
- [ ] creatures: 2ab471ee3 (AoE combat timer), 9839bd2e2 (flee direction),
  57c09afa7 (immunities), 8d5055238 (attack before Sap), 29fb21c57 (underwater
  pathing)
- [ ] encounters: 81d9bceb5 (Razorgore), 19a77eb11 (BWL suppression devices),
  8be68dadc (Gordok tribute; core and DB together)

Probably not worth porting:
- support for older clients and patch progression (1.2–1.11 behaviour),
  Warden, locale conversions, partybots and battlebots, the IO and packet
  refactors;
- class mechanics such as crit and dodge per agility, the melee attack table
  and spell mod order. They are likely to clash with Turtle's 1.18 class
  changes.

### World database

Filter `db_migrations.tsv` on `port_status = open`, together with
`analysis = missing, Turtle never changed the rows`.

- [ ] **Creature AI / scripts (226 open):** the same kind as the Moonkins.
  Next to run through the same checks. Some need core features Tortoise lacks
  (new script commands, spell-list target types).
- [ ] **Quests, vendors, trainers, gossip, loot (~100 open):** run through the
  same checks.
- [ ] **Creature templates, spells (~65 open):** check against Turtle balance
  first. Many are sniff-based stat corrections, such as attack speeds, damage
  and gold drops, that shift difficulty and economy.
- [ ] **Spawns / waypoints / pools (376 open):** cannot be applied as they are.
  - In 2020 VMaNGOS renumbered its creature GUIDs above 300,000.
  - Turtle added about 50k spawns of its own, many in the GUID range VMaNGOS
    later used.
  - They need a zone-by-zone remap that matches spawns by entry and position
    and assigns free GUIDs.
- [ ] **"Turtle changed the rows" (179):** only worth a look where the Turtle
  change looks accidental.
- [ ] **"No clear signal" (122 open):** most are schema changes, older-patch
  data, Warden, locales, or features Tortoise's core lacks (static flags, class
  level stats, spawn spells, spell scripts).
