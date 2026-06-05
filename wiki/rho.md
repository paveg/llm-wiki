---
title: RHO (Retrospective Harness Optimization)
updated: 2026-06-06
tags: [llm-agents, harness, self-improvement, swe-bench, paper]
sources: [../sources/rho.md]
---

# RHO (Retrospective Harness Optimization)

A self-supervised method that improves an agent's **harness** — its skills, tools,
and workflows — using only unlabeled historical trajectories, with no external
validation labels or grading.

## Problem

Conventional harness optimization needs labeled validation data to guide changes,
which is often impractical in real deployments. But agents continuously produce
rich trajectory records; RHO turns that unlabeled experience into the improvement
signal.

## Method (three stages)

1. **Coreset Selection** — Determinantal Point Processes pick a small set of past
   tasks that are both difficult and diverse.
2. **Group Rollout** — re-run each task several times; read within-trajectory
   correctness and cross-trajectory consistency as diagnostic signals.
3. **Best-of-N harness proposal** — generate competing harness modifications from
   those signals and deploy whichever wins the agent's own **self-preference**
   ranking (no external grader).

## Results

- **SWE-Bench Pro 59% → 78%** in a single optimization round, with no external
  grading (+19 points absolute).
- Beats feedback-free baselines and competes with validation-dependent methods at
  comparable compute.
- Optimized harnesses target specific failure modes and especially strengthen
  long-horizon tasks.

## Related

- [MLEvolve](./mlevolve.md) — another self-improving agent: MLEvolve evolves the
  *solution* (ML algorithms) via search + memory, RHO evolves the *harness* itself
  via self-preference over re-rolled trajectories.
