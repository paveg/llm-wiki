---
title: MLEvolve
updated: 2026-06-05
tags: [llm-agents, automl, tree-search, paper]
sources: [../sources/mlevolve.md]
---

# MLEvolve

A self-evolving framework for automated machine-learning algorithm discovery,
built on LLM-based ML-engineering agents. It targets three weaknesses of prior
agentic approaches: inter-branch information isolation, memoryless search, and a
lack of hierarchical control.

## Method

- **Progressive MCGS** — extends tree search into a Monte Carlo *graph* search:
  graph-based reference edges let information flow across branches instead of
  staying trapped in one. An entropy-inspired progressive schedule shifts the
  search from exploration toward exploitation over time.
- **Retrospective Memory** — combines static domain knowledge with a dynamic
  global memory, so the search learns from earlier attempts rather than
  re-deriving from scratch on each branch.
- **Adaptive coding modes** — decouple planning from code generation, letting the
  agent reason about strategy separately from emitting code.

## Results

State-of-the-art on MLE-Bench: the highest medal rate and valid-submission rate
within a 12-hour budget — half the standard runtime. It also outperforms
specialized algorithm-discovery methods, including AlphaEvolve, indicating
cross-domain capability.

## Related

- [Agent Memory (Characterization)](./agent-memory.md) — measures the system cost
  of agent memory designs; MLEvolve's Retrospective Memory is an instance of the
  agentic-control-flow paradigm it profiles.
- [RHO (Retrospective Harness Optimization)](./rho.md) — a sibling self-improving
  agent: MLEvolve evolves the solution, RHO evolves the harness itself.
