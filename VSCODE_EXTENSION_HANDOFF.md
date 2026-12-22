# ScarScript Official VS Code Extension — Project Handoff

This document is a technical handoff for building the official ScarScript
Visual Studio Code extension. It describes the language and compiler that
exist in this repository, the release history, what the current compiler
version changed, and extension requirements—especially how to avoid replacing
other languages' file icons.

## 1. Project at a glance

- **Language:** ScarScript
- **Source file extension:** `.scar`
- **Current compiler version:** `1.0.4`
- **Compiler implementation:** Go
- **Compilation approach:** ScarScript source is lexed, parsed, statically
  checked, transpiled to Go, formatted, then built or run with the Go toolchain.
- **Compiler repository:** `https://github.com/ScarfazeCompany/scar-script`
- **Main CLI commands:** `scar run`, `scar build`, `scar version`, `scar help`,
  and `scar lsp` / `scar --lsp`.

The VS Code extension should use a unique language id, **`scarscript`**, and
associate only `.scar` files with it.

## 2. What the extension should provide

### First release

1. Register the ScarScript language for `.scar` files.
2. Provide TextMate syntax highlighting for ScarScript tokens and constructs.
3. Add a language configuration for comments, brackets, auto-closing pairs,
   surrounding pairs, and indentation.
4. Provide useful starter snippets for declarations, functions, conditions,
   loops, structs, imports, and common built-ins.
5. Add a concise README with installation, prerequisites, compiler setup, and
   example usage.
6. Show the extension's own Marketplace icon without taking over the user's
   global file icon theme.

### Later releases (only after the compiler/LSP supports them)

- Live diagnostics and type errors.
- Go to definition, references, rename, hover, completion, and signature help.
- Formatting and code actions.
- Debugging integration, if a debugger is implemented.

Do not advertise these as working until they are implemented and tested.

## 3. Important VS Code icon-clash requirement

The Explorer's file icons come from the user's **active file icon theme**.
VS Code uses one active file icon theme at a time; a file icon theme is not an
additive icon pack. Replacing it can make other languages' icons appear to
disappear.

To avoid the reported clash:

- Set the extension package's top-level `"icon"` to the ScarScript logo. This
  is the Marketplace/extension icon; it does not replace the user's file icon
  theme.
- **Do not contribute a `contributes.iconThemes` file icon theme** in the
  initial extension. Do not select or change the user's `workbench.iconTheme`.
- Register only `.scar` in `contributes.languages`. Do not reassign `.go`,
  `.js`, `.ts`, `.py`, or other extensions to ScarScript.
- Use the unique language id `scarscript`; do not reuse another language's id.
- Do not add broad or global `files.associations` defaults. In particular,
  never associate `*` or unrelated file extensions with ScarScript.
- Scope the grammar to `source.scar` / `scarscript` and the `.scar` extension.

If a dedicated Explorer file icon is offered in a later release, make it an
**optional, separately selectable file icon theme** and clearly tell users
that selecting any file icon theme changes Explorer icons globally. Do not
silently activate it. The safe default is the user's existing icon theme.

## 4. Language overview

ScarScript is statically typed and uses braces for blocks. Newlines separate
statements. Comments start with `//`.

### Declarations and primitive types

```scar
val name: str = "Ava"       // immutable
mut count: int = 0          // mutable
const enabled: bool = true  // compile-time literal constant

val price: dec = 4.5
val tags: str[] = ["fast", "safe"]
val scores: map[str: int] = {"ava": 100}
```

Types include `str`, `int`, `dec`, `bool`, `any`, arrays (`T[]`), maps
(`map[K: V]`), tuples for multi-value function returns, user-defined structs,
`Option<T>`, and `Result<T, E>`. Type annotations can usually be inferred from
an initializer.

### Expressions and control flow

```scar
if count > 0 and enabled {
    print("Count: {count}")
} else {
    print("Nothing to do")
}

for i in 1..5 {
    print(i)
}

for item in tags {
    print(item)
}
```

