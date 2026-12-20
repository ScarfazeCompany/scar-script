# ============================================================
# ScarScript All-in-One Benchmark Creator + Runner (BOM-free)
# Usage: .\setup_and_run_benchmarks.ps1
# ============================================================

param(
    [string]$CompilerCmd = "scar",
    [string]$BuildArg    = "build",
    [int]$WarmupRuns     = 1,
    [int]$MeasureRuns    = 5
)

$ErrorActionPreference = "Continue"
$utf8NoBom = New-Object System.Text.UTF8Encoding($false)

function Write-Utf8NoBom {
    param([string]$Path, [string]$Content)
    $fullPath = Join-Path $PWD $Path
    [System.IO.File]::WriteAllText($fullPath, $Content, $utf8NoBom)
}

# 1. Create all 8 .scar benchmark files (BOM-free UTF-8)
$Files = @{
    "01_loop.scar" = @'
mut sum = 0
for i in 1..10000000 {
    sum = sum + i
}
print("Sum: {sum}")
'@

    "02_float_math.scar" = @'
mut acc = 1.0
for i in 1..10000000 {
    val x = math.sqrt(i + 1.0)
    acc = acc + (x * 0.000001)
}
print("FloatAcc: {acc}")
'@

    "03_primes_100k.scar" = @'
mut count = 0
for n in 2..100000 {
    mut is_prime = true
    mut d = 2
    for d * d <= n {
        if n % d == 0 {
            is_prime = false
            break
        }
        d = d + 1
    }
    if is_prime {
        count = count + 1
    }
}
print("Primes100k: {count}")
'@

    "04_collatz_1m.scar" = @'
mut total_steps = 0
for n in 1..1000000 {
    mut current = n
    for current > 1 {
        if current % 2 == 0 {
            current = current / 2
        } else {
            current = current * 3 + 1
        }
        total_steps = total_steps + 1
    }
}
print("CollatzSteps: {total_steps}")
'@

    "05_primes_500k.scar" = @'
mut count = 0
for n in 2..500000 {
    mut is_prime = true
    mut d = 2
    for d * d <= n {
        if n % d == 0 {
            is_prime = false
            break
        }
        d = d + 1
    }
    if is_prime {
        count = count + 1
    }
}
print("Primes500k: {count}")
'@

    "06_mandelbrot.scar" = @'
val width = 400
val height = 400
val max_iter = 50
mut checksum = 0

for py in 0..height {
    val y0 = (py * 2.4 / height) - 1.2
    for px in 0..width {
        val x0 = (px * 3.5 / width) - 2.5
        mut x = 0.0
        mut y = 0.0
        mut iter = 0
        for (x * x + y * y <= 4.0) and (iter < max_iter) {
            val xtemp = (x * x) - (y * y) + x0
            y = (2.0 * x * y) + y0
            x = xtemp
            iter = iter + 1
        }
        checksum = checksum + iter
    }
}
print("MandelbrotChecksum: {checksum}")
'@

    "07_monte_carlo_pi.scar" = @'
mut inside = 0
val samples = 10000000
for i in 1..samples {
    val rx = math.rand(0, 10000)
    val ry = math.rand(0, 10000)
    val x = rx / 10000.0
    val y = ry / 10000.0
    if (x * x) + (y * y) <= 1.0 {
        inside = inside + 1
    }
}
print("MonteCarloInside: {inside}")
'@

    "08_billion_loop.scar" = @'
mut sum = 0
for i in 1..1000000000 {
    sum = sum + 3
}
print("BillionSum: {sum}")
'@
}

Write-Host "Creating BOM-free .scar benchmark files..." -ForegroundColor Cyan
foreach ($entry in $Files.GetEnumerator()) {
    Write-Utf8NoBom -Path $entry.Key -Content $entry.Value
}

# 2. Build and run each benchmark
$OutDir = Join-Path $PWD "bin"
if (!(Test-Path $OutDir)) { New-Item -ItemType Directory -Path $OutDir | Out-Null }

$cpu = (Get-CimInstance Win32_Processor).Name
$ram = [math]::Round((Get-CimInstance Win32_ComputerSystem).TotalPhysicalMemory / 1GB, 2)
$os  = (Get-CimInstance Win32_OperatingSystem).Caption

Write-Host "`n=== ScarScript Benchmark Suite ===" -ForegroundColor Cyan
Write-Host "CPU: $cpu | RAM: $ram GB | OS: $os"
Write-Host "Runs: $WarmupRuns warmup + $MeasureRuns measured (median reported)`n"

