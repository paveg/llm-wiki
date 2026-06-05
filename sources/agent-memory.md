# Source: Agent Memory (Characterization)

Origin: https://arxiv.org/html/2606.06448v1

Title: Agent Memory: Characterization and System Implications of Stateful
Long-Horizon Workloads

Authors: Yasmine Omri, Ziyu Gan, Zachary Broveak, Robin Geens, Zexue He,
Alex Pentland, Marian Verhelst, Tsachy Weissman, Thierry Tambe

Abstract (as fetched 2026-06-05): The first systems characterization of agent
memory — how LLM agents persistently store, retrieve, and update memory across
sessions for long-horizon tasks. Introduces a taxonomy across construction,
storage, retrieval, and mutability dimensions; a profiling framework tracking
costs across construction, retrieval, and generation phases; characterizes ten
representative systems across two benchmarks; and derives ten deployment
recommendations.

Problem: as agents reason over time, interaction histories exceed context
windows. Three limits persist despite longer contexts — multi-session
interactions exceed any fixed budget, prefill cost scales quadratically with
history length, and reasoning fidelity degrades over long sequences. Existing
memory systems differ dramatically in design yet their system-level behavior is
unmeasured.

Four-paradigm taxonomy: (I) long-context memory (full history in prompt),
(II) flat RAG memory (deterministic indexing), (III) structure-augmented RAG
(LLM-extracted facts/graphs), (IV) agentic control flow (LLM-controlled writes).
Phase-aware profiling harness attributes cost to construction, retrieval, and
generation; ten systems characterized across MemoryAgentBench and MemoryArena.

Key findings: construction dominates the lifecycle (construction energy exceeds
total query-phase energy across 300 queries for LLM-mediated systems);
construction is embedding- and prefill-dominated; no system optimizes all three
axes at once (systems sit on a construction-vs-query cost frontier); per-session
construction time spans five orders of magnitude (BM25 milliseconds to agentic
tens of seconds); agentic paradigms show superlinear token-cost growth with
memory size, requiring compaction policies.
