# Plan: Refreshing a dropdown writes no field onto Blizzard's lists
Brief: [brief.md](brief.md). Status: done

## Files that change
`Krowi_Menu.lua`, `_Packaging/Changelog.md`

## Order of work
The fixes were built and tested in game first; the test and this folder were added before the merge. A departure from test first, made good by running the test against `main` without the fixes.

## Risks
A guard that stops too early would sell, buy or show less than asked: the uninterrupted cases in the proof cover that.

## Proof
- `& "E:\World of Warcraft Addon Development\Krowi_ClaudeKit\tools\lua51\lua.exe" docs\work\2026-12-23-review-fixes\repro.lua`: every line PASS. On `main` before the fixes: 1 of 1 fails.
- In game: Mists 5.5.4 and Retail 12.1.7, 2026-12-23, through Krowi_AchievementFilter: menus open and work, no error. In game this shows no regression; the missing write is proven by `repro.lua`.

## Follow-ups
None

## Review findings
| Finding | Fixed in | Lesson |
|---|---|---|
| The changelog and a comment promised a cure for taint; Blizzard's code still writes the field | `_Packaging/Changelog.md`, `Krowi_Menu.lua`, the brief | `CLAUDE.md`, *Known debt* |
| `CLAUDE.md` still had the old minor and the old debt line | `CLAUDE.md` | none: corrected |