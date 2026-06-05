---
title: Agent Memory (Characterization)
updated: 2026-06-05
tags: [llm-agents, memory, rag, systems, paper]
sources: [../sources/agent-memory.md]
---

# Agent Memory (Characterization)

The first systems-level characterization of how LLM agents store, retrieve, and
update memory across sessions for long-horizon tasks. Where most work proposes a
new memory design, this paper measures the cost behavior of existing ones.

## Problem

As agents reason over time, interaction histories outgrow the context window.
Longer contexts do not remove three limits: multi-session interaction exceeds any
fixed budget, prefill cost grows quadratically with history length, and reasoning
fidelity degrades over long sequences.

## Taxonomy (four paradigms)

- **I. Long-context memory** — keep the full history in the prompt.
- **II. Flat RAG memory** — deterministic indexing and retrieval.
- **III. Structure-augmented RAG** — LLM-extracted facts or graphs over the store.
- **IV. Agentic control flow** — the LLM itself decides what to write.

A phase-aware profiling harness attributes cost to construction, retrieval, and
generation; ten systems are characterized on MemoryAgentBench and MemoryArena.

## Key findings

- **Construction dominates** the lifecycle — for LLM-mediated systems,
  construction energy exceeds the total query-phase energy across 300 queries.
- Construction is **embedding- and prefill-bound**, which clashes with
  latency-sensitive QA serving.
- **No system optimizes all three axes**; each sits somewhere on a
  construction-versus-query cost frontier.
- Per-session construction time spans **five orders of magnitude** — BM25
  milliseconds to agentic tens of seconds.
- Agentic paradigms show **superlinear token-cost growth** with memory size,
  making compaction policies necessary.

## Related

- [MLEvolve](./mlevolve.md) — uses a Retrospective Memory (closest to paradigm IV,
  agentic control flow); this paper measures the cost regime such memory incurs.
- [MRAgent (Reconstructed Graph Memory)](./mragent.md) — a concrete agentic-memory
  design (active reconstruction over a graph) that this paper's taxonomy classifies.
- [Mage (Memory as Execution State)](./mage.md) — another agentic design, organizing
  memory by execution-state tree rather than the semantic similarity this paper profiles.
- [MemGate (Trustworthy Memory Search)](./memgate.md) — an admission/gating layer over
  retrieval addressing the safety axis (leakage, jailbreaks) this characterization does not.
