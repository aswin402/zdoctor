# Changelog

All notable changes to **zdoctor** are documented in this file.

The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/) and [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [v0.3.0] - 2026-12-31

### Added

- **Fast-Stat `(mtime, size)` Incremental Cache (`src/fs_walk.blood`, `src/cache.blood`, `src/scanner.blood`)**:
  - Checks `std.sys.Fs.lstat` `(mtime_ns, len)` *before* opening or reading files, skipping disk I/O completely for unchanged source files while falling back transparently to `FNV-1a` content hashing on virtual filesystems (`mtime_ns == 0`) or touched files.
  - Delivers a measured **6.83× warm speedup** on 500-file (~40,000 LOC) polyglot monorepos (**172.4 ms** cold -> **25.2 ms** warm, `22.8 ms` min).
- **Live Watch Mode (`src/watch.blood`, `zdoctor watch [PATH]`)**:
  - Continuously monitors the workspace via lightweight stat-tree signatures (`--interval MS`, `--cycles N`, `--no-clear`, `--no-color`, `--stack`), automatically re-scanning only modified files through the fast-stat cache and printing live score deltas (`+N pts` / `-N pts`).
- **Native Interactive Terminal Browser (`src/tui.blood`, `zdoctor tui [PATH]`)**:
  - Zero-dependency interactive TUI built directly on Blood’s `std.sys.Tty` (`raw_mode` / `restore` with `defer` cleanup) and alternate screen buffer.
  - Supports keyboard navigation (`j`/`k`/arrows), severity filter cycling (`s`), inline rule explanation drawer (`e`/`Enter`), AI agent fix prompt preview (`p`), live safe `--fix` (`f`), live rescan (`r`), and graceful non-TTY piped fallback.

### Changed

- Refactored `zdoctor.cache.compute_ruleset_hash` to take a structured `RulesetFlags` value.
- Expanded offline Blood test suite from 20 to **23 passing suites** (adding fast-stat predicate, watch tree-signature, CLI watch, and full TUI state-machine tests).

## [v0.2.0] - 2026-12-31

### Added

- **Incremental Scan Cache (`src/cache.blood`)**:
  - Content-hashed per-file Layer 2 caching (`.zdoctor-cache.json`) keyed by `FNV-1a` content hash + ruleset/version fingerprint, with lazy line splitting (`collect_source_files_lazy`) so unchanged files skip line tokenization and rule evaluation.
  - Enabled by default (`--no-cache` to bypass) and reports warm cache hits in the analyzer summary (`31 cached`).
- **Standalone Zero-CDN Kurohi HTML Dashboard (`src/html_reporter.blood`, `--format html`)**:
  - Generates a self-contained dark Kurohi Obsidian HTML5 report with SVG radial health gauge, KPI cards, category bars, Highest-Impact Fixes table, interactive client-side severity/search filtering, one-click **Copy AI Prompt** buttons, and strict HTML escaping for all dynamic fields.
- **One-Command GitHub Actions CI Setup (`src/ci_setup.blood`, `zdoctor ci install|print`)**:
  - Detects project stacks and generates `.github/workflows/zdoctor.yml` running contextual PR diff checks (`--diff origin/<base> --scope contextual`), SARIF 2.1.0 upload to GitHub Code Scanning (`upload-sarif@v3`), and `$GITHUB_STEP_SUMMARY` score badges.
- **Prebuilt-First Installer & Automated GitHub Releases (`install.sh`, `.github/workflows/ci.yml`)**:
  - `install.sh` now downloads SHA-256-verified prebuilt portable binaries (`zdoctor-linux-x86_64`, `linux-arm64`, `macos-arm64`) from GitHub Releases first (no Blood compiler required) and falls back cleanly to `blood build` from source.
  - Added automated `release` workflow job on `v*` tags building portable `BLOOD_CPU=generic` binaries + `SHA256SUMS.txt`.

### Changed

- Expanded offline Blood test suite from 17 to **20 passing suites** (adding cache hit/miss/invalidation, HTML XSS escaping, and `ci install` tests).
- Updated `.gitignore` to ignore `.zdoctor-cache.json` and `zdoctor.sarif`.

## [v0.1.0] - 2026-12-31

### Added

- **String & Comment-Aware Masker (`src/rules_util.blood`)**: Length-preserving `mask_code_line` masks string literal contents (`"..."`, `'...'`, `` `...` ``) and strips trailing `//` / `#` comments (while preserving Rust `'a` / `'static` lifetimes), eliminating string/comment false positives across all rule suites without shifting column offsets.
- **Native Blood as Stack #7 (`src/rules_blood.blood`, `src/engine_parsers.blood`)**:
  - Auto-detects `package.blood` / `workspace.blood` and `.blood` files.
  - Layer 1 `blood-check` engine parsing `blood --json check` compiler diagnostics.
  - 5 built-in native Blood rules: `blood/block-comment-syntax`, `blood/dbg-leftover`, `blood/unsafe-undocumented` (honors `// SAFETY:`), `blood/unseeded-map-untrusted`, and `blood/bare-catch-swallow`.
- **Deeper Underserved Framework & `zpkg` Rules (Catalog expanded from 48 to 58 built-in rules)**:
  - **Flutter / Riverpod 3:** `flutter/riverpod-read-in-build` and `flutter/riverpod-watch-in-callback`.
  - **Hono / Drizzle:** `hono/drizzle-raw-sql` (critical SQL injection risk on interpolated `sql.raw()`) and `hono/detached-controller-breaks-rpc`.
  - **Deep `zpkg` Synergy:** parses real `zpkg.json` `applied[0].id` manifests and adds `universal/zpkg-stack-tool-drift` to catch conflicting ESLint configs inside Biome-standardized `zpkg` stacks.
- **Hunk-Level Git Diff Scoping (`--scope files|lines|contextual`) (`src/diff.blood`)**:
  - Parses unified `git diff -U0` hunk headers (`@@ -a,b +start,count @@`) so CI and agents can filter strictly to changed lines (`--scope lines`) or ±15-line syntactic neighborhoods (`--scope contextual`) in addition to changed files (`--scope files`), exposed in both CLI and MCP `zdoctor_scan`.
- **Safe Auto-Fix Mode (`--fix`) (`src/fixer.blood`)**:
  - Runs safe Layer 1 native fixers (`ruff check --fix`, `biome check --write`, `oxlint --fix`, `dart fix --apply`, `cargo clippy --fix`) plus surgical built-in fixes (`fastapi/invalid-route-path`, `react/target-blank-noopener`, `bun/unfrozen-ci-install`), printing before/after health score deltas.
- **Install & CI Automation**: Added `install.sh` (`~/.local/bin/zdoctor`) and `.github/workflows/ci.yml` (runs `blood test`, `blood check`, `blood lint`, builds portable `BLOOD_CPU=generic` binary, and dogfoods `./zdoctor .` on itself).

### Changed

- Split `src/engines.blood` into `src/engines.blood` (job runner, 335 lines) and `src/engine_parsers.blood` (13 external tool parsers, 667 lines) so every module stays cleanly below the 800-line maintainability threshold.
- Expanded offline Blood test suite from 12 to **17 passing suites**.

### Fixed

- **Path-segment `.gitignore` matching (`src/fs_walk.blood`)**: Caught via self-dogfooding — `.blood/` in `.gitignore` previously matched `*.blood` filenames via substring checks (and `dist/` could match `distance.ts`). `should_ignore_path` now strictly matches root-anchored and segment-bounded paths.
- **Universal secret/PEM/FIXME precision (`src/rules_universal.blood`)**: Enforced minimum token tail length after known secret prefixes (`AKIA`, `ghp_`, `sk_live_`, `sk-ant-`, `sk-proj-`), exempted test files from PEM checks, and restricted `universal/fixme-hack-debt` to actual comment markers.

## [v0.0.1] - 2026-12-31

Initial release of **zdoctor** — a 100% offline, zero-telemetry universal code health doctor written in native **Blood (`v0.0.24`)** for **React, Flutter, Python, Rust, Bun, and Hono** workspaces.

### Added

- **Native Blood Single-Binary CLI (`1.3 MB`)**: Zero external runtime dependencies, instant cold start (`2.7 ms` median), scaffolded cleanly from the `official/blood-cli` `zpkg` stack.
- **Polyglot Monorepo Auto-Detector (`src/detector.blood`, `src/fs_walk.blood`)**:
  - Simultaneously detects root and nested subprojects (`apps/*`, `packages/*`, `services/*`, `crates/*`, etc.) across React/Next.js/Vite/Expo/TanStack/Astro, Flutter/Dart/Riverpod/GoRouter/Dio/Bloc, Python/FastAPI/SQLAlchemy/Pydantic/structlog/uv, Rust/Tokio/Axum/Tauri/Serde, Bun, Hono, and `zpkg.json`.
  - Respects `.gitignore`, custom `ignore_files`, and skips vendor/cache/build directories (`node_modules`, `target`, `.venv`, `.dart_tool`, `.git`, `dist`, `build`).
- **Layer 2 — 48 Built-in Parallel Native Blood Rules (`std.tasks.par_map`)**:
  - **Universal (6):** hardcoded secrets, PEM private keys, live `.env` detection, oversized source files (`> 800` lines), unresolved `FIXME`/`HACK`/`XXX` debt, and `zpkg.json` missing `zdocs/` drift checks.
  - **Python / FastAPI (13):** `fastapi/missing-await`, `fastapi/sync-in-async-route`, `fastapi/insecure-cors`, `fastapi/mutable-default-arg`, `fastapi/bare-except-swallow`, `fastapi/missing-response-model`, `fastapi/invalid-route-path`, `sqlalchemy/sync-query-in-async`, `database/connection-leak`, `database/n-plus-one-query`, `pydantic/v1-deprecated`, `pydantic/plain-secret-field`, and `structlog/print-in-app`.
  - **Hono & Bun (9):** `hono/unvalidated-req-json`, `hono/wildcard-cors-credentials`, `hono/missing-secure-headers`, `hono/missing-error-handler`, `hono/console-log-in-handler`, `bun/sync-fs-in-server`, `bun/bcrypt-instead-of-native`, `bun/unfrozen-ci-install`, and `bun/tsconfig-strict-missing`.
  - **React / Next.js (7):** `react/dangerously-set-inner-html`, `react/array-index-key`, `react/fetch-in-use-effect`, `react/target-blank-noopener`, `react/console-in-component`, `react/nextjs-img-tag`, and `react/effect-missing-cleanup`.
  - **Flutter / Dart (7):** `flutter/print-in-production`, `flutter/setstate-after-async`, `flutter/build-context-across-async`, `flutter/controller-missing-dispose`, `flutter/dynamic-type-abuse`, `flutter/pubspec-any-version`, and `flutter/missing-analysis-options`.
  - **Rust (6):** `rust/unwrap-in-prod`, `rust/unsafe-block-undocumented` (honors `// SAFETY:`), `rust/blocking-in-async`, `rust/dbg-macro-leftover`, `rust/panic-todo-in-prod`, and `rust/wildcard-dep-version` (automatically skips `#[cfg(test)]`).
  - Inline line-level suppression (`// zdoctor-ignore: <rule-id>` or `# zdoctor-ignore: <rule-id>`) and automatic test-path exemption.
- **Layer 1 — Parallel External Tool Orchestrator (`src/engines.blood`)**:
  - Runs installed ecosystem analyzers concurrently via `std.tasks.PoolTasks` and parses structured outputs into the unified diagnostic schema: `ruff`, `mypy`, `vulture`, `pip-audit`, `oxlint`, `biome`, `knip`, `tsc`, `cargo clippy`, `cargo machete`, `cargo audit`, and `dart analyze`.
  - Gracefully degrades with skip notices and install hints when an external analyzer is not installed.
- **Offline Deterministic Scorer, Git Diff & Baseline Gates (`src/scorer.blood`, `src/diff.blood`)**:
  - Exact integer square-root codebase-size-normalized `0–100` health score (`Great` / `Needs Work` / `Critical`) with zero cloud API calls or telemetry.
  - Per-category sub-scores and **Top Priority Fixes** ranked by estimated points recovered.
  - Git diff scoping (`--diff [REF]`) and `FNV-1a` content/rule/path fingerprint `--baseline` regression filtering.
- **Reporters, Agent Workflows & Native MCP Server (`src/reporter.blood`, `src/mcp.blood`, `src/cli.blood`)**:
  - Terminal ANSI score card, pretty JSON (`--format json`), SARIF 2.1.0 (`--format sarif`), prioritized `NEEDEDFIX.md` remediation checklist, bare `--score` mode, and `--warning-exit-code` for CI pipelines.
  - Built-in rule catalog (`zdoctor rules list [STACK]`, `zdoctor rules explain <RULE_ID>`), config scaffolding (`zdoctor init`), and agent skill installer (`zdoctor init-skill`).
  - Native JSON-RPC 2.0 MCP stdio server (`zdoctor mcp`) exposing `zdoctor_scan`, `zdoctor_detect`, `zdoctor_rules`, and `zdoctor_explain`.
- **Configuration & Testing (`src/config.blood`, `src/zdoctor_tests.blood`, `src/cli_tests.blood`)**:
  - `zdoctor.json` configuration supporting flat and nested `ignore` blocks and prefix wildcard rule ignores (`ruff/*`).
  - 12 offline Blood test suites using `MemFs`, `Stdio.Capture`, and `Process.Test` (`12/12` passing, `blood check` clean, `blood lint` zero warnings).
- **Branding & Documentation**:
  - Kurohi Master `README.md` with custom Japanese Neo-Traditional Ink & Watercolor logo emblem (`assets/logo.png`), dark/light panoramic hero banners (`assets/hero-dark.jpg`, `assets/hero-light.jpg`), and Sumi-e wave footers.

[v0.3.0]: https://github.com/aswin402/zdoctor/compare/v0.2.0...v0.3.0
[v0.2.0]: https://github.com/aswin402/zdoctor/compare/v0.1.0...v0.2.0
[v0.1.0]: https://github.com/aswin402/zdoctor/compare/v0.0.1...v0.1.0
[v0.0.1]: https://github.com/aswin402/zdoctor/releases/tag/v0.0.1
