
# ScarScript Documentation

<p align="center">
  <strong>Official Language Documentation</strong>
  <br />
  Learn ScarScript syntax, features, modules, compiler architecture, and CLI usage.
</p>

---

## Table of Contents

- [Introduction](#introduction)
- [Language Overview](#language-overview)
- [Variables and Types](#variables-and-types)
- [Functions](#functions)
- [Multiple Return Values](#multiple-return-values)
- [Anonymous Functions and Closures](#anonymous-functions-and-closures)
- [Conditional Statements](#conditional-statements)
- [Loops](#loops)
- [String Interpolation](#string-interpolation)
- [Default Values](#default-values)
- [Built-in Modules](#built-in-modules)
- [Structs](#structs)
- [Option and Result](#option-and-result)
- [Module System](#module-system)
- [Loop Control](#loop-control)
- [CLI Reference](#cli-reference)
- [Compiler Architecture](#compiler-architecture)
- [Performance and Benchmarks](#performance-and-benchmarks)
- [Version History](#version-history)
- [Roadmap](#roadmap)
- [Resources](#resources)

---

# Introduction

ScarScript is a statically typed, compiled programming language designed to combine clean, Express.js-style syntax with type safety and native execution performance.

ScarScript currently uses a Go-based compiler/transpiler architecture. It translates `.scar` source files into generated Go code, which is then compiled using the Go toolchain.

The language is designed to provide:

- Clean and developer-friendly syntax.
- Static type checking.
- Compile-time semantic validation.
- Type inference.
- Multiple return values.
- Anonymous functions and closures.
- Structured error handling.
- File-based modules.
- Native executable generation.
- Language Server Protocol (LSP) support.

**Current Version:** `v1.0.3`

**Developed by:** Team Scarfaze

---

# Language Overview

ScarScript uses familiar programming constructs with a simplified syntax.

| Feature | Description |
|---|---|
| `func` | Function declaration |
| `val` | Immutable variable declaration |
| `mut` | Mutable variable declaration |
| `const` | Constant declaration |
| `int` | Integer type |
| `dec` | 64-bit floating-point type |
| `str` | String type |
| `bool` | Boolean type |
| `for` | Loop construct |
| `if / else` | Conditional statements |
| `struct` | User-defined data structures |
| `Option<T>` | Optional values |
| `Result<T, E>` | Success and error handling |
| `import / export` | Module management |

---

# Variables and Types

ScarScript supports immutable variables, mutable variables, constants, and automatic type inference.

### Immutable Variables

Use `val` to declare an immutable variable.

```scar
val name: str = "Zawiyar"
val age: int = 20
```

### Mutable Variables

Use `mut` when a variable needs to be modified.

```scar
mut count: int = 0

count = count + 1
```

### Constants

Use `const` for constant values.

```scar
const API_URL: str = "https://api.scar.com"
```

### Type Inference

ScarScript can infer types automatically.

```scar
val number = 42
val price = 99.99
val active = true
val username = "Zawiyar"
```

Inferred types:

- `42` → `int`
- `99.99` → `dec`
- `true` → `bool`
- `"Zawiyar"` → `str`

### Integer-to-Decimal Widening

ScarScript supports integer-literal widening for `dec`.

```scar
val price: dec = 4
```

---

# Functions

Functions are declared using the `func` keyword.

```scar
func greet(name: str) {
    print("Hello, {name}!")
}

greet("Zawiyar")
```

### Functions with Return Types

```scar
func add(a: int, b: int) int {
    return a + b
}

val result = add(10, 20)
print(result)
```

---

# Multiple Return Values

ScarScript supports Go-style multiple return values.

```scar
func divide(a: int, b: int) (int, bool) {
    if b == 0 {
        return 0, false
    }

    return a / b, true
}

val result, ok = divide(10, 2)

if ok {
    print("Result: {result}")
}
```

---

# Anonymous Functions and Closures

Anonymous functions can be assigned to variables and used as first-class functions.

```scar
val multiply = func(x: int, y: int) int {
    return x * y
}

val result = multiply(5, 4)

print(result)
```

Closures also support variable capture.

---

# Conditional Statements

Use `if` and `else` for conditional execution.

```scar
val age = 20
val active = true

if age >= 18 and active {
    print("Access granted")
} else {
    print("Access denied")
}
```

---

# Loops

ScarScript supports multiple loop forms.

### Range Loop

```scar
for i in 1..10 {
    print(i)
}
```

### Collection Iteration

```scar
for item in items {
    print(item)
}
```

### Map Iteration

```scar
for k, v in map {
    print("{k}: {v}")
}
```

### Condition-Based Loop

```scar
mut count = 0

for count < 10 {
    print(count)
    count = count + 1
}
```

---

# String Interpolation

ScarScript supports variable interpolation inside strings.

```scar
val name = "Zawiyar"
val age = 20

print("User {name} is {age} years old")
```

---

# Default Values

Use `or` to provide a fallback value.

```scar
val port = sys.env("PORT") or "8080"

val status = data.status or "unknown"
```

---

# Built-in Modules

ScarScript includes built-in standard modules for common programming tasks.

## Math Module

The `math` module provides mathematical operations.

```scar
val root = math.sqrt(16)
val power = math.pow(2, 3)
val absolute = math.abs(-10)
val rounded = math.round(9.8)

val randomNumber = math.rand(1, 100)
```

| Function | Description |
|---|---|
| `math.sqrt(dec)` | Square root |
| `math.pow(dec, dec)` | Power calculation |
| `math.abs(int)` | Absolute value |
| `math.round(dec)` | Round to integer |
| `math.rand(int, int)` | Random integer |

## File Module

The `file` module provides basic file operations.

```scar
file.write("log.txt", "Application started")

file.append("log.txt", "New entry")

val content = file.read("config.json")

val exists = file.exists("config.json")

file.delete("old.txt")
```

| Function | Description |
|---|---|
| `file.write(path, content)` | Write file |
| `file.append(path, content)` | Append content |
| `file.read(path)` | Read file |
| `file.exists(path)` | Check file existence |
| `file.delete(path)` | Delete file |

## System Module

The `sys` module provides system-related functionality.

```scar
val port = sys.env("PORT") or "8080"
```

| Function | Description |
|---|---|
| `sys.env(str)` | Read environment variables |

## Time Module

The `time` module provides time-related functionality.

```scar
val currentTime = time.now()

time.sleep(1000)
```

| Function | Description |
|---|---|
| `time.now()` | Get current time |
| `time.sleep(int)` | Pause execution |

---

# Structs

ScarScript supports user-defined struct types with typed fields.

### Declaration

```scar
struct User {
    id: int
    name: str
    score: dec
}
```

### Creating Struct Instances

```scar
val user = User {
    id: 1,
    name: "Zawiyar",
    score: 95
}
```

### Field Access

```scar
print(user.name)
print(user.score)
```

### Field Mutation

Use `mut` when creating a struct instance whose fields need to be modified.

```scar
mut user = User {
    id: 1,
    name: "Zawiyar",
    score: 95
}

user.score = 98.5

print(user.score)
```

---

# Option and Result

ScarScript provides `Option<T>` and `Result<T, E>` for explicit value and error handling.

## Option<T>

`Option<T>` represents a value that may or may not exist.

It uses:

- `Some(value)` — A value is available.
- `None` — No value is available.

### Example

```scar
func findUser(id: int) Option<str> {
    if id == 1 {
        return Some("Zawiyar")
    }

    return None
}

val user = findUser(1)

if user.isSome() {
    print("Found: {user.unwrap()}")
}

print(findUser(99).unwrapOr("Guest"))
```

## Result<T, E>

`Result<T, E>` represents an operation that may succeed or fail.

It uses:

- `Ok(value)` — Successful result.
- `Err(error)` — Error result.

### Example

```scar
func parsePort(raw: str) Result<int, str> {
    if raw == "8080" {
        return Ok(8080)
    }

    return Err("Invalid port: {raw}")
}

val result = parsePort("invalid")

if result.isErr() {
    print("Error: {result.unwrapErr()}")
}

print(result.unwrapOr(3000))
```

---

# Module System

ScarScript supports a file-based module system using:

- `import`
- `export`
- `from`

Modules allow programs to be organized into multiple `.scar` files.

### Example Project Structure

```text
project/
|
|-- main.scar
|
|-- math_utils.scar
|
|-- user.scar
```

### Exporting Functions

**math_utils.scar**

```scar
export func square(n: int) int {
    return n * n
}
```

### Importing Functions

**main.scar**

```scar
import { square } from "./math_utils.scar"

val result = square(6)

print(result)
```

### Module Safety

ScarScript includes:

- Circular-dependency detection.
- Export validation.
- Module-resolution checks.

These checks help prevent invalid module dependencies during compilation.

---

# Loop Control

ScarScript v1.0.3 introduces three loop-control statements.

| Statement | Description |
|---|---|
| `continue` | Skip the current iteration |
| `break` | Exit the current loop |
| `stop` | Exit the current loop |

### Example

```scar
for i in 1..10 {
    if i == 2 {
        continue
    }

    if i == 5 {
        break
    }

    print(i)
}
```

Using these statements outside a loop produces a compile-time semantic error.

---

# CLI Reference

ScarScript provides a command-line interface for running and building programs.

## Run a Program

```bash
scar run hello.scar
```

Transpiles and executes the program through the Go toolchain.

## Build a Native Executable

```bash
scar build hello.scar -o hello
```

Generates a standalone native executable.

## Check Version

```bash
scar version
```

## Display Help

```bash
scar help
```

### Available Commands

| Command | Description |
|---|---|
| `scar run <file.scar>` | Run a ScarScript program |
| `scar build <file.scar> [-o out]` | Build a native executable |
| `scar version` | Display compiler version |
| `scar help` | Display CLI help |

---

# Compiler Architecture

ScarScript v1.0.3 uses a Go-based compiler/transpiler architecture.

The compiler converts `.scar` source code into generated Go code and then invokes the Go toolchain.

### Compilation Pipeline

```text
ScarScript Source (.scar)
          |
          v
+-----------------------+
|    Lexer & Parser     |
|                       |
| - Tokenization        |
| - Syntax analysis     |
| - Source locations    |
+-----------+-----------+
            |
            v
+-----------------------+
|      Type Checker     |
|                       |
| - Type inference      |
| - Function registry   |
| - Return validation   |
| - Semantic checks     |
+-----------+-----------+
            |
            v
+-----------------------+
|        Codegen        |
|                       |
| - Generate Go code    |
| - Emit runtime prelude|
| - Validate with       |
|   gofmt               |
+-----------+-----------+
            |
            v
+-----------------------+
|     Go Toolchain      |
|                       |
| - go run              |
| - go build            |
+-----------+-----------+
            |
            v
     Native Executable
```

### Compilation Details

- Source files use the `.scar` extension.
- Generated Go files use the `.gen.go` extension.
- `gofmt` validates and formats generated Go code.
- The Go toolchain produces native executables.
- ScarScript does not require its own interpreter or virtual machine.

---

# Performance and Benchmarks

ScarScript transpiles into Go code, which is subsequently compiled into native machine code.

The following benchmark compares a loop containing 10 million iterations.

### Benchmark Program

```scar
mut sum = 0

for i in 1..10_000_000 {
    sum = sum + i
}

print("Sum: {sum}")
```

### Reported Results

| Language | Execution Time | Relative Speed |
|---|---:|---:|
| ScarScript | 0.165 s | 1.00x |
| Go | ~0.155 s | 1.06x faster |
| Node.js v20 | ~0.95 s | 5.8x slower |
| Python 3.11 | ~3.8 s | 23x slower |

### Benchmark Notes

In this benchmark, ScarScript's execution time was less than 7% higher than the direct Go implementation.

Results may vary depending on:

- Hardware.
- Operating system.
- Compiler versions.
- Runtime environment.
- Benchmark methodology.

### Reproducing the Benchmark

Save the benchmark as `bench.scar`.

Build and execute:

```bash
scar build bench.scar -o bench

./bench
```

On Windows, execute the generated `.exe` file.

For official benchmark details, see [BENCHMARKS.md](./BENCHMARKS.md).

---

# Version History

## v1.0.3 — Released

Introduced:

- `continue`, `break`, and `stop`.
- User-defined structs.
- Struct field mutation.
- `Option<T>` and `Result<T, E>`.
- File-based module system.
- `import`, `export`, and `from`.
- Circular-dependency detection.

## v1.0.2

Introduced initial Language Server Protocol (LSP) support for Visual Studio Code.

## v1.0.3 Language Status

ScarScript v1.0.3 is officially released by Team Scarfaze.

For more information:

- [Migration Guide](https://scarscript.scarfaze.com/docs/reference/migration)
- [Engineering Blog](https://scarscript.scarfaze.com/blog)

---

# Roadmap

ScarScript development is planned in multiple stages.

## v1.0.4 — Planned

Planned improvements:

- Zero-setup embedded database engine.
- `db` module with CRUD operations.
- HTTP web server and routing.
- `web` module.
- `route`, `need`, `guard`, `limit`, and `reply`.
- `env.get`.
- Recurring tasks.

## v1.1.0 — Planned

- Additional backend capabilities.
- Standard-library expansion.
- Further performance optimizations.

## Future Compiler Architecture

The long-term direction is to transition from Go-based transpilation to a native Rust + LLVM compiler.

This transition is planned for ScarScript v2.0.0.

For the detailed engineering roadmap, see the project's dedicated roadmap documentation.

---

# Resources

| Resource | Link |
|---|---|
| Official Website | https://scarscript.scarfaze.com/ |
| Online Playground | https://scarscript.scarfaze.com/playground |
| GitHub Repository | https://github.com/ScarfazeCompany/scar-script |
| GitHub Releases | https://github.com/ScarfazeCompany/scar-script/releases |
| Migration Guide | https://scarscript.scarfaze.com/docs/reference/migration |
| Engineering Blog | https://scarscript.scarfaze.com/blog |
| Benchmark Results | [BENCHMARKS.md](./BENCHMARKS.md) |

---

## Documentation Credits

**ScarScript**  
Developed and maintained by **Team Scarfaze**.

**Founder:** Zawiyar Awan

Building Pakistan's First High-Performance Compiled Language with Express-Like Syntax.

<p align="center">
  <strong>ScarScript — Clean Syntax. Static Safety. Native Performance.</strong>
</p>