$Results = @()
$OrderedNames = $Files.Keys | Sort-Object

foreach ($file in $OrderedNames) {
    $baseName = [System.IO.Path]::GetFileNameWithoutExtension($file)
    $exePath  = Join-Path $OutDir "$baseName.exe"
    if (Test-Path $exePath) { Remove-Item $exePath -Force }

    Write-Host "Building $file ..." -NoNewline
    $buildOutput = & $CompilerCmd $BuildArg $file -o $exePath 2>&1
    $swBuild = [System.Diagnostics.Stopwatch]::StartNew()
    if (!(Test-Path $exePath)) {
        # Retry once with explicit timing capture if first check had no binary
        $swBuild.Restart()
        $buildOutput = & $CompilerCmd $BuildArg $file -o $exePath 2>&1
        $swBuild.Stop()
    } else {
        $swBuild.Stop()
    }

    if (!(Test-Path $exePath)) {
        $errLine = ($buildOutput | Select-Object -Last 1)
        Write-Host " FAILED ($errLine)" -ForegroundColor Red
        $Results += [PSCustomObject]@{
            Benchmark    = $baseName
            Status       = "BUILD_FAIL"
            "Median (ms)"= ""
            "Median (s)" = ""
            "Build (s)"  = ""
            "Size (KB)"  = ""
            Output       = ($errLine | Out-String).Trim()
        }
        continue
    }

    # Measure cold build cleanly on a fresh output file
    $probeExe = Join-Path $OutDir "$baseName.probe.exe"
    if (Test-Path $probeExe) { Remove-Item $probeExe -Force }
    $buildMs = (Measure-Command {
        & $CompilerCmd $BuildArg $file -o $probeExe | Out-Null
    }).TotalMilliseconds
    if (Test-Path $probeExe) { Remove-Item $probeExe -Force }

    Write-Host " OK (build ~$([math]::Round($buildMs / 1000, 1))s)" -ForegroundColor Green

    for ($w = 1; $w -le $WarmupRuns; $w++) {
        & $exePath | Out-Null
    }

    $timesMs = @()
    $lastOutput = ""

    for ($r = 1; $r -le $MeasureRuns; $r++) {
        $sw = [System.Diagnostics.Stopwatch]::StartNew()
        $out = & $exePath 2>&1
        $sw.Stop()

        $timesMs += $sw.Elapsed.TotalMilliseconds
        $lastOutput = ($out | Out-String).Trim()
    }

    $sorted = $timesMs | Sort-Object
    $medianMs = $sorted[[math]::Floor($sorted.Count / 2)]
    $sizeKB = [math]::Round((Get-Item $exePath).Length / 1KB, 1)

    $Results += [PSCustomObject]@{
        Benchmark    = $baseName
        Status       = "OK"
        "Median (ms)"= [math]::Round($medianMs, 2)
        "Median (s)" = [math]::Round($medianMs / 1000.0, 3)
        "Build (s)"  = [math]::Round($buildMs / 1000.0, 1)
        "Size (KB)"  = $sizeKB
        Output       = $lastOutput
    }
}

Write-Host "`n=== Results ===" -ForegroundColor Cyan
$Results | Format-Table -AutoSize

$Results | Export-Csv -Path ".\benchmark_results.csv" -NoTypeInformation

# 3. Generate BENCHMARKS.md report
$mdLines = @(
    "# ScarScript v1.0.3 Benchmark Report",
    "",
    "- **Generated:** $(Get-Date -Format 'yyyy-MM-dd HH:mm')",
    "- **CPU:** $cpu",
    "- **RAM:** $ram GB",
    "- **OS:** $os",
    "- **Method:** `scar build` (Go-transpiled native binary), $WarmupRuns warmup + $MeasureRuns measured runs (median runtime; cold build time shown separately)",
    "",
    "| Benchmark | Status | Median (ms) | Median (s) | Build (s) | Size (KB) | Output |",
    "|---|---|---:|---:|---:|---:|---|"
)

foreach ($row in $Results) {
    $cleanOut = ($row.Output -replace '\|', '/') -replace '\r?\n', ' '
    $mdLines += "| $($row.Benchmark) | $($row.Status) | $($row.'Median (ms)') | $($row.'Median (s)') | $($row.'Build (s)') | $($row.'Size (KB)') | $cleanOut |"
}

Write-Utf8NoBom -Path "BENCHMARKS.md" -Content ($mdLines -join "`r`n")
Write-Host "`nSaved benchmark_results.csv and BENCHMARKS.md" -ForegroundColor Green