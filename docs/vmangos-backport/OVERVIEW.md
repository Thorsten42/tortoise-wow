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
| **Ported in this branch** | **389** |
| Checked, not ported (reason in the TSV) | 671 |
| Open: Turtle changed the rows | 179 |

Ported, by category: creature AI / scripts 147, spawns / waypoints / pools 59,
quests 42, vendors / trainers / gossip 27, creature / object templates 26,
texts / locales 23, spells 19, loot 17, other and untestable 29.

Not ported, by reason:

| Reason | Count |
| --- | --- |
| Gathering nodes (herbs, ore, fishing); see below | 224 |
| Reverted after the startup-log check (`20261206120400`); see below | 44 |
| Schema differs: columns or tables Tortoise lacks (`build_min`, static flags, `display_scale`, …) | 200 |
| Turtle changed these rows | 64 |
| Replaces spawns Turtle already has under the same GUIDs | 32 |
| Spawn GUID differs | 30 |
| No effect here (already applied or not applicable) | 29 |
| Only affects older patches | 13 |
| Nothing left after filtering | 11 |
| The checker could not rewrite it (worth a manual look) | 8 |
| Needs scripts, script types or references Tortoise lacks, or flag meanings differ | 11 |
| Deletes templates or pools Turtle still uses, or other single cases | 7 |

Core commits after the split that contain code: 2,238. About 594 of them are
present. In `core_commits.tsv`: 1,014 missing, 575 partly present, 29 ported in
this branch, 26 checked and not ported (reason in the TSV).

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
in 2025. Patch-specific rows were resolved to the 1.12 state. Changes to
`flags_extra` after VMaNGOS renumbered it (2024), spell `customFlags` bits that
mean something else here, and script names Tortoise has no C++ script for were
rejected. In large migrations, single creatures or quests that Turtle had
changed were left out, and each update file lists them.

On top of that, the assembled update files were checked as a whole:

- **Gathering nodes are left to Turtle.** Turtle imported part of VMaNGOS's herb
  and ore rework under the same GUIDs and keeps its own node layout and pools.
  The later VMaNGOS node migrations (respawns, "Add Missing …", pooling per
  zone) only fit VMaNGOS's own state: replayed here they would have deleted
  about 12,000 nodes without replacing them.
- A spawn migration that deletes spawns but whose new spawns already exist in
  Turtle is left out. Spawns Turtle deleted on purpose are not re-added.
