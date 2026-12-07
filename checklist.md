# Checklist for starting a multi-session project

**Machine**

- [ ] Data drive chosen; `D:\dev\wt`, `D:\dev\cargo`, `D:\dev\scratch` created.
- [ ] System drive excluded from every default: temp, scratchpad, app caches.
- [ ] build-turn script installed and tested with three simultaneous calls (the third must wait).
- [ ] Shared resources identified (GPU, devices, deploy targets) and given lock names.

**Repo**

- [ ] Shared branch named; everyone rebases onto it.
- [ ] Areas mapped to sessions so two sessions rarely touch the same files.
- [ ] `NEXT.md` in `info/exclude`.
- [ ] CI builds every platform you ship, on every push.
- [ ] Release channels set up: latest (pre-release) and stable.
- [ ] Release-notes template has a `## Known issues` section.

**Coordination**

- [ ] Coordinator session named and briefed with the release job.
- [ ] Bus available: messages, memories, locks. A folder is fine to start.
- [ ] Status board with one writer (the coordinator).
- [ ] Shared rules file written; one editor.
- [ ] Each feature session has a brief: one-line goal, state of the code, files to read, steps, done means, later, who to coordinate with.
- [ ] Big or uncertain briefs ask for a plan ending in one question, and the plan gets an adversarial review from a different model before building.

**Human**

- [ ] Decisions the human keeps: money, accounts, product direction, taste, deletions, anything public.
- [ ] Everything else delegated, including commits, merges and CI fixes.
- [ ] Hand-test asks come one feature at a time, with steps and expected results.
- [ ] Stable only after the human's hand test.

**After each release**

- [ ] Coordinator tells the site session what's new.
- [ ] Marketing interviews each session that shipped, with the off-record list attached.
- [ ] Known issues updated on every affected release.

**Before running usage hard**

- [ ] Every session and subagent briefed on WIP every 20 minutes to `wip/<name>`, plus `NEXT.md`.
- [ ] Coordinator's own `NEXT.md` current.
