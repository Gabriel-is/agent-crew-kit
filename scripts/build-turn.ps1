# build-turn.ps1: at most 2 cargo runs at once on this PC, at low CPU priority,
# so the desktop and playback stay smooth.
# Usage (PowerShell):  D:\dev\build-turn.ps1 test --release -p myapp
#        (bash):       powershell -NoProfile -File 'D:\dev\build-turn.ps1' build --release -p myapp
# Set CARGO_TARGET_DIR as usual before calling. Exit code is cargo's.
$sem = New-Object System.Threading.Semaphore(2, 2, 'Global\myapp-cargo-builds')
Write-Host "build-turn: waiting for a build slot..."
[void]$sem.WaitOne()
try {
    if (-not $env:CARGO_BUILD_JOBS) { $env:CARGO_BUILD_JOBS = '4' }
    Write-Host "build-turn: building (cargo $args)"
    $p = Start-Process cargo -ArgumentList $args -NoNewWindow -PassThru
    try { $p.PriorityClass = 'BelowNormal' } catch {}
    # Child rustc processes inherit the priority class from cargo.
    $p.WaitForExit()
    $code = $p.ExitCode
} finally {
    [void]$sem.Release()
}
exit $code
