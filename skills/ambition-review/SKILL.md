---
name: "ambition-review"
description: "Use when reviewing a project plan, roadmap, backlog or estimate for agent-assisted work, to find the 10x version, the real bottlenecks, and the checks and kill criteria it needs."
---

# Ambition review

This is based on Addy Osmani's essay "Your Ambition is your Agent's Bottleneck". Its point: with today's agents, building is rarely the limit. The limits are checking the work, deciding what ships and killing what doesn't. Most teams get a faster version of the old plan (about 2x) and call it 10x. This review pushes the plan bigger, then makes sure the checks keep up so the extra output isn't slop.

Use it on a plan, a spec, a roadmap, a backlog, a single estimate, or a task the user is about to hand an agent.

## Inputs

Get the plan from the user (pasted, attached, a repo doc, or an artifact). If you don't have these, ask once in a single message, and otherwise state what you assumed:
- the goal and who it's for
- the current estimate or timeline
- what "done" and "good" mean today (tests, specs, metrics), if anything

## Steps

### 1. Restate the current plan
One short paragraph: the goal, the scope, the estimate, and the multiplier it really reflects. Say plainly if it's "same plan, a bit faster" (2x to 3x).

### 2. The multiplier ladder
For 2x, 5x, 10x and 100x, ask: if building this were that much cheaper, what would we do instead? Give each rung:
- **What changes**: same work faster (2x), a lot more of it (5x), a different plan (10x), or a different product or business (100x).
- **The new bottleneck**: what breaks first at that rung (review load, coordination, specs, customer absorption, decisions, maintenance).
- **The check it needs**: what would have to be true to trust the output at that rung.

Recommend the highest rung the team can actually check, not the highest rung. They can skip rungs, but not the checks.

### 3. Divide the estimate by 30
Take each major estimate and divide it by 30 (a quarter becomes about three days, three weeks becomes tomorrow). This is a thought experiment, not a commitment. Ask "what would it take to hit that date?" and sort every answer into one of three groups:
- **Real limits**: people, outside dependencies, security or legal review, customer coordination. Say which can start today.
- **Assumed limits**: rules and rituals built for when building was slow (multi-round design docs, sprint gates, sign-off chains for things you could just prototype).
- **Missing checks**: the automated tests, sandboxes, evals or metrics whose absence forces slow manual review.
Finish with a realistic revised estimate and the reason it isn't the divided-by-30 one.

### 4. Pick the right ambition play
Use whichever ones fit:
- **Backlog clear-out**: "What would it take to ship the top 50 backlog items in a month?" Sort items by risk and how easy they are to check. Low-risk, easy-to-check items go to agents with automated checks, ideally as a nightly habit. Human judgment goes to the few risky ones.
- **Experiment instead of debate**: when building a version is cheaper than a meeting, build it. Funnel: about 10 working prototypes in real code, use them yourselves for a day and cut about half, five-user tests on the rest, a small-group or fake-door test on the top 2 or 3, then an A/B test of the winner against the current version.
- **Build to learn**: for "should we have X?" items, ship a flagged, clearly experimental version to the users who asked for it.
- **Next product**: ask what a new team or an agent-native startup would build in this market. Look at internal tools that could be products, and at the workarounds customers run around the product. Prototype the thing that would replace you.

### 5. Keep or kill, decided before launch
Anything built to learn gets, before launch:
- a written keep threshold (for example, "15% of requesters use it weekly after 30 days") with a date
- a kill date, with killing as the default
- limited reach: a flag, a group of users, an "experimental" label
- an owner who gets credit for killing it
Building is cheap but maintaining isn't, so treat every shipped feature as a promise.

### 6. Signals to track
One signal per limit:
- **Checking**: revert rate. This is the slop meter, so watch it first.
- **Deciding**: time from evidence to decision.
- **Killing**: share of experiments that missed their threshold and were actually killed on time.
Rule: if the team aims bigger and the revert rate climbs, go back a rung and build the checks that were skipped.

### 7. IMPOSSIBLE.md
If the project has a repo, suggest (or, if the user wants, create) an `IMPOSSIBLE.md` that records each task the agent tried and failed: the task, the prompt, the context, the check that failed, and the date. Retry entries when models improve. This answers "can the AI really do that?" with evidence instead of opinion.

## Also push back on the agent's own estimate
Models learned how long work takes from human writing, so they also underestimate what they can do. When handing work to an agent, give it the big goal, guardrails and a clear definition of done, not a script of small steps. Don't take "that's too big" from the agent as final without trying it.

## Output
Deliver a short ambition review, as a doc if the user will keep or share it, otherwise in the reply:
1. Current plan and its real multiplier (one paragraph)
2. Ladder table: rung, what changes, bottleneck, required check
3. Divide-by-30 results: real limits / assumed limits / missing checks, plus the revised estimate
4. Recommended rung and plays, with first steps you can take this week
5. Keep or kill criteria for anything experimental
6. Signals to track, and the IMPOSSIBLE.md starter if relevant

Be concrete and specific to the plan. Don't pad. Name things that are assumptions or that need the user's judgment, and leave those decisions to them.