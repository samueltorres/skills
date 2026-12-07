---
name: "agent-guidance-to-checks"
description: "Use when asked to clean up a repo for coding agents: audit AGENTS.md, CLAUDE.md, skills and rules docs, convert guidance into lints, types and tests, and keep only text proven to matter."
---

# Agent guidance → executable checks

Prose instructions get skimmed, forgotten, or misread by agents and humans alike. Code that fails the build does not. Goal: move as much agent-facing guidance as possible into types, lints, tests and scripts, and keep only the text that empirically changes outcomes.

## 1. Inventory
Collect every piece of agent-facing text: AGENTS.md, CLAUDE.md, .cursor/rules, skills, CONTRIBUTING, architecture/spec docs, long code comments that are really instructions. For each rule, record: the rule, where it lives, and whether anything currently enforces it.

## 2. Mine the repeated mistakes
Read `git log`, reverted commits, bug-fix commits and PR review comments. Find mistakes that keep recurring (wrong import path, forgetting a migration, bypassing a helper, missing error handling, editing generated files). Each recurring mistake is a candidate check.

## 3. Convert rules into enforcement
For each rule or recurring mistake, choose the strongest mechanism:
- **Types** — make the wrong thing unrepresentable (branded IDs, exhaustive unions, required params).
- **Lint rules** — custom ESLint/ruff/clippy/semgrep rules for banned imports, patterns, file locations.
- **Tests** — architecture tests (module boundaries), snapshot/golden tests, property tests for invariants.
- **Scripts/CI** — generated-file drift checks, migration checks, `make check` as the single entry point.
Each new check must fail on a real past mistake from step 2 (prove it catches something), and pass on the current tree.

## 4. Prune the text, empirically
For the text that remains, test whether it matters: run the same small set of representative agent tasks with and without each section, and compare results. Delete sections that make no measurable difference. Keep what remains short, concrete, and pointing at the checks ("run `make check`; it enforces X, Y, Z").

Avoid nuance in what's left — nuance tends to produce slop. Prefer a hard rule backed by a check over a paragraph of judgment calls.

## Output
- Table: rule → old location → new enforcement (or "kept as text, because…" / "deleted, no measured effect").
- The new lints/tests/scripts, each with the past mistake it catches.
- The slimmed-down AGENTS.md / CLAUDE.md.