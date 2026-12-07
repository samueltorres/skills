---
name: "state-machine-bug-hunt"
description: "Use when asked to hunt for deep bugs in a codebase by finding implicit state machines and invariants, modeling them (TLA+, Lean, or property tests), and surfacing counterexamples."
---

# State machine bug hunt

Most serious bugs live in state that nobody wrote down: status fields, flags, retry loops, connection lifecycles, job queues, caches. This skill finds that hidden state, models it formally, and lets a checker find the interleavings humans miss.

## 1. Find the implicit state machines
- Search for enums/strings used as status (`status`, `state`, `phase`, `stage`), boolean flag clusters, and places that branch on them.
- Look for lifecycles: create → active → closing → closed; pending → running → done/failed/retrying; lock/lease acquisition and release.
- Look for concurrency: background workers, webhooks, retries, timeouts, cron, multiple writers to the same row/key.
- For each machine, write a short table: states, transitions, which code performs each transition (file:line), and what triggers it.

Rank machines by blast radius (money, data loss, security, availability) and pick the top 1–3.

## 2. Write down the invariants
For each machine, list what must always be true, e.g.:
- A job is never in two states at once; a finished job never runs again.
- A lease is held by at most one worker.
- Every transition into `failed` eventually gets retried or alerted.
- Balances never go negative; every debit has a matching credit.
Mark each as safety ("never X") or liveness ("eventually Y").

## 3. Model and check
Pick the lightest tool that can falsify the invariants:
- **Property-based tests** (Hypothesis, fast-check, proptest, QuickCheck) driving the real code with random operation sequences. Default choice when the code is easy to call.
- **TLA+ / PlusCal** with TLC when concurrency, retries or distributed actors matter. Keep the spec small: model only the variables the invariants touch. Use small constants (2–3 workers, 2–3 jobs).
- **Lean / Dafny** only for a small, critical pure function where a proof is worth it.

Be empirical: run the checker, don't reason about whether it would pass. Beware specs that prove nothing — add a deliberately broken variant and confirm the checker catches it ("could it be proving false is true?").

## 4. Turn counterexamples into fixes
- For each counterexample trace, reproduce it against the real code as a failing test before fixing.
- Fix, then keep the test (and the spec, in a `specs/` folder) so the invariant stays enforced.
- Classify each finding: reachable in production / reachable only under unusual timing / theoretical. Be honest — don't inflate theoretical findings.

## Output
A short report: machines found (with the state tables), invariants, what was checked and how, each bug with trace + failing test + fix, and what remains unverified.