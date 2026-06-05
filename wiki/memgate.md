---
title: MemGate (Trustworthy Memory Search)
updated: 2026-06-06
tags: [llm-agents, memory, safety, security, paper]
sources: [../sources/memgate.md]
---

# MemGate (Trustworthy Memory Search)

A memory layer for personal AI agents that treats *similarity* as necessary but
not sufficient. Where most "beyond similarity" work targets accuracy, MemGate
targets **safety and reliability**: a semantically relevant memory can still be
*inadmissible* in the current context.

## Problem — the admissibility gap

Retrieving memories by similarity alone admits contextually inappropriate ones,
producing four failure modes:

- **Cross-domain leakage** — private information surfaces across contexts.
- **Sycophancy** — the model abandons objectivity to match stored beliefs.
- **Tool-call drift** — personality traits bias safety-critical parameters.
- **Memory-induced jailbreaks** — adversaries plant benign memories to legitimize
  later harmful requests.

Memory-enabled agents fail far more often on these than memory-free baselines.

## Method

MemGate is a lightweight neural **gating module** (9M params, 35.1MB) between the
vector store and the LLM. It performs **task-conditioned memory admission**:
query-conditioned masks attenuate problematic dimensions while preserving useful
semantic content. It runs on frozen embeddings without modifying the LLM or the
memory database, trained via Direct Preference Optimization with a preservation
penalty.

## Results

- Cross-domain leakage **27.0% → 3.5%** (GPT-4o-mini).
- Jailbreak success **16.8% → 4.4%**.
- Utility *up*, not down — LoCoMo F1 **38.9 → 40.8**.
- Negligible latency overhead (**<0.15 s**).

## Related

- [Agent Memory (Characterization)](./agent-memory.md) — MemGate is an admission
  layer over retrieval; the taxonomy/cost frame situates where such a gate sits.
- [MRAgent (Reconstructed Graph Memory)](./mragent.md) — shares the "similarity is
  insufficient" critique, but for accuracy/coherence rather than safety.
- [Mage (Memory as Execution State)](./mage.md) — also rejects similarity
  organization; Mage for execution-state coherence, MemGate for admissibility/safety.
