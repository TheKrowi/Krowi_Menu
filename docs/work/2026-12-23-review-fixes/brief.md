# Brief: Refreshing a dropdown writes no field onto Blizzard's lists
Asked by Krowi. Source: a review of the addons on 2026-12-23, asked for together with its fixes.
Status: done, signed (agent, 2026-12-23)

## What you want and why
On the Classic clients, refreshing a dropdown wrote `numButtons` onto Blizzard's own dropdown lists. Addon code never writes onto Blizzard's frames. This removes the library's own write; Blizzard's dropdown code, run by the library, still writes the same field, so it is no cure for taint.

## Done when
1. A refresh writes nothing onto `DropDownList<n>`. Evidence: `repro.lua`.
2. Menus and dropdowns still work on the Classic path. Evidence: in game on Mists, through Krowi_AchievementFilter.

## Root cause
`Krowi_Menu.lua`, `lib:UIDropDownMenu_Refresh`: `listFrame.numButtons = listFrame.numButtons or 0`.

## Decisions
None for Krowi: each fix makes the addon do what its own text already says. Decided by the session, because each keeps the change small or does what the game already does:
- A fix merges when it ran in game; a part of it that could not be reached there is proven by its test alone, and *Done when* says so.
- Only the field on the list itself is this work; what a refresh does with the list's buttons is unchanged.

Brief check: 2026-12-23, Sonnet, 10 cases, 0 conflicts, 1 gaps: each fixed in the text or answered under *Decisions*. Run again on the revised text: 9 cases, 0 conflicts, 0 gaps

## Rollout
1. A pull request into `main`, merged by the session once the review is clean.
2. The release, later and on Krowi's go.

## Undo
Revert the PR's merge commit on `main`. Nothing is live for players until a release; a local client gets the old code back with `Deploy.ps1`.

## Areas of concern
- Data leaving the machine, money, live devices, anything irreversible: none in the rollout.
- Taint: one write to a Blizzard frame less, no more than that. Embedded library: decided by the session, the main minor goes from 1 to 2, so this copy replaces an older one.
- Every client the TOC claims, other addons on the same frames, saved variables, locales, data snapshots: checked, no change beyond what is named above; no text shown in game changes.

### Rules nothing enforces
The review before the merge.

## Needs you
None now. The release is asked for when it is next.

## Out of scope
- The library's release and the submodule bump in each addon that embeds it, all of them in one go. Players get the fix only after both.