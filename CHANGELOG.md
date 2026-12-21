# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.0.4] - 2026-12-21

### Fixed
- **Numeric literal lexing**: Added strict underscore validation for integer and decimal literals. Invalid forms such as trailing underscores, repeated underscores, and underscores without adjacent digits are now rejected with clear lexer errors.
- **Underscore normalization**: Integer and float literals with valid separators (for example `1_000` and `1_000.25_0`) are normalized before parsing.
- **Exported declaration checking**: Exported functions and variables are now fully checked by the semantic checker instead of only having their signatures/symbols registered during phase 1.

### Added
- Regression tests covering invalid numeric literals and exported declarations.

## [1.0.3] - 2026-11-23

### Added
- **Loop Control Flow**: `continue`, `break`, and `stop` keywords. Both `break` and `stop` map to the same loop-exit statement; `continue` skips to the next iteration. Clean semantic error when used outside a loop.
- **User-Defined Data Structures**: `struct Name { field: type, ... }` declarations, struct literal instantiation (`User { id: 1, name: "Zawiyar" }`), dot-access field reads, and field mutation via `mut` bindings. Validates required/unknown fields and type mismatches (incl. int→dec widening).
- **Type-Safe Error & Null Handling**: Built-in generics `Option<T>` (`Some`, `None`, `isSome`, `isNone`, `unwrap`, `unwrapOr`) and `Result<T, E>` (`Ok`, `Err`, `isOk`, `isErr`, `unwrap`, `unwrapErr`, `unwrapOr`). Emits zero-overhead `ScarOption[T]` / `ScarResult[T, E]` Go generic helpers in the generated prelude.
- **File-Based Module System**: `import { ... } from "./path.scar"` with `export` modifier; relative module resolution, export validation, and circular-dependency detection.

### Technical Details
- Lexer/Token: new keyword tokens (`struct`, `continue`, `break`, `stop`, `export`, `import`, `from`); generic constructors (`Some`, `None`, `Ok`, `Err`) and `Option`/`Result` type names handled as identifiers.
- Checker: phase-1 struct registry; loop-depth tracking; struct literal validation; Option/Result inference.
- Codegen: Go `type` emission for structs; `ScarOption[T]` / `ScarResult[T, E]` prelude; `continue`/`break` emission.
- Driver: module resolver with dependency graph, cycle detection, and bundling.

## [1.0.2] - 2026-10-30

### Added
- **VS Code / LSP**: Added `scar lsp` and `scar --lsp` stdio server entry points, with an initialize response and advertised text document synchronization capability.

## [1.0.1] - 2026-10-19

### Fixed
- **Global variable access in functions**: `const` and `val` with literal initializers (int, dec, str, bool) are now accessible inside function scopes via parent-scope fallback chain. Previously all top-level variables were invisible to functions.
- **Mutable variable isolation**: `mut` variables and `val` with non-literal initializers correctly remain inaccessible in functions (emit compile-time error).
- **Documentation**: Removed `func` from reserved/prohibited keywords tables — now properly documented as a valid core function declaration keyword.
- **Codegen**: Package-level emission of `const` and literal-initialized `val` ensures global constants/immutable vars are visible to generated Go functions.

### Technical Details
- Checker: Added `isLiteral` tracking in `varInfo`; scope lookup allows parent-scope access only for `const` or literal-initialized `val` (not `mut`).
- Codegen: `isPkgLevel()` now returns true for `const` and `val` with literal initializers (`IntLit`, `FloatLit`, `BoolLit`, `StrLit`).
- All existing tests pass; new behavior verified with integration tests.

---

## [1.0.0] - 2026-10-14

### Added

- **Language Features**
  - Express-like syntax: `func`, `val`/`mut`/`const`, `for ... in`, `if/else`
  - Static type system: `int`, `dec`, `str`, `bool`, `void`, tuples
  - Type inference with optional annotations
  - Multiple return values with destructuring: `val a, b = f()`
  - Anonymous functions / closures with variable capture
  - Recursion with forward references (phase-1 function registry)
  - `dec` type with int-literal widening (`val x: dec = 4` → `4.0`)
  - Range operator: `1..10` (end-exclusive)
  - String interpolation: `"Hello {name}"`
  - JS-style `or` fallback: `val x = maybe() or "default"`
  - Reserved name protection (builtins, modules, Go keywords, `_` prefix)

- **Built-in Modules**
  - `math`: `sqrt`, `pow`, `abs`, `round`, `rand`
  - `file`: `write`, `append`, `read`, `exists`, `delete`
  - `sys`: `env`
  - `time`: `now`, `sleep`

- **Built-in Functions**
  - `print(value)` — formatted output with interpolation
  - `log(level, message)` — structured logging with timestamp

- **Compiler Pipeline**
  - Lexer → Parser (panic-based errors with positions)
  - Type Checker (phase-1 registry, isolated scopes, always-returns analysis)
  - Codegen (self-contained `.gen.go`, `gofmt` validated)
  - Two-pass import emission (only used modules imported)

- **CLI**
  - `scar run <file.scar>` — compile & execute
  - `scar build <file.scar> [-o out]` — build native binary
  - `scar version` / `scar help`

- **Quality Assurance**
  - Full test suite (lexer, parser, checker, codegen, driver golden tests)
  - `go test`, `go vet`, `gofmt` clean
  - CI pipeline (GitHub Actions)

- **Documentation**
  - Complete language specification
  - Standard library reference
  - Professional docs site (sidebar nav, search, responsive)

### Fixed

- Function scope isolation (named functions get isolated scope)
- Closure capture for anonymous functions
- Unreachable code detection
- Missing return detection
- Int-literal to dec assignment via `assignableVal`

### Changed

- Module path: `github.com/ScarfazeCompany/scar-script`

## [0.1.0] - 2026-09-27

### Added

- Initial compiler skeleton
- Lexer with token positions
- Pratt parser for expressions
- Basic type checker (int, str, bool)
- Codegen to Go
- `scar run` / `scar build` CLI
- Basic test infrastructure
