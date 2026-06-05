---
title: Mage (Memory as Execution State)
updated: 2026-06-06
tags: [llm-agents, memory, long-horizon, state, paper]
sources: [../sources/mage.md]
---

# Mage (Memory as Execution State)

An agent memory design for long-horizon tasks that rejects organizing memory by
*semantic similarity* and instead organizes it by *execution state*. The claim:
similarity retrieval fragments a decision trajectory and mixes correct with
erroneous traces, so the agent cannot reconstruct state coherently or isolate
errors.

## Problem

In long-horizon tasks, each action reshapes future constraints and intermediate
errors cascade. Retrieving "content-relevant" entries by similarity at decision
time mismatches these execution-state dependencies.

## Method

Memory is a **hierarchical two-layer execution state tree**, not a retrieval store:

- **Bottom layer** — raw action–observation traces.
- **Top layer** — completed subgoals compressed into summaries.
- Current state comes from the **active root-to-path**, not a semantic query.
- Four coupled operations: **Grow** (extend traces), **Compress** (summarize at
  boundaries), **Maintain** (validate summaries), **Revise** (isolate errors by
  branching).

## Results

On MemoryArena: task success-rate gains of **+7.8 to +20.4 points** over
baselines and a **55.1% token reduction** versus long-context approaches,
consistent across domains and backend models.

## Related

- [Agent Memory (Characterization)](./agent-memory.md) — Mage is another agentic
  memory design; that paper's taxonomy and cost frontier place it against
  similarity-retrieval paradigms.
- [MRAgent (Reconstructed Graph Memory)](./mragent.md) — a parallel critique of
  passive similarity retrieval: MRAgent reconstructs over a graph, Mage tracks an
  execution-state tree with explicit error isolation.
- [MemGate (Trustworthy Memory Search)](./memgate.md) — also "beyond similarity," but
  motivated by safety/admissibility rather than execution-state coherence.
