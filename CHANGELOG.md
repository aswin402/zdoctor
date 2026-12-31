# Changelog

All notable changes to **zdoctor** are documented in this file.

The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/) and [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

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

[v0.0.1]: https://github.com/aswin402/zdoctor/releases/tag/v0.0.1
