<div align="center">
  <a href="./syntax.md">
    <img src="https://scarscript.scarfaze.com/api/media/mxq61onj-0ef18ae9a9.png" alt="ScarScript Syntax Preview" width="100%" />
  </a>

  <br />

  <p>
    <a href="./syntax.md">
      <img src="https://img.shields.io/badge/Syntax%20Draft-syntax.md-16A34A?style=for-the-badge" alt="Explore New Syntax Draft">
    </a>
  </p>

  <br />

  <img src="scar_script.png" alt="ScarScript Logo" width="110" />
  <h1>ScarScript</h1>
  <p>
    <strong>A High-Performance Native Compiled Programming Language with Express-Like Syntax — Built in Pakistan</strong>
  </p>

  <p>
    <a href="https://scarscript.scarfaze.com/">
      <img src="https://img.shields.io/badge/Website-scarscript.scarfaze.com-0A66C2?style=for-the-badge" alt="Official website">
    </a>
    <a href="https://scarscript.scarfaze.com/playground">
      <img src="https://img.shields.io/badge/Playground-Wasm%20Beta-00ADD8?style=for-the-badge" alt="WebAssembly playground">
    </a>
    <a href="https://marketplace.visualstudio.com/items?itemName=scarfaze.scarscript">
      <img src="https://img.shields.io/badge/VS%20Code-Official%20Extension-007ACC?style=for-the-badge" alt="ScarScript official VS Code extension">
    </a>
    <a href="https://github.com/ScarfazeCompany/scar-script/actions">
      <img src="https://img.shields.io/github/actions/workflow/status/ScarfazeCompany/scar-script/ci.yml?branch=main&style=for-the-badge" alt="CI status">
    </a>
    <a href="https://github.com/ScarfazeCompany/scar-script/releases">
      <img src="https://img.shields.io/github/v/release/ScarfazeCompany/scar-script?style=for-the-badge" alt="Latest release">
    </a>
    <a href="https://github.com/ScarfazeCompany/scar-script/blob/main/LICENSE">
      <img src="https://img.shields.io/badge/license-MIT%20OR%20Apache--2.0-blue?style=for-the-badge" alt="MIT or Apache-2.0 license">
    </a>
  </p>
</div>

---

### Official VS Code Extension

The official ScarScript extension is now available on the Visual Studio Marketplace. Install it directly from VS Code by searching for **ScarScript**, or [download it from the Marketplace](https://marketplace.visualstudio.com/items?itemName=scarfaze.scarscript).

---

### Architecture Announcement — The Road to v2.0.0 (Rust + LLVM)

ScarScript is built and maintained independently by a 20-year-old solo founder-engineer from Pakistan.

| Phase | Compiler Backend | Status & Focus |
| :--- | :--- | :--- |
| **`v1.0.4` (Current)** | **Go Transpiler** | Active release with static typing, `struct`s, `Option`/`Result`, modules, and LSP support. |
| **`v1.0.3` – `v1.0.9`** | **Go Transpiler** | Incremental language completion (`match`, stdlib polish, conformance test suite). |
| **`v2.0.0` (Next Major)** | **Rust + LLVM** | Ground-up native compiler rewrite—removing the Go dependency for direct machine-code generation. |

> **Note on Website & Docs:** Primary engineering focus is currently dedicated to core compiler development and the `v1.0.x` to `v2.0.0` transition. Website content and documentation updates are temporarily delayed—thank you for your patience.

---

<div align="center">
  <h2>Support the ScarScript v2.0.0 Compiler Rewrite</h2>
  <p><strong>Help us build a native compiler with Rust and LLVM.</strong></p>
</div>

ScarScript `v2.0.0` is a major, multi-stage engineering project. Funding and sponsorship will help dedicate the time and resources needed to take it from the current Go-based compiler to a production-ready native compiler.

**What support will help make possible:**

- **Stabilize the language (`v1.0.4`–`v1.0.9`):** complete core language features, improve the standard library and tooling, and establish a conformance test suite.
- **Build the Rust compiler:** implement the lexer, parser, typed syntax tree, semantic analysis, and compiler diagnostics.
- **Develop the LLVM backend:** generate native executables directly and add support for core language features.
- **Test and prepare the release:** validate platform support, pass the language conformance tests, and deliver a stable `v2.0.0`.

**Planned path:** stabilize and freeze the language → build the Rust compiler foundation → add LLVM code generation → implement and validate core features across platforms → release `v2.0.0`.

Interested in funding or sponsoring this work? [Email hello@scarfaze.com](mailto:hello@scarfaze.com) to discuss the project and details.

---

### Explore ScarScript

| Resource | Description | Link |
| :--- | :--- | :--- |
| **VS Code Extension** | Official ScarScript extension—install directly in VS Code | **[Get the Extension](https://marketplace.visualstudio.com/items?itemName=scarfaze.scarscript)** |
| **New Syntax Draft** | Upcoming ScarScript v0.1.2 syntax design, rules, and examples | **[View Syntax (`syntax.md`)](./syntax.md)** |
| **Documentation** | Language syntax, built-in modules, compiler architecture, and CLI reference | **[Read Docs (`docs.md`)](./docs.md)** |
| **Engineering Roadmap** | Full breakdown of the `v1.0.9` freeze and `v2.0.0` Rust + LLVM rewrite | **[View Roadmap (`ROADMAP.md`)](./ROADMAP_V2.md)** |





