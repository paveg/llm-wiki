---
title: MRAgent (Reconstructed Graph Memory)
updated: 2026-06-05
tags: [llm-agents, memory, graph, retrieval, paper]
sources: [../sources/mragent.md]
---

# MRAgent (Reconstructed Graph Memory)

An agent memory system built on the premise that memory should be *reconstructed*,
not merely *retrieved*. It replaces the "retrieve-then-reason" pattern with an
active, multi-step reconstruction over a graph.

## Problem

Passive "retrieve-then-reason" prevents adaptive memory access during inference:
the agent cannot infer new retrieval cues or adjust based on evidence it uncovers
mid-reasoning.

## Method

- **Active reconstruction** — memory access is multi-step; each step conditions on
  accumulated evidence, so the agent can change strategy from intermediate
  findings. This avoids combinatorial path explosion while staying adaptive.
- **Cue–Tag–Content graph** — tags act as semantic bridges between fine-grained
  cues and stored content, giving guidance without reading full episodic detail.
- **Multi-granular memory** — episodic events, semantic knowledge, and
  topic-level abstractions for different reasoning needs.

## Results

- Theoretical proof that active retrieval is **strictly more expressive** than
  passive retrieval.
- **+23% relative** on LoCoMo (Gemini backbone).
- Large token reduction — **118k vs. 632k** for comparable systems.
- Effective on multi-hop and temporal reasoning.

## Related

- [Agent Memory (Characterization)](./agent-memory.md) — MRAgent is an instance of
  the agentic-control-flow paradigm that paper profiles; here it is the design, there the cost analysis.
- [Mage (Memory as Execution State)](./mage.md) — shares the critique of passive
  similarity retrieval; Mage organizes by execution-state tree where MRAgent reconstructs over a graph.
- [MemGate (Trustworthy Memory Search)](./memgate.md) — same "beyond similarity" stance
  from the safety angle (admissibility) rather than retrieval expressiveness.
