
# ScarScript v2.0.0 — Engineering Roadmap & Compiler Architecture Transition

<p align="center">
  <strong>From Go-Based Transpilation to Native Rust + LLVM Compilation</strong>
</p>

---

## Overview

ScarScript began with a clear goal: combine clean, developer-friendly, Express-like syntax with static type safety, strict compile-time checks, and native execution speed.

Built and maintained independently as a solo engineering project from Pakistan, ScarScript has reached **`v1.0.3`** using a **Go-based compiler/transpiler architecture**.

This approach successfully established the language syntax, type inference, `Option`/`Result` safety model, module system, and Language Server Protocol (LSP) tooling.

This document outlines the complete engineering roadmap from **`v1.0.4` through `v1.0.9`**, followed by the ground-up **`v2.0.0` rewrite in Rust + LLVM**.

---

## Why Move From Go Transpilation to Rust + LLVM?

The Go backend allowed rapid prototyping and fast native builds during the `v1.0.x` era. However, taking ScarScript to its next stage requires removing intermediate-language constraints.

### 1. Zero Intermediate Dependency

Eliminating Go as a compilation target means ScarScript will no longer rely on an external language toolchain or runtime conventions to emit binaries.

### 2. Direct Native Code Generation (LLVM)

Compiling ScarScript AST/IR directly into **LLVM IR** unlocks industry-grade optimization passes, direct control over calling conventions, and native multi-architecture code generation:

- `x86_64`
- `ARM64`
- `WebAssembly (WASM)`

### 3. Full Control Over Memory & Safety Guarantees

Writing the compiler in **Rust** provides deterministic memory management, strict compile-time guarantees inside the compiler itself, and total freedom to define ScarScript's own:

- Memory layout
- Error-handling ABI
- Ownership model
- Runtime boundaries

### 4. Tighter Low-Level & Systems Integration

Direct native compilation makes interfacing with low-level libraries, cryptographic storage engines (such as **VexarC**), and C ABI headers clean and predictable.

---

# Phase 1: Stabilizing the Language
### `v1.0.4` – `v1.0.9` (Go Compiler)

Before writing a single line of the LLVM backend, the language design itself must be battle-tested and frozen.

Rewriting a compiler while language semantics are still shifting slows down progress and introduces unnecessary complexity.

During **`v1.0.4` to `v1.0.9`**, development on the current Go-based compiler will focus on the following areas.

## 1. Completing Core Language Constructs

- Adding expression-level `match`.
- Refining pattern-matching ergonomics.
- Tightening type-inference edge cases.
- Improving compile-time semantic validation.
- Ensuring consistent language behavior.

## 2. Standard Library & Module Polish

Expanding and hardening core zero-dependency modules:

- `math`
- `file`
- `sys`
- `time`

Additional improvements:

- Circular-dependency detection.
- Module-resolution validation.
- Import consistency.
- Standard library reliability.

## 3. LSP & Developer Experience

Improving the Language Server Protocol (LSP) implementation:

- Better compiler diagnostics.
- More accurate hover types.
- Improved editor feedback.
- Better `.scar` project support.
- More useful syntax and type errors.

## 4. Conformance Test Suite (`v1.0.9` Freeze)

A comprehensive `.scar` test suite will be established to verify:

- Valid syntax.
- Invalid syntax.
- Type-checking behavior.
- Type-inference behavior.
- Borrow and safety rules.
- `Option`/`Result` behavior.
- Module imports.
- Expected program outputs.
- Compile-time error messages.

**The `v1.0.9` conformance suite will become the verification contract for the entire `v2.0.0` compiler rewrite.**

---

# Phase 2: The Ground-Up Rewrite
### `v2.0.0` — Rust + LLVM

Once **`v1.0.9`** is complete and the language specification is locked, development will officially transition to **`v2.0.0`**.

This will be a brand-new compiler built from scratch in **Rust**, using **LLVM** as its native code-generation infrastructure.

The objective is to eliminate the Go-based compilation architecture and establish a direct native compilation pipeline.

## Planned Compiler Architecture

```text
ScarScript Source (.scar)
        |
        v
  Lexer & Parser (Rust)
        |
        v
  Typed AST & Semantic Analyzer
  (Strict Compile-Time Checks)
        |
        v
  Scar IR
  (Ownership, Safety & Control-Flow Verification)
        |
        v
  LLVM IR Codegen
  (Inkwell / LLVM)
        |
        v
  Native Machine Binary
        |
        +------ Windows
        |
        +------ Linux
        |
        +------ macOS
        |
        +------ WebAssembly
```

---

# v2.0.0 Development Milestones

The Rust + LLVM compiler will be developed incrementally through the following milestones.

## v2.0.0-alpha.1

**Scope: Compiler Foundation**

Deliverables:

- Rust-based lexer.
- Recursive-descent parser.
- Initial Abstract Syntax Tree (AST).
- Source-location tracking.
- Human-readable compiler diagnostics.
- Basic error reporting.

## v2.0.0-alpha.2

**Scope: Semantic Analysis**

Deliverables:

- Static type checker.
- Semantic verification.
- Unused-variable analyzer.
- Dead-code analyzer.
- Compile-time validation passes.
- Type-inference implementation.

## v2.0.0-alpha.3

**Scope: Initial LLVM Backend**

Deliverables:

- LLVM IR generation.
- Core primitive types.
- Function compilation.
- Conditional control flow.
- Loop compilation.
- Standalone native executable generation.

## v2.0.0-beta.1

**Scope: Full Core Language Support**

Deliverables:

- Struct support.
- `Option` implementation.
- `Result` implementation.
- Expression-level `match`.
- Pattern matching.
- Multi-file module imports.
- Expanded semantic verification.

## v2.0.0-beta.2

**Scope: Native Integration & Compatibility**

Deliverables:

- Native standard library bindings.
- Cross-platform compilation.
- Improved runtime integration.
- Platform-specific backend validation.
- Complete `v1.0.9` conformance test suite compatibility.

**Target:** Pass 100% of the established `v1.0.9` conformance tests.

## v2.0.0 Stable

<sub>Production Release</sub>

The official production release of the self-contained Rust + LLVM ScarScript compiler.

Key objectives:

- Complete Rust-based compiler architecture.
- Direct LLVM IR code generation.
- Native executable generation.
- Zero Go compiler dependency.
- Stable core language implementation.
- Verified language conformance.
- Production-ready compiler diagnostics.
- Cross-platform compilation support.

---

# Solo Engineering Commitment & Transparency

ScarScript is built independently without a large corporate engineering team.

As a solo engineering project, transparency, consistency, and verifiable progress remain important development principles.

## 1. Proof Over Hype

Every major milestone in the `v1.0.x` → `v2.0.0` journey will be backed by:

- Public GitHub commits.
- Reproducible benchmarks.
- Working compiler releases.
- Verifiable feature implementations.
- Documented engineering progress.

The focus is on delivering working software rather than making unsupported performance or capability claims.

## 2. Documentation & Website Cadence

Core compiler engineering takes top priority.

Website updates, language documentation, and the complete reference documentation will roll out alongside major stability milestones.

The goal is to keep documentation aligned with the actual capabilities of the compiler.

## 3. Independent Development

ScarScript is an independently maintained project built through continuous development, experimentation, testing, and architectural improvements.

Progress will be shared openly through the project's public repositories and release history.

---

# Follow & Contribute

Interested in compiler design, Rust, LLVM, programming language development, or developer tooling?

You are welcome to follow ScarScript's development, test releases, report bugs, and contribute feedback.

### Official Links

- **Repository:** https://github.com/ScarfazeCompany/scar-script
- **Website:** https://scarscript.scarfaze.com
- **Releases:** https://github.com/ScarfazeCompany/scar-script/releases
- **Issues:** https://github.com/ScarfazeCompany/scar-script/issues

If you are interested in the future of ScarScript:

- Star the GitHub repository.
- Test the latest compiler releases.
- Report bugs and unexpected behavior.
- Suggest language improvements.
- Share feedback on the compiler architecture.
- Follow upcoming Rust + LLVM development milestones.

---

## Final Vision

ScarScript's journey is not simply about changing its implementation language.

It is about evolving from a Go-based compiler prototype into a fully independent, native compilation ecosystem.

**`v1.0.x`** establishes and stabilizes the language.

**`v2.0.0`** rebuilds its compiler architecture around Rust and LLVM.

One language. One independent compiler. Direct native code generation.

**Built independently. Engineered with purpose. Developed in public.**

---

<p align="center">
  <strong>ScarScript — The Next Generation of Native Compilation.</strong>
</p>
