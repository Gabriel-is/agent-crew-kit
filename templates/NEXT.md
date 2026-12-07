# NEXT (<session name>) - updated <YYYY-MM-DD HH:MM>

## Done
- <item> (commit <hash>, pushed to wip/<name>)

## Half-done
- <item>: <what works>, <what doesn't>. File: <path>, <function or line>

## Exact next step
<One concrete action a fresh session can start on without asking anything.>

## Resume
cd D:\dev\wt\<name>
$env:CARGO_TARGET_DIR = "D:\dev\cargo\<name>"
D:\dev\build-turn.ps1 test -p <crate> <filter>

## Waiting on
- Coordinator: <...or nothing>
- Human: <decision> (defaulting to <value> until told otherwise)

## Notes for after a reset
- <anything non-obvious: a flaky test, a lock you hold, a device that must be on>