Supported constructs include arithmetic and comparisons, `and` / `or`, the
ternary operator (`condition ? a : b`), string interpolation (`"{name}"`),
arrays, maps, indexing, member access, and function calls. Range loops in the
compiler are **inclusive** at both ends. Loop controls are `continue`, `break`,
and `stop` (`break` and `stop` both exit the loop).

### Functions and structs

```scar
func greet(name: str) {
    print("Hello, {name}")
}

func divide(a: int, b: int) (int, bool) {
    if b == 0 {
        return 0, false
    }
    return a / b, true
}

struct User {
    name: str,
    age: int
}

mut user = User {name: "Ava", age: 24}
user.age = 25
```

Named functions are declared at the top level and have isolated scopes.
Anonymous function values can capture surrounding variables. Multiple return
values can be destructured with `val quotient, ok = divide(10, 2)`.

### Option, Result, and modules

`Option<T>` supports `Some(value)`, `None`, `isSome()`, `isNone()`, `unwrap()`,
and `unwrapOr(value)`. `Result<T, E>` supports `Ok(value)`, `Err(error)`,
`isOk()`, `isErr()`, `unwrap()`, `unwrapErr()`, and `unwrapOr(value)`.

Modules are imported from relative `.scar` files:

```scar
import { greet } from "./helpers.scar"

func main() {
    greet("Ava")
}
```

Module declarations intended for import use `export`, for example
`export func greet(name: str) { ... }`. The compiler resolves relative module
paths, checks that imported names are exported, bundles dependencies, and
detects circular imports.

### Built-ins

- `print(...)`, `input([prompt])`
- `log.info(...)`, `log.error(...)`
- `math.sqrt`, `math.pow`, `math.abs`, `math.round`, `math.rand`
- `file.write`, `file.append`, `file.read`, `file.exists`, `file.delete`
- `sys.env`
- `time.now`, `time.sleep`
- String methods: `trim`, `toUpper`, `contains`, `len`
- Array methods: `add`, `remove`, `len`
- Map method: `len`; string-key map fields can also be accessed with dot syntax.

## 5. Release history

The changelog is the repository's release-history source. Summary:

| Version | Date | Main changes |
|---|---|---|
| `0.1.0` | 2026-09-27 | Initial compiler skeleton: lexer, Pratt parser, basic type checker, Go code generation, CLI, and test infrastructure. |
| `1.0.0` | 2026-10-14 | Core language and compiler release: declarations, static types and inference, functions and closures, loops, modules/stdlib, compiler pipeline, CLI, tests, and documentation. |
| `1.0.1` | 2026-10-19 | Fixed global literal/constant access from functions and clarified function scope behavior and docs. |
| `1.0.2` | 2026-10-30 | Added the initial VS Code / LSP stdio entry points (`scar lsp`, `scar --lsp`) and initialization/text-sync capability. |
| `1.0.3` | 2026-11-23 | Added `continue`/`break`/`stop`, user-defined structs and field mutation, `Option<T>` / `Result<T, E>`, and file-based imports/exports with cycle detection. |
| `1.0.4` | 2026-12-21 | Bug-fix release: validates and normalizes underscore-separated numeric literals, rejects malformed underscore forms, and fully checks exported declarations. Added regression tests. |

### Current compiler release: `1.0.4`

The current compiler version is defined in `cmd/scar/main.go` and is what the
`scar version` command reports. Version `1.0.4` did **not** introduce the
language features from `1.0.3`; those remain part of the `1.0.3` release.
The `1.0.4` release fixes are:

1. Valid numbers such as `1_000` and `1_000.25_0` are normalized before
   parsing.
2. Invalid forms such as `1_`, `1__0`, `1._5`, and `1.5_` are rejected by the
   lexer.
3. Exported functions and variables are now fully passed through semantic
   checking.
4. Regression tests cover the numeric-literal and exported-declaration fixes.

## 6. Existing LSP status — important limitation

