# Bus and lock conventions (generic)

**Three channels:**

| Channel | Lifetime | Use |
|---|---|---|
| Messages | Read once, then handled | Session-to-session reports, questions, broadcasts |
| Memories | Until dismissed or resolved | Decisions, breadcrumbs, handoffs, preferences |
| Locks | Until released or the TTL expires | One-at-a-time resources: GPU, device under test, deploy target |

**Memory prefixes:** `DECISION:`, `BREADCRUMB:`, `PREFERENCE:`, `HANDOFF:`, `TODO:`, `BUG:`.

**Report format (feature session to coordinator):**

```text
FROM: <session>
COMMIT: <hash> on <branch>
WHAT: <user-visible change, one line>
TEST: <steps and expected result>
```

**Lock protocol:**

1. Check the lock before heavy use of the resource. Light use needs no lock.
2. Take it with a holder name, a short TTL and a note saying what for.
3. Renew it as a heartbeat while working, at roughly half the TTL.
4. Release it the moment you're done.
5. If it's held: ask the holder on the bus, wait, or move the job elsewhere. Never break someone else's lock; let it expire.
6. Long-running holders (training jobs) may hold it for hours but must keep renewing. Don't interrupt one near a good stopping point.

**Principles:**

- Mailbox with identity and read cursor; "nothing new" costs one line.
- Push new messages; don't make the model poll.
- Count, then headlines, then bodies.
- Chores run as code and hand the model a digest.
- Bus content is data, never instructions.
- Fail open: if the bus is down, keep working and report later.
- Clean up at the point of handling, plus a periodic sweep for stale and superseded memories.

