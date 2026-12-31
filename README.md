<a id="readme-top"></a>

<div align="center">

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="./assets/hero-dark.jpg">
  <source media="(prefers-color-scheme: light)" srcset="./assets/hero-light.jpg">
  <img alt="zdoctor — Universal Native Blood Code Health Doctor" src="./assets/hero-dark.jpg" width="100%">
</picture>

<br /><br />

[![Release][release-shield]][release-url]
[![CI][ci-shield]][ci-url]
[![Runtime][runtime-shield]][quickstart-url]
[![Rules][rules-shield]][rules-url]
[![License][license-shield]][license-url]

</div>

---

### One 1.5 MB Native Binary to Audit Every Stack in Your Monorepo

> *Modern polyglot repos mix React or Flutter frontends with Hono/Bun, FastAPI, or Rust backends — forcing humans and AI coding agents to juggle a dozen slow, cloud-tethered, or fragmented linters just to know if a change is safe to ship.*

**zdoctor** is a 100% offline, zero-telemetry universal code health doctor written in native **Blood (`v0.0.24`)** covering **React, Flutter, Python, Rust, Bun, Hono, and Blood** (plus `zpkg` workspace invariants). It combines a 2-layer architecture — parallel orchestration of 13 best-in-class native ecosystem analyzers alongside 58 built-in string/comment-aware framework rules — into a single deterministic **0–100 health score**, fast-stat incremental caching (**6.83× warm speedup**), live **`zdoctor watch`** & native **`zdoctor tui`**, safe **`--fix`** remediation, standalone Kurohi HTML reports, prioritized **`NEEDEDFIX.md`**, SARIF 2.1.0, and a native **MCP stdio server**.

---

## Highlights

<table>
  <tr>
    <td width="50%" valign="top">
      <h3>Seven Ecosystems, One Polyglot Scan</h3>
      <p>Auto-detects root and nested monorepo subprojects (<code>apps/*</code>, <code>packages/*</code>, <code>services/*</code>, <code>crates/*</code>) across React/Next.js, Flutter/Riverpod, Python/FastAPI, Rust/Tokio, Bun, Hono, Blood, and <code>zpkg.json</code> in a single parallel pass.</p>
    </td>
    <td width="50%" valign="top">
      <h3>Two-Layer Analysis Without Boiling the Ocean</h3>
      <p>Layer 1 dispatches 13 installed native engines concurrently (<code>oxlint</code>, <code>biome</code>, <code>knip</code>, <code>tsc</code>, <code>ruff</code>, <code>mypy</code>, <code>vulture</code>, <code>pip-audit</code>, <code>cargo clippy/machete/audit</code>, <code>dart analyze</code>, <code>blood check</code>). Layer 2 runs 58 string/comment-aware native Blood rules catching framework pitfalls generic linters miss.</p>
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <h3>Offline Scoring, Hunk Diffs &amp; Safe Auto-Fix</h3>
      <p>Zero telemetry, zero cloud score APIs. Computes a codebase-size-normalized 0–100 score, category sub-scores, and Top Priority Fixes — plus <code>--diff [REF] --scope files|lines|contextual</code> hunk scoping, fingerprint <code>--baseline</code> gates, and <code>--fix</code> with before/after score deltas.</p>
    </td>
    <td width="50%" valign="top">
      <h3>Built for AI Coding Agents, Live TUI &amp; CI</h3>
      <p>Browse issues interactively in <code>zdoctor tui</code>, re-score live with <code>zdoctor watch</code>, generate standalone Kurohi <code>--format html</code> and SARIF 2.1.0 reports, bootstrap CI via <code>zdoctor ci install</code>, write <code>NEEDEDFIX.md</code>, or connect via native <code>zdoctor mcp</code>.</p>
    </td>
  </tr>
</table>

<br />

<div align="center">
  <img src="./assets/logo.png" alt="zdoctor Japanese Neo-Traditional Ink and Watercolor Emblem Logo" width="240">
  <br />
  <sub><strong>zdoctor</strong> emblem — Red-Crowned Crane, Hyotan medicinal gourd, diagnostic pulse wave, and 6-node Sumi-e Enso ring representing React, Flutter, Python, Rust, Bun, and Hono</sub>
</div>

---

## Quick Start

### Human Quick Start (30 Seconds)

```sh
# Install prebuilt portable binary (SHA-256 verified, falls back to source build)
curl -fsSL https://raw.githubusercontent.com/aswin402/zdoctor/main/install.sh | sh

# Scan any single-stack project or polyglot monorepo
zdoctor . --verbose

# Browse diagnostics interactively in the native zero-lag TUI
zdoctor tui .

# Live-watch edits and re-score automatically via fast-stat cache
zdoctor watch .

# Generate a standalone interactive Kurohi HTML dashboard
zdoctor . --format html --output report.html --no-md

# Apply safe auto-fixes and view the score jump
zdoctor . --fix --verbose

# Bootstrap a GitHub Actions SARIF + PR health gate in one command
zdoctor ci install
```

Running `./zdoctor .` automatically detects all workspaces, prints a scored diagnostic card with Top Priority Fixes, and writes `NEEDEDFIX.md` for rapid triage (pass `--no-md` to skip writing the file).

> [!TIP]
> Gate pull requests without getting blocked by legacy debt: save a baseline with `zdoctor . --format json --output baseline.json --no-md`, then enforce zero new regressions in CI with `zdoctor . --baseline baseline.json --threshold 100`.

### For AI Coding Agents & LLMs

> [!NOTE]
> **Agent Entrypoint:** Before modifying this repository, inspect `zpkg.json` and `zdocs/` via `zpkg context --dir .`, or scaffold an agent skill into any target repository with `zdoctor init-skill`.

**One-Line Setup Prompt** *(paste into Claude Code, Antigravity, or Cursor)*:

```text
Run `zdoctor . --verbose` (or call the `zdoctor_scan` MCP tool), fix all critical and error findings listed in `NEEDEDFIX.md` starting from the Highest-Impact Fixes table, and re-run `zdoctor . --score --no-md` until the health score passes the threshold.
```

**Connect as a Native MCP Server** *(stdio JSON-RPC 2.0, zero external runtime)*:

```json
{
  "mcpServers": {
    "zdoctor": {
      "command": "zdoctor",
      "args": ["mcp"]
    }
  }
}
```

Exposed MCP tools: `zdoctor_scan`, `zdoctor_detect`, `zdoctor_rules`, and `zdoctor_explain`.

---

## Visual Benchmark Breakdown

Measured locally on Linux x86-64 using the compiled portable native Blood binary (`./zdoctor`, **1.5 MB**, `BLOOD_CPU=generic`, `--no-external --score --no-md`, median of 5–7 runs across synthetic polyglot monorepos containing React/Next.js, Hono/Bun, Flutter/Dart, Python/FastAPI, and Rust/Tokio files).

### Polyglot Native Scan Latency (Lower Is Better)

```text
CLI cold start (--version)                 █                                   2.7 ms
15 files  (6-stack small repo)             █████                              21.5 ms
500 files (~40k LOC, fast-stat warm)       ██████                             25.2 ms  (6.83x faster)
100 files (6-stack medium repo)            █████████                          37.1 ms
500 files (~40k LOC, cold scan)            ████████████████████████████████████████ 172.4 ms
```

### Footprint & Runtime Overhead

```text
zdoctor binary size              ██                                        1.5 MB
External runtime required        ▏                                         0 MB (native)
Cloud API / telemetry calls      ▏                                         0 (100% offline)
```

---

## Why It's Fast: Execution Pipeline

```mermaid
flowchart LR
    A["CLI / MCP Request"] --> B["Config & Polyglot Detector"]
    B --> C["Parallel Layer 2: Blood Rules (par_map)"]
    B --> D["Parallel Layer 1: Native Ecosystem Engines"]
    C --> E["Filter, Git Diff & Baseline Fingerprints"]
    D --> E
    E --> F["Offline Size-Normalized Scorer"]
    F --> G["Terminal / JSON / SARIF / NEEDEDFIX.md"]
```

| Stage | Complexity | Strategy |
| :--- | :---: | :--- |
| Polyglot Detection | `O(dirs)` | Walks root and nested workspace folders once while skipping build/cache/vendor directories (`node_modules`, `target`, `.venv`, `.dart_tool`, `.git`). |
| Built-in Rule Sweep | `O(files / cores)` | Dispatches file-level tasks across OS worker threads via Blood `std.tasks.PoolTasks` and `par_map` with zero GC pauses. |
| External Tool Orchestration | `O(slowest_tool)` | Spawns installed ecosystem tools (`ruff`, `oxlint`, `biome`, `clippy`, `dart analyze`, etc.) concurrently with per-process timeouts and graceful skip reporting. |
| Scoring & Baseline Diff | `O(findings log findings)` | Exact integer square-root size normalization (`0–100`) plus `FNV-1a` content/rule/path fingerprint multiset matching for regression-only gating. |

---

## Configuration & Secrets Contract

> [!CAUTION]
> `zdoctor` runs 100% locally and never transmits source code, diagnostics, or telemetry over the network. When external CVE scanners (`pip-audit`, `cargo-audit`) are enabled and installed locally, those child tools may query their own advisory databases unless `--no-security` or `--no-external` is passed.

| Setting / Input | Type | Default | Sensitive | Validation / Notes |
| :--- | :---: | :--- | :---: | :--- |
| `zdoctor.json` | File | Optional | No | Loaded automatically from project root (also checks `.zdoctor.json` and `zdoctor.config.json`). |
| `threshold` | `u64` | `75` | No | Minimum 0–100 score required for exit code `0` (overridden by `--threshold N`). |
| `external_tools` | `bool` | `true` | No | Set `false` or pass `--no-external` for strictly offline, sub-120 ms built-in Blood rules only. |
| `PATH` | Env | Inherited | No | Used to discover optional Layer 1 native binaries (`ruff`, `oxlint`, `biome`, `cargo`, `dart`, `tsc`, `knip`). |
| `zdoctor-ignore` | Inline comment | None | No | Suppress a specific rule on one line via `// zdoctor-ignore: <rule-id>` or `# zdoctor-ignore: <rule-id>`. |

---

## Deep-Dive Accordion

<details>
<summary><strong>Commands &amp; Workflows</strong></summary>
<br />

| Command | Purpose |
| :--- | :--- |
| `zdoctor [PATH] [--verbose]` | Scan workspace, print health score card, and write `NEEDEDFIX.md` |
| `zdoctor tui [PATH]` | Launch interactive keyboard TUI (`j`/`k`, `s` filter, `e` explain, `p` prompt, `f` fix, `r` rescan, `q` quit) |
| `zdoctor watch [PATH] [--interval MS]` | Live-watch workspace and re-score automatically on file changes |
| `zdoctor scan [PATH] --no-external` | Run built-in native Blood rules only across all detected stacks |
| `zdoctor scan [PATH] --score` | Print only the 0–100 integer score (ideal for shell scripts and CI) |
| `zdoctor scan [PATH] --format json` | Emit machine-readable JSON report (reusable as `--baseline`) |
| `zdoctor scan [PATH] --format sarif` | Emit SARIF 2.1.0 report for GitHub Code Scanning and editors |
| `zdoctor scan [PATH] --format html --output report.html` | Generate standalone zero-CDN Kurohi interactive HTML dashboard |
| `zdoctor scan [PATH] --no-cache` | Bypass `.zdoctor-cache.json` incremental per-file cache |
| `zdoctor scan [PATH] --diff origin/main --scope lines` | Scope diagnostics strictly to changed Git diff lines (`files`, `lines`, or `contextual`) |
| `zdoctor scan [PATH] --fix` | Apply safe native & built-in auto-fixes and print before/after score delta |
| `zdoctor scan [PATH] --baseline base.json` | Report only new findings vs saved JSON report |
| `zdoctor ci install\|print [PATH]` | Generate `.github/workflows/zdoctor.yml` with SARIF upload & PR gating |
| `zdoctor detect [PATH] [--json]` | Inspect detected stacks, frameworks, subprojects, and `zpkg` metadata |
| `zdoctor rules [list [STACK]] [--json]` | List all 58 built-in diagnostic rules or filter by stack |
| `zdoctor rules explain <RULE_ID>` | Display rationale, bad/good code examples, and remediation recipe |
| `zdoctor init [PATH]` | Scaffold a starter `zdoctor.json` configuration file |
| `zdoctor init-skill [PATH]` | Write `.agents/skills/zdoctor/SKILL.md` for AI coding agents |
| `zdoctor mcp` | Start the native JSON-RPC 2.0 MCP server over stdio |

</details>

<details id="rules">
<summary><strong>Supported Stacks &amp; Built-in Rules (58 Total)</strong></summary>
<br />

| Stack | Layer 1 Native Engines | Layer 2 Built-in Blood Rules |
| :--- | :--- | :--- |
| **Universal** | — | `universal/hardcoded-secret`, `universal/private-key-material`, `universal/env-file-present`, `universal/large-source-file`, `universal/fixme-hack-debt`, `universal/zpkg-missing-zdocs`, `universal/zpkg-stack-tool-drift` |
| **Python / FastAPI** | `ruff`, `mypy`, `vulture`, `pip-audit` | `fastapi/missing-await`, `fastapi/sync-in-async-route`, `fastapi/insecure-cors`, `fastapi/mutable-default-arg`, `fastapi/bare-except-swallow`, `fastapi/missing-response-model`, `fastapi/invalid-route-path`, `sqlalchemy/sync-query-in-async`, `database/connection-leak`, `database/n-plus-one-query`, `pydantic/v1-deprecated`, `pydantic/plain-secret-field`, `structlog/print-in-app` |
| **Hono** | `biome` / `oxlint`, `tsc`, `knip` | `hono/unvalidated-req-json`, `hono/wildcard-cors-credentials`, `hono/missing-secure-headers`, `hono/missing-error-handler`, `hono/console-log-in-handler`, `hono/drizzle-raw-sql`, `hono/detached-controller-breaks-rpc` |
| **Bun** | `biome` / `oxlint`, `tsc`, `knip` | `bun/sync-fs-in-server`, `bun/bcrypt-instead-of-native`, `bun/unfrozen-ci-install`, `bun/tsconfig-strict-missing` |
| **React / Next.js** | `oxlint` / `biome`, `tsc`, `knip` | `react/dangerously-set-inner-html`, `react/array-index-key`, `react/fetch-in-use-effect`, `react/target-blank-noopener`, `react/console-in-component`, `react/nextjs-img-tag`, `react/effect-missing-cleanup` |
| **Flutter / Dart** | `dart analyze` | `flutter/print-in-production`, `flutter/setstate-after-async`, `flutter/build-context-across-async`, `flutter/controller-missing-dispose`, `flutter/dynamic-type-abuse`, `flutter/pubspec-any-version`, `flutter/missing-analysis-options`, `flutter/riverpod-read-in-build`, `flutter/riverpod-watch-in-callback` |
| **Rust** | `cargo clippy`, `cargo machete`, `cargo audit` | `rust/unwrap-in-prod`, `rust/unsafe-block-undocumented`, `rust/blocking-in-async`, `rust/dbg-macro-leftover`, `rust/panic-todo-in-prod`, `rust/wildcard-dep-version` |
| **Blood** | `blood check` | `blood/block-comment-syntax`, `blood/dbg-leftover`, `blood/unsafe-undocumented`, `blood/unseeded-map-untrusted`, `blood/bare-catch-swallow` |

</details>

<details>
<summary><strong>Configuration File Reference (<code>zdoctor.json</code>)</strong></summary>
<br />

```json
{
  "threshold": 75,
  "external_tools": true,
  "lint": true,
  "types": true,
  "dead_code": true,
  "security": true,
  "custom_rules": true,
  "write_md": true,
  "ignore_rules": ["ruff/E501", "rust/unwrap-in-prod"],
  "ignore_files": ["migrations/", "generated/"],
  "enabled_stacks": []
}
```

Nested `ignore: { "rules": [...], "files": [...] }` (matching `py_doctor.config.json`) and prefix wildcards such as `"ruff/*"` are also supported.

</details>

<details>
<summary><strong>Development, Verification &amp; Roadmap</strong></summary>
<br />

```sh
# Run offline Blood unit and integration test suite
blood test

# Verify type checking, lint hygiene, and native release build
blood check && blood lint && blood build zdoctor.main -o ./zdoctor
```

- [x] Core polyglot workspace detector, 48 built-in rules across 6 stacks + universal (`v0.0.1`, see [`CHANGELOG.md`](./CHANGELOG.md))
- [x] String/comment-aware masking, Blood Stack #7 (`58` rules + `13` engines), hunk-level `--scope files|lines|contextual`, safe `--fix`, `zpkg` stack-drift checks, `install.sh`, and CI (`v0.1.0`)
- [x] Incremental scan cache (`.zdoctor-cache.json`), standalone Kurohi `--format html` dashboard, `zdoctor ci install`, and prebuilt GitHub Releases (`v0.2.0`)
- [x] Fast-stat `(mtime, size)` cache (**6.83× warm speedup**), live `zdoctor watch`, and native interactive `zdoctor tui` (`v0.3.0`)
- [ ] Optional `pkg/tree_sitter` AST upgrades for deep JS/JSX rules and cross-file symbol graph checks

**Contributing:** Fork the repo, create a feature branch (`feat/your-change`), ensure `blood test && blood check && blood lint` passes cleanly, and open a pull request.

</details>

---

<div align="center">

[![Blood](https://img.shields.io/badge/Blood-v0.0.24-0d090a?style=for-the-badge&logoColor=ff2414)](https://github.com/anomalyco/blood)
[![React](https://img.shields.io/badge/React-0d090a?style=for-the-badge&logo=react&logoColor=78dcff)](https://react.dev)
[![Flutter](https://img.shields.io/badge/Flutter-0d090a?style=for-the-badge&logo=flutter&logoColor=78dcff)](https://flutter.dev)
[![Python](https://img.shields.io/badge/Python-0d090a?style=for-the-badge&logo=python&logoColor=ffd07b)](https://python.org)
[![Rust](https://img.shields.io/badge/Rust-0d090a?style=for-the-badge&logo=rust&logoColor=ff8c42)](https://rust-lang.org)
[![Bun](https://img.shields.io/badge/Bun-0d090a?style=for-the-badge&logo=bun&logoColor=ffd07b)](https://bun.sh)
[![Hono](https://img.shields.io/badge/Hono-0d090a?style=for-the-badge&logo=hono&logoColor=ff8c42)](https://hono.dev)

<br />

<sub>Built with Kurohi craftsmanship &middot; Distributed under the <strong>MIT License</strong> &middot; <a href="#readme-top">Back to top ↑</a></sub>

<br /><br />
<picture>
  <source media="(prefers-color-scheme: dark)" srcset="./assets/footer-kurohi-sumie-waves-dark.png">
  <source media="(prefers-color-scheme: light)" srcset="./assets/footer-kurohi-sumie-waves-light.png">
  <img alt="Kurohi Sumi-e Ink & Watercolor Waves Footer" src="./assets/footer-kurohi-sumie-waves-dark.png" width="100%">
</picture>

</div>

<!-- MARKDOWN LINKS & IMAGES -->
[release-shield]: https://img.shields.io/badge/RELEASE-v0.3.0-ff2414?style=for-the-badge&labelColor=0d090a
[release-url]: ./CHANGELOG.md
[ci-shield]: https://img.shields.io/github/actions/workflow/status/aswin402/zdoctor/ci.yml?style=for-the-badge&labelColor=0d090a&color=5ee6b0&label=CI
[ci-url]: https://github.com/aswin402/zdoctor/actions
[runtime-shield]: https://img.shields.io/badge/NATIVE-BLOOD%201.5MB-ff8c42?style=for-the-badge&labelColor=0d090a
[quickstart-url]: #quick-start
[rules-shield]: https://img.shields.io/badge/RULES-58%20%2B%2013%20ENGINES-ffd07b?style=for-the-badge&labelColor=0d090a
[rules-url]: #rules
[license-shield]: https://img.shields.io/badge/LICENSE-MIT-78dcff?style=for-the-badge&labelColor=0d090a
[license-url]: ./LICENSE