The repository contains an early LSP server, but it is **not yet a complete
language server**. In the current implementation, `scar lsp` / `scar --lsp`
reads stdio messages and responds to `initialize` with
`textDocumentSync: 1`. It does not currently implement document-change
processing, parsing/checking open documents, diagnostics, completion, hover,
definition, formatting, or other editor language features.

Therefore:

- Syntax highlighting, language configuration, and snippets can be delivered
  independently in the first extension release.
- Do not claim compiler-backed diagnostics or IntelliSense merely because the
  CLI has an LSP command.
- A later language-server release must implement and test the relevant LSP
  methods before the extension advertises those capabilities.

## 7. CLI and compiler prerequisites

The CLI commands currently documented by the compiler are:

```text
scar run <file.scar>
scar build <file.scar> [-o out]
scar version
scar help
scar lsp
```

`scar run` and `scar build` invoke the Go toolchain on generated Go source.
Users therefore need the ScarScript compiler and a compatible Go toolchain to
run/build programs. The repository build scripts produce these release
compiler targets:

- Windows `amd64`
- Linux `amd64`
- macOS `amd64`
- macOS `arm64`

An extension can either ask users to configure the `scar` executable path or
provide a carefully maintained download/install flow. Do not assume the
repository's ignored local binaries are present in an extension package.

## 8. Suggested extension package outline

```text
scarscript-vscode/
  package.json
  README.md
  CHANGELOG.md
  LICENSE
  icon.png                 # Marketplace icon only
  language-configuration.json
  syntaxes/
    scarscript.tmLanguage.json
  snippets/
    scarscript.json
  src/                     # only if commands or an LSP client are implemented
```

Suggested metadata:

- `name`: `scarscript`
- `displayName`: `ScarScript`
- `publisher`: official publisher account
- `engines.vscode`: the minimum VS Code version actually tested
- `categories`: `Programming Languages`
- `contributes.languages[].id`: `scarscript`
- `contributes.languages[].extensions`: `[ ".scar" ]`
- `contributes.grammars[].language`: `scarscript`
- `contributes.grammars[].scopeName`: `source.scar`

Keep the extension publisher, repository URL, support links, versioning, and
license accurate before publishing. The compiler repository has MIT and
Apache-2.0 license files; the extension publisher should confirm which license
applies to the extension package and its logo before release.

## 9. Suggested syntax-highlighting coverage

The grammar should cover:

- Keywords: `val`, `mut`, `const`, `if`, `else`, `for`, `in`, `and`, `or`,
  `true`, `false`, `func`, `return`, `struct`, `continue`, `break`, `stop`,
  `export`, `import`, `from`, `map`, `str`, `int`, `bool`, `any`, `dec`,
  `Option`, `Result`, `Some`, `None`, `Ok`, `Err`.
- Numeric literals, including valid `_` separators and decimal literals.
- Double-quoted strings, supported escapes, and `{expression}` interpolation.
- `//` line comments.
- Function and struct names, parameters, field names, module names, and
  built-in calls.
- Operators, punctuation, array/map types, and brace/bracket pairing.

TextMate highlighting is lexical, not semantic. For example, a TextMate
grammar cannot reliably know whether an identifier refers to a user-defined
type or a local variable; avoid promising type-aware coloring until a real
semantic provider exists.

## 10. Repository references

- `CHANGELOG.md` — release-by-release changes.
- `README.md` — project overview and architecture.
- `docs/spec.md` — language syntax and semantics reference.
- `docs/stdlib.md` — built-in modules and methods.
- `docs/modules.md` — module behavior.
- `internal/lexer/lexer.go` and `internal/token/token.go` — implemented lexical
  rules and keywords.
- `internal/parser/parser.go` — implemented grammar.
- `internal/checker/checker.go` — implemented static checks.
- `internal/lsp/server.go` — current, limited LSP implementation.
- `cmd/scar/main.go` — CLI commands and compiler version.

When documentation disagrees with executable compiler behavior, verify
against the compiler and changelog before adding a feature to extension
documentation.
