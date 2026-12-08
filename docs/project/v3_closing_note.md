# v3 closing note

*Written 2026-12-08. v3 is closed here and frozen on `main` (tag `v3-closed`). v4 starts on its own branch.*

## Status at closing

| Deliverable | State when v3 closed |
|---|---|
| Final report (Markdown + Word) | Complete; approved by the owner |
| Deck (`docs/5_share/final_deck.pptx`) | Content and 12 layouts accepted; export checked in LibreOffice only; still labelled *Draft for review* |
| Dashboard | **Partly complete, not finished.** Open on page 2: truncated result cells, clipped licence line, truncated station names, four labels (see `docs/5_share/dashboard_update_guide.md` §8) |
| Final verification, dry run, version-label removal | **Not done.** Stopped in favour of v4 |

## What v3 got right

- It caught v2's over-claims. v2 recommended a campaign at 22 stations and ranked options by size, assuming riders could be reached. v3 showed the station test failed (11.8% against a 15% pass mark), casual trips fell at 20 of those 22 stations, and the rush-hour window had been chosen after seeing the data.
- It reported trips, not riders, and kept both window results visible.

## What went wrong

1. **The work drifted from the stakeholder's need.** The charter asked for "evidence + ranked recommendation" so Lily could choose where and when to focus her first campaign (case question Q1: how members and casual riders ride differently). v3 answered a different question, whether the evidence justified a pilot, and concluded "gather prerequisites before selecting a pilot". That withheld the recommendation Lily needed, because the trip data could not prove conversion. Nobody had asked it to.
2. **Rigour was the only test.** The simulated reviews checked whether claims were overstated, not whether Lily could act on the result. With only that test, each round pushed the work towards saying less.
3. **Polish replaced progress.** After the decision, most effort went into wording, layout and display fixes with diminishing value. "Done" was never fixed for each deliverable, so the list of fixes kept growing.

## Why v4

v4 keeps the verified data (raw and cleaned tables, cleaning rules, `docs/2_prepare/data_notes.md`) and rebuilds the question, analysis and story from the stakeholder's decision. It uses fixed gates, a reviewer briefed to judge usefulness first and evidence second, and a done-definition set before building. v3 analysis files stay on `main` and are off-limits while v4 is built. They are opened only afterwards, to compare overlapping results as a replication check.
