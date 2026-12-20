# ScarScript Performance & Stress Test Benchmark Report

- **Date:** December 20, 2026
- **Compiler Version:** ScarScript `v1.0.3` (Go-transpiled to standalone native `.exe` binaries via `scar build`)
- **Target Architecture:** `windows/amd64` (64-bit)
- **Hardware Environment:** Intel Core i5-4570 @ 3.20GHz (4 Cores, Haswell), 7.95 GB RAM, Microsoft Windows 10 Pro
- **Measurement Tool:** PowerShell (`System.Diagnostics.Stopwatch`) — 1 warm-up run discarded, **median of 5 measured runs** reported (pure binary execution time, excluding compile time)

---

## Executive Summary

ScarScript (a statically typed, compiled programming language built in Pakistan by Team Scarfaze) was evaluated across 8 CPU, FPU (Floating-Point Unit), and algorithmic stress tests using `v1.0.3`. Every `.scar` test program was compiled ahead-of-time via `scar build` into a standalone native Windows executable (`.exe`) to isolate and measure pure runtime execution speed without compilation overhead.

The results demonstrate fast, predictable native execution even on modest, decade-old quad-core Haswell hardware—completing 10 million loop iterations in **12.13 ms**, 131.4 million dynamic Collatz steps in **226.93 ms**, and a 1-billion-iteration stress test in **318.18 ms**, while keeping incremental build times at **~0.7 s** and standalone binary sizes around **2.5 MB**.

---

## Benchmark Results Summary

| # | Benchmark Test | Workload / Scale | Median Time (ms) | Median Time (s) | Build Time (s) | Binary Size (KB) | Verified Output | Primary Focus |
|---:|---|---|---:|---:|---:|---:|---|---|
| 1 | `01_loop` | 10,000,000 iterations | **12.13 ms** | 0.012 s | 0.7 s | 2530.5 KB | `Sum: 50000005000000` | Baseline loop & accumulator |
| 2 | `02_float_math` | 10,000,000 `dec` + `math.sqrt` ops | **51.19 ms** | 0.051 s | 0.7 s | 2530.0 KB | `FloatAcc: 21082.85580999727` | 64-bit FPU performance |
| 3 | `03_primes_100k` | 2 to 100,000 nested modulo checks | **34.71 ms** | 0.035 s | 0.7 s | 2530.0 KB | `Primes100k: 9592` | Nested loops & integer `%` |
| 4 | `04_collatz_1m` | 1 to 1,000,000 (131.4M steps) | **226.93 ms** | 0.227 s | 0.7 s | 2530.5 KB | `CollatzSteps: 131434424` | Dynamic branching (`if`/`else`) |
| 5 | `05_primes_500k` | 2 to 500,000 nested checks | **232.44 ms** | 0.232 s | 0.7 s | 2530.0 KB | `Primes500k: 41538` | Heavy CPU integer division |
| 6 | `06_mandelbrot` | 400 × 400 grid (max 50 iter) | **16.42 ms** | 0.016 s | 0.7 s | 2531.0 KB | `MandelbrotChecksum: 2068128` | Deep nested FPU math |
| 7 | `07_monte_carlo_pi` | 10,000,000 random points | **410.71 ms** | 0.411 s | 0.7 s | 2566.0 KB | `MonteCarloInside: 7854226` (π ≈ 3.14169) | PRNG (`math.rand`) + circle math |
| 8 | `08_billion_loop` | 1,000,000,000 iterations (`+ 3`) | **318.18 ms** | 0.318 s | 0.7 s | 2530.5 KB | `BillionSum: 3000000000` | Extreme single-core throughput |

---

## Key Technical Highlights

- **~3.1 Billion Iterations/Second (Simple Loop):** Completed the 1-billion-iteration accumulator stress test (`BillionSum: 3000000000`) in **0.318 s** on a single core of an Intel Core i5-4570.
- **Sub-Second Heavy Algorithms:** Computed 131.4 million dynamic Collatz steps in **0.227 s**, found all 41,538 primes up to 500k in **0.232 s**, and ran a 10M-sample Monte Carlo Pi estimation (π ≈ `3.14169`) in **0.411 s**.
- **Zero External Runtime Dependencies:** Every compiled `.exe` ran standalone directly on Windows without requiring a virtual machine, bytecode interpreter, or separate runtime installation (average binary size: `~2.53 MB` due to the Go runtime prelude).
- **Fast Incremental Builds:** Warm builds via `scar build` completed in **~0.7 s** per benchmark file.
- **Verified Correctness:** All 8 benchmarks printed exact, non-eliminated outputs (`9592` primes, `41538` primes, `131434424` Collatz steps, `50000005000000` sum, and `3000000000` billion-loop sum) to prevent dead-code elimination skew.

---

## Methodology & Reproducibility

1. **Isolation:** Each `.scar` source file (saved as BOM-free UTF-8) was compiled ahead-of-time using `scar build <file.scar> -o bin\<name>.exe` into a standalone Windows executable.
2. **Timing:** Execution wall-clock time was measured using PowerShell's `System.Diagnostics.Stopwatch` over **1 warm-up run (discarded)** + **5 measured runs**, reporting the **median** runtime to minimize cache/OS noise.
3. **Architecture Note:** ScarScript `v1.0.3` transpiles `.scar` code into `.gen.go` and compiles via the Go toolchain. Planned **v2.0.0** roadmap targets a native **Rust + LLVM** backend for tighter machine-code optimization, smaller binary sizes, and zero-GC runtime performance.

### Reproduce Locally (Windows / PowerShell)

```powershell
cd benchmarks
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
.\setup_and_run_benchmarks.ps1 -CompilerCmd "scar" -BuildArg "build"
