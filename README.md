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

### One 1.3 MB Native Binary to Audit Every Stack in Your Monorepo

> *Modern polyglot repos mix React or Flutter frontends with Hono/Bun, FastAPI, or Rust backends — forcing humans and AI coding agents to juggle a dozen slow, cloud-tethered, or fragmented linters just to know if a change is safe to ship.*

**zdoctor** is a 100% offline, zero-telemetry universal code health doctor written in native **Blood (`v0.0.24`)** covering **React, Flutter, Python, Rust, Bun, and Hono** (plus `zpkg` workspace conventions). It combines a 2-layer architecture — parallel orchestration of best-in-class native ecosystem analyzers alongside 48 built-in framework-specific runtime pitfall rules — into a single deterministic **0–100 health score**, prioritized **`NEEDEDFIX.md`** remediation plan, SARIF 2.1.0 output, and native **MCP stdio server**.

---

## Highlights

<table>
  <tr>
    <td width="50%" valign="top">
      <h3>Six Ecosystems, One Polyglot Scan</h3>
      <p>Auto-detects root and nested monorepo subprojects (<code>apps/*</code>, <code>packages/*</code>, <code>services/*</code>, <code>crates/*</code>) across React/Next.js, Flutter/Dart, Python/FastAPI, Rust/Tokio, Bun, Hono, and <code>zpkg.json</code> in a single parallel pass.</p>
    </td>
    <td width="50%" valign="top">
      <h3>Two-Layer Analysis Without Boiling the Ocean</h3>
      <p>Layer 1 dispatches installed native engines concurrently (<code>oxlint</code>, <code>biome</code>, <code>knip</code>, <code>tsc</code>, <code>ruff</code>, <code>mypy</code>, <code>vulture</code>, <code>pip-audit</code>, <code>cargo clippy/machete/audit</code>, <code>dart analyze</code>). Layer 2 runs 48 zero-dependency native Blood rules catching framework pitfalls generic linters miss.</p>
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <h3>100% Offline Deterministic Scoring &amp; Baselines</h3>
      <p>Zero telemetry, zero cloud score APIs. Computes a codebase-size-normalized 0–100 score, category sub-scores, and Top Priority Fixes ranked by points recovered — plus <code>--diff [REF]</code> Git scoping and fingerprint-based <code>--baseline</code> regression gates.</p>
    </td>
    <td width="50%" valign="top">
      <h3>Built for AI Coding Agents &amp; CI</h3>
      <p>Automatically writes a prioritized <code>NEEDEDFIX.md</code> action checklist, exports SARIF 2.1.0 and JSON reports, scaffolds agent skills via <code>zdoctor init-skill</code>, and ships a native JSON-RPC 2.0 MCP server via <code>zdoctor mcp</code>.</p>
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
# Build the native 1.3 MB binary with Blood v0.0.24
blood build zdoctor.main -o ./zdoctor

# Scan any single-stack project or polyglot monorepo
./zdoctor . --verbose

# Ultra-fast built-in Blood rules only (no external tools spawned)
./zdoctor . --no-external --verbose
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

Measured locally on Linux x86-64 using the compiled native Blood binary (`./zdoctor`, **1.3 MB**, `--no-external --score --no-md`, median of 5 runs across synthetic 6-stack polyglot monorepos containing React/Next.js, Hono/Bun, Flutter/Dart, Python/FastAPI, and Rust/Tokio files).

### Polyglot Native Scan Latency (Lower Is Better)

```text
CLI cold start (--version)       █                                         2.7 ms
15 files  (6-stack small repo)   ████████                                 21.5 ms
100 files (6-stack medium repo)  ██████████████                           37.1 ms
500 files (6-stack monorepo)     ████████████████████████████████████████ 110.4 ms
```

### Footprint & Runtime Overhead

```text
zdoctor binary size              ██                                        1.3 MB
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
| `zdoctor scan [PATH] --no-external` | Run built-in native Blood rules only across all detected stacks |
| `zdoctor scan [PATH] --score` | Print only the 0–100 integer score (ideal for shell scripts and CI) |
| `zdoctor scan [PATH] --format json` | Emit machine-readable JSON report (reusable as `--baseline`) |
| `zdoctor scan [PATH] --format sarif` | Emit SARIF 2.1.0 report for GitHub Code Scanning and editors |
| `zdoctor scan [PATH] --diff origin/main` | Scope diagnostics strictly to files modified vs Git ref |
| `zdoctor scan [PATH] --baseline base.json` | Report only newly introduced regressions using fingerprint matching |
| `zdoctor detect [PATH] [--json]` | Inspect detected stacks, frameworks, subprojects, and `zpkg` metadata |
| `zdoctor rules [list [STACK]] [--json]` | List all 48 built-in diagnostic rules or filter by stack |
| `zdoctor rules explain <RULE_ID>` | Display rationale, bad/good code examples, and remediation recipe |
| `zdoctor init [PATH]` | Scaffold a starter `zdoctor.json` configuration file |
| `zdoctor init-skill [PATH]` | Write `.agents/skills/zdoctor/SKILL.md` for AI coding agents |
| `zdoctor mcp` | Start the native JSON-RPC 2.0 MCP server over stdio |

</details>

<details id="rules">
<summary><strong>Supported Stacks &amp; Built-in Rules (48 Total)</strong></summary>
<br />

| Stack | Layer 1 Native Engines | Layer 2 Built-in Blood Rules |
| :--- | :--- | :--- |
| **Universal** | — | `universal/hardcoded-secret`, `universal/private-key-material`, `universal/env-file-present`, `universal/large-source-file`, `universal/fixme-hack-debt`, `universal/zpkg-missing-zdocs` |
| **Python / FastAPI** | `ruff`, `mypy`, `vulture`, `pip-audit` | `fastapi/missing-await`, `fastapi/sync-in-async-route`, `fastapi/insecure-cors`, `fastapi/mutable-default-arg`, `fastapi/bare-except-swallow`, `fastapi/missing-response-model`, `fastapi/invalid-route-path`, `sqlalchemy/sync-query-in-async`, `database/connection-leak`, `database/n-plus-one-query`, `pydantic/v1-deprecated`, `pydantic/plain-secret-field`, `structlog/print-in-app` |
| **Hono** | `biome` / `oxlint`, `tsc`, `knip` | `hono/unvalidated-req-json`, `hono/wildcard-cors-credentials`, `hono/missing-secure-headers`, `hono/missing-error-handler`, `hono/console-log-in-handler` |
| **Bun** | `biome` / `oxlint`, `tsc`, `knip` | `bun/sync-fs-in-server`, `bun/bcrypt-instead-of-native`, `bun/unfrozen-ci-install`, `bun/tsconfig-strict-missing` |
| **React / Next.js** | `oxlint` / `biome`, `tsc`, `knip` | `react/dangerously-set-inner-html`, `react/array-index-key`, `react/fetch-in-use-effect`, `react/target-blank-noopener`, `react/console-in-component`, `react/nextjs-img-tag`, `react/effect-missing-cleanup` |
| **Flutter / Dart** | `dart analyze` | `flutter/print-in-production`, `flutter/setstate-after-async`, `flutter/build-context-across-async`, `flutter/controller-missing-dispose`, `flutter/dynamic-type-abuse`, `flutter/pubspec-any-version`, `flutter/missing-analysis-options` |
| **Rust** | `cargo clippy`, `cargo machete`, `cargo audit` | `rust/unwrap-in-prod`, `rust/unsafe-block-undocumented`, `rust/blocking-in-async`, `rust/dbg-macro-leftover`, `rust/panic-todo-in-prod`, `rust/wildcard-dep-version` |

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
- [x] Parallel external engine orchestrator (12 ecosystem tools)
- [x] Offline size-normalized 0–100 scorer, Git `--diff`, fingerprint `--baseline`, SARIF 2.1.0, `NEEDEDFIX.md`, and native MCP stdio server
- [ ] Interactive terminal UI mode (`pkg/tui`) and persistent incremental file cache (`pkg/bsqlite`)
- [ ] Line-level contextual diff ownership (`--scope contextual`) and optional safe `--fix` dispatch to native tool fixers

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
[release-shield]: https://img.shields.io/badge/RELEASE-v0.0.1-ff2414?style=for-the-badge&labelColor=0d090a
[release-url]: ./CHANGELOG.md
[ci-shield]: https://img.shields.io/badge/OFFLINE-100%25%20LOCAL-5ee6b0?style=for-the-badge&labelColor=0d090a
[ci-url]: #configuration--secrets-contract
[runtime-shield]: https://img.shields.io/badge/NATIVE-BLOOD%201.3MB-ff8c42?style=for-the-badge&labelColor=0d090a
[quickstart-url]: #quick-start
[rules-shield]: https://img.shields.io/badge/RULES-48%20%2B%2012%20ENGINES-ffd07b?style=for-the-badge&labelColor=0d090a
[rules-url]: #rules
[license-shield]: https://img.shields.io/badge/LICENSE-MIT-78dcff?style=for-the-badge&labelColor=0d090a
[license-url]: ./LICENSE
