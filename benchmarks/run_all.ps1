# ============================================
# ScarScript v1.0.3 Benchmark Runner
# Usage: .\run_all.ps1
# ============================================

param(
    [string]$CompilerCmd = "scar",
    [string]$BuildArg    = "build",
    [int]$WarmupRuns     = 1,
    [int]$MeasureRuns    = 5
)

$Benchmarks = @(
    "01_loop.scar",
    "02_float_math.scar",
    "03_primes_100k.scar",
    "04_collatz_1m.scar",
    "05_primes_500k.scar",
    "06_mandelbrot.scar",
    "07_monte_carlo_pi.scar",
    "08_billion_loop.scar"
)

$OutDir = ".\bin"
if (!(Test-Path $OutDir)) { New-Item -ItemType Directory -Path $OutDir | Out-Null }

$cpu = (Get-CimInstance Win32_Processor).Name
$ram = [math]::Round((Get-CimInstance Win32_ComputerSystem).TotalPhysicalMemory / 1GB, 2)
$os  = (Get-CimInstance Win32_OperatingSystem).Caption

Write-Host "=== ScarScript Benchmark Environment ===" -ForegroundColor Cyan
Write-Host "CPU: $cpu | RAM: $ram GB | OS: $os"
Write-Host "Runs: $WarmupRuns warmup + $MeasureRuns measured (median reported)`n"

$Results = @()

foreach ($file in $Benchmarks) {
    if (!(Test-Path $file)) {
        Write-Host "[SKIP] $file not found." -ForegroundColor Yellow
        continue
    }

    $baseName = [System.IO.Path]::GetFileNameWithoutExtension($file)
    $exePath  = Join-Path $OutDir "$baseName.exe"

    Write-Host "Building $file ..." -NoNewline
    $buildMs = (Measure-Command {
        & $CompilerCmd $BuildArg $file -o $exePath | Out-Null
    }).TotalMilliseconds

    if (!(Test-Path $exePath)) {
        Write-Host " FAILED!" -ForegroundColor Red
        continue
    }
    Write-Host " Done ($([math]::Round($buildMs, 1)) ms)" -ForegroundColor Green

    for ($w = 1; $w -le $WarmupRuns; $w++) {
        & $exePath | Out-Null
    }

    $timesMs = @()
    $lastOutput = ""

    for ($r = 1; $r -le $MeasureRuns; $r++) {
        $sw = [System.Diagnostics.Stopwatch]::StartNew()
        $output = & $exePath
        $sw.Stop()

        $timesMs += $sw.Elapsed.TotalMilliseconds
        $lastOutput = ($output | Out-String).Trim()
    }

    $sorted = $timesMs | Sort-Object
    $medianMs = $sorted[[math]::Floor($sorted.Count / 2)]
    $exeSizeKB = [math]::Round((Get-Item $exePath).Length / 1KB, 1)

    $Results += [PSCustomObject]@{
        Benchmark    = $baseName
        "Median (ms)"= [math]::Round($medianMs, 2)
        "Median (s)" = [math]::Round($medianMs / 1000.0, 3)
        "Build (ms)" = [math]::Round($buildMs, 1)
        "Size (KB)"  = $exeSizeKB
        Output       = $lastOutput
    }
}

$Results | Format-Table -AutoSize
$Results | Export-Csv -Path ".\benchmark_results.csv" -NoTypeInformation
Write-Host "Saved .\benchmark_results.csv" -ForegroundColor Green