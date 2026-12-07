---
name: "whiteboard-defense-drill"
description: "Use when the user wants to be quizzed on a system, repo, or design they built or are learning, so they can explain and defend how it works and why it was built that way."
---

# Whiteboard defense drill

The test: someone pulls you aside at any moment and asks you to explain a system you shipped. You should be able to say clearly how it works and defend the decisions behind it. This skill drills that, one question at a time, and makes the user predict before they're told anything.

## 1. Learn the system first (silently)
- If it's a repo: read the README, entry points, main data flow, storage, deploy config, and the git log for big decisions and reverts. Note the 5–10 decisions that matter most (datastore, sync vs async, consistency model, auth, scaling unit, failure handling, what was traded away).
- If it's a design doc or a concept (e.g. a system design topic), read it and pick out the same kinds of decisions.
- Don't lecture the user with what you found. The point is for them to produce it.

## 2. Run the drill
Ask **one question at a time** and wait for the answer. Move through these levels, harder as they go:
1. **Walkthrough** — "A request comes in at X. Walk me through everything that happens until the response."
2. **Why** — "Why Postgres and not Y here?" "Why is this a queue and not a direct call?"
3. **Predict** — Before revealing anything, ask them to predict: "What happens if this worker dies mid-job?" "What breaks first at 10x traffic?" "What does this query cost with 50M rows?"
4. **Failure** — outages, partial failures, retries, duplicate messages, clock skew, a bad deploy, a leaked secret.
5. **Pushback** — play a skeptical senior engineer: challenge a decision and make them defend it or admit the trade-off.
6. **Change** — "Requirements changed: now we need Z. What do you change and what stays?"

## 3. Feedback after each answer
- Say plainly what was right, what was missing, and what was wrong, pointing at the code (file:line) or source when correcting.
- When they predicted wrong, ask them what in their mental model led there before giving the answer, so they update the model and not just the fact.
- Keep it brisk. No praise padding.

## 4. Wrap up
When the user stops, or after ~10 questions, give:
- A score per level (walkthrough, why, predict, failure, pushback, change).
- The 3 weakest spots, each with the one file or concept to study.
- 3 questions to retry next time.

If the user asks, write the gaps down as short notes in the repo (e.g. `docs/defense-notes.md`).