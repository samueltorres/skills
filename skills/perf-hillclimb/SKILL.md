---
name: "perf-hillclimb"
description: "Use when asked to make an app, API, query, build or container faster: measure first, find the bottleneck (N+1s, missing indexes, cache-busting Docker layers, bundle size), fix, and prove the gain with numbers."
---

# Performance hill-climb

No optimization without a measurement before and after. Every claimed win must come with numbers from the same benchmark, run the same way.

## 1. Pick metrics and build a harness
- Decide what matters: p50/p95/p99 latency, throughput, bytes transferred, cold start, build time, image size, memory.
- Write a repeatable benchmark script (load test, `hyperfine`, query timer, `docker build` timing with a no-op change) and record a baseline. Run it several times; note the variance so you don't chase noise.

## 2. Find the bottleneck before touching code
Profile, don't guess. Common culprits, check in this order:
- **Database:** trace every query each slow endpoint runs. Look for N+1 patterns, full table scans (`EXPLAIN ANALYZE`), missing or unused indexes, over-fetching columns/rows, missing pagination.
- **Network/payload:** response sizes, chatty request waterfalls, missing compression or caching headers, bundle size.
- **Compute:** CPU profiles / flame graphs for hot functions, needless serialization, sync work on hot paths.
- **Builds/containers:** Dockerfile layer order (dependencies before source), `.dockerignore`, multi-stage builds, cache mounts, so small changes don't invalidate everything.

## 3. Climb one step at a time
- Make one change, re-run the benchmark, keep it only if it wins beyond noise. Commit each win separately with its numbers in the message.
- Bolder changes (redesigning a data flow, caching layer, batching) are allowed, but must still be justified by measurement and covered by tests.
- Watch for regressions in other metrics (memory, correctness, write latency after adding indexes).

## 4. Lock in the gains
Add a lightweight perf check to CI where practical (query count assertions in tests, bundle size budget, image size limit) so the wins don't erode.

## Output
Table of changes: what changed, why (with profiler evidence), metric before → after, and anything tried that didn't help.