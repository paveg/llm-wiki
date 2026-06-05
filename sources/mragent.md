# Source: MRAgent (Memory is Reconstructed, Not Retrieved)

Origin: https://arxiv.org/html/2606.06036v1

Title: Memory is Reconstructed, Not Retrieved: Graph Memory for LLM Agents

Authors: Shuo Ji, Yibo Li, Bryan Hooi

Abstract (as fetched 2026-06-05): LLM agents struggle to reason over extended
interaction histories. Rather than static retrieval patterns, the authors propose
MRAgent, combining an associative memory graph with active reconstruction. Memory
is a Cue-Tag-Content graph where tags act as semantic bridges. An active
reconstruction mechanism lets the agent iteratively explore and prune retrieval
paths based on accumulated evidence, avoiding combinatorial explosion while
keeping dynamic adaptation. Experiments show up to 23% improvement with reduced
computational cost.

Problem: current memory systems rely on "retrieve-then-reason" paradigms that
prevent adaptive memory access during inference. Passive retrieval fails to infer
new cues or adjust on intermediate evidence found while reasoning.

Method (three innovations):
1. Active reconstruction — memory access is multi-step; each step conditions on
   accumulated evidence, enabling strategy adjustment from intermediate findings.
2. Cue-Tag-Content architecture — tags mediate between fine-grained cues and
   memory contents, giving semantic guidance without reading full episodic detail.
3. Multi-granular organization — episodic (events), semantic (stable knowledge),
   and topic-level abstractions.

Key results: theoretical proof that active retrieval is strictly more expressive
than passive retrieval; 23% relative improvement on LoCoMo (Gemini backbone);
token reduction (118k vs 632k for comparable systems); effective on multi-hop and
temporal reasoning.
