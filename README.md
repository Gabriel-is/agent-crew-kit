# agent-crew-kit

Templates and one script for running **many parallel Claude Code sessions on one codebase** without them colliding, freezing your machine or losing work when you hit the usage cap.

It's the free starter kit from *One builder, a dozen agents*, a field guide to how I ship a real desktop app (scrub, a Rust video player) with a coordinator session and a dozen feature sessions running at once. Every rule here came from something that actually broke.

## What's inside

| File | What it's for |
|---|---|
| [`templates/session-brief.md`](templates/session-brief.md) | Shared rules for every session, plus a per-session brief: one-line goal, state of the code, files to read, steps, what "done" means. Paste it as a session's first message. |
| [`templates/NEXT.md`](templates/NEXT.md) | A hand-off note each session keeps current, so a fresh session can pick up after a reset or usage cap without asking anything. |
| [`scripts/build-turn.ps1`](scripts/build-turn.ps1) | Lets at most 2 `cargo` builds run at once across the whole PC, at below-normal priority. Twelve sessions compiling at once will otherwise peg every core. |
| [`scripts/build-turn.sh`](scripts/build-turn.sh) | The same for Linux and macOS: two `flock` slots, `nice -n 10`, 4 jobs each. macOS needs `flock` from Homebrew. Set `BUILD_TURN_DIR` to change where the lock files live. |
| [`conventions/bus-and-locks.md`](conventions/bus-and-locks.md) | How sessions talk: messages, memories and locks with TTLs, for shared resources like a GPU or a test device. |
| [`checklist.md`](checklist.md) | Checklist for starting a multi-session project: machine, repo, coordination, the human's job, after each release. |

## Quick start

1. Copy `scripts/build-turn.ps1` to a data drive (e.g. `D:\dev\`) and rename the semaphore to your project.
2. Fill in the rules block of `templates/session-brief.md` once for your project.
3. For each feature session, add one brief block and paste rules + brief as its first message.
4. Add `NEXT.md` to `.git/info/exclude` so it never gets committed.
5. Name one session the coordinator: it owns versions, builds and releases. Everyone else reports to it.

## The guide

The kit is the "what". The field guide is the "why" and "how": ten chapters, each starting from a real failure (version collisions, nine builds freezing the desktop, a session reverting another's work, the system drive filling to 0 bytes), then the rule, then exactly how to apply it. It closes with the real numbers from scrub.

**[The guide](https://polar.sh/tobe)** · pay what you want, from $9. Launching December 2026. Star or watch this repo to hear when it's out.

## License

AGPL-3.0. Use it and change it; share your changes under the same license.