- The files were applied to a fresh copy, together and each on its own, and
  checked for new orphans (spawns without template, pool members without pool,
  waypoints, addons, links and event spawns without spawn). Migrations that
  would leave orphans were left out: they delete content VMaNGOS considers
  custom but Turtle still uses (Faerlina creature 533004, the Edge of Madness
  objects, the Un'Goro power crystal pools). Naxxramas as a transport was left
  out too.

Finally, the world server was started on copies of the database before and
after the update files, and the two startup logs were compared. That showed what
the row checks missed, and `20261206120400_world.sql` repairs it:

- VMaNGOS moved many NPCs and objects from C++ scripts to database scripts
  (Magmadar, Gandling, the Alterac Valley commanders, the escort quests of Mist
  and Corporal Keeshan, the Heart of Hakkar and Stormwind "The Attack!" events,
  Archaedas, the Atal'ai statues, …). Tortoise still runs them in C++, so those
  migrations are reverted whole, as are migrations that assign C++ scripts
  Tortoise lacks. Switching `generic_spell_ai` to creature spell lists is kept:
  Tortoise's default AI reads spell lists.
- Migrations that use VMaNGOS's cyclic movement generator, remove the custom
  creatures 988001–988006 Turtle still uses, gate behaviour on condition type 24
  (patch in VMaNGOS, content phase in Tortoise, so yetis would always flee), or
  reference conditions, scripts and gossip menus the port left out are reverted
  whole (rogue trainer and Love is in the Air gossip, starting-area graveyards,
  trainer flags, quest 7961, Darkreaver, …). A missing condition is not
  harmless: the core ignores it, and the gated option or event becomes
  unconditional.
- 34 scripts started by `SCRIPT_COMMAND_START_SCRIPT` were ported into
  `event_scripts`, where VMaNGOS kept them in 2020; they now sit in
  `generic_scripts`, where Tortoise (and VMaNGOS today) reads them.
- Single rows are restored where only part of a large migration was wrong
  (broadcast text chat types, the Cat Figurine and another object turned into
  chests without loot, a condition and a waypoint script Turtle content uses).

Reverting a migration restores every row it touched to the state before
`20261206120000`, which also undoes later backported changes to those rows.
After the repair, the startup log shows no new errors compared with the database
before the update; what remains is warnings VMaNGOS logs too (waypoint paths
started by scripts, threat and proc notes, unused leftover rows).
`tools/startup_compare.md` in `vmangos_backport/` describes the setup.

Net effect on spawns, after the repair: 2 creatures and 1 gameobject fewer
(VMaNGOS corrections), 83 new pools, about 7,300 new waypoints.

Three earlier fixes needed their C++ part too: Urok Enforcers, Hex of Jammal'an,
Razzashi Serpent.

The update files in `sql/database_updates/world/`:

| File | Content | Can be dropped alone |
| --- | --- | --- |
| `20261203120000_world.sql`, `…120100…`, `…200000…` | First round (91 migrations) | no |
| `20261206120000_world.sql` | Creature AI, scripts, quests, gossip, vendors, loot (225 migrations) | no |
| `20261206120100_world.sql` | Spawns, waypoints, pools (59) | yes |
| `20261206120200_world.sql` | Balance-relevant template and spell data: attack speeds, gold drops, levels, factions, threat (40) | yes |
| `20261206120300_world.sql` | Translations (27) | yes |
| `20261206120400_world.sql` | Repair after the startup-log check (44 migrations reverted, scripts moved to `generic_scripts`, single rows) | no, unless all four above are dropped |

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
- [x] realmd: ban and IP lock checks on reconnect: 3c66e9056
- [x] crashes and races: cell guid guards while loading grids: 963be40a6, 0a85bfe70
- [x] memory leaks of spell mods and aura scripts: ed2da0582
- [x] Whitemane and Mograine respawn exploit: 961832a32
- [x] chests: no aggro from sapped mobs (033b4dca0), respawn 5 min after a
  partial loot (8dc3d4541)
- [x] creatures flee in a random direction: 9839bd2e2

Checked and not ported (details in `core_commits.tsv`): 6da41d495, a87eb41ea,
fa66075c2 (Tortoise is not affected), e876cbab3 (large realmd rewrite),
b58d6a1f7, f9686f443, f6371ac4f, 3d8a13bca, fe1699bf1, f90b7a63b (not affected
or already present), 34f232881, bf8d6ad13, 5887d67fe, 2add4aa2e, d2a9e2c6d,
165377484, 2ab471ee3, 29fb21c57, 8d5055238, 57c09afa7, and the large reworks
7ae72b32e/c02ddcffa (blink), 2ba8c25a7 (chest aggro), 81d9bceb5 (Razorgore),
19a77eb11 (BWL suppression devices), 8be68dadc (Gordok tribute).

Still open:
- [ ] e876cbab3: realmd brute-force throttling, if the server is ever reachable
  from outside the SSH tunnel
- [ ] the rest of `core_commits.tsv` (1,014 missing, 575 partly present); most
  are older-patch support, refactors, or class mechanics that would clash with
  Turtle's 1.18 class changes

Probably not worth porting:
- support for older clients and patch progression (1.2–1.11 behaviour),
  Warden, locale conversions, partybots and battlebots, the IO and packet
  refactors;
- class mechanics such as crit and dodge per agility, the melee attack table
  and spell mod order. They are likely to clash with Turtle's 1.18 class
  changes.

### World database

- [ ] **"Turtle changed the rows" (179 open):** only worth a look where the
  Turtle change looks accidental.
- [ ] **Schema differences (200):** these need the matching core feature first
  (static flags, `display_scale`, spell lists by build, creature class level
  stats, …). Filter `db_migrations.tsv` on `schema differs`.
- [ ] **Tool limitation (8):** the checker could not rewrite these; a manual
  look may port them.
- Gathering nodes (224) are left to Turtle on purpose.
