# Source: MemGate (Beyond Similarity — Trustworthy Memory Search)

Origin: https://arxiv.org/html/2606.06054v1

Title: Beyond Similarity: Trustworthy Memory Search for Personal AI Agents

Authors: Jiawen Zhang, Kejia Chen, Jiachen Ma, Yangfan Hu, Lipeng He, Yechao
Zhang, Jian Liu, Xiaohu Yang, Tianwei Zhang, Ruoxi Jia

Subject: Artificial Intelligence (cs.AI)

Abstract (as fetched 2026-06-06): Personal AI agents depend on long-term memory
for persistent personalization, but existing memory architectures retrieve based
solely on semantic similarity to the current query — a flawed approach that
creates security and reliability gaps.

Problem — the "admissibility gap": semantically related memories may still be
contextually inappropriate, leading to cross-domain leakage (private info
exposure), sycophancy (abandoning objectivity to align with stored beliefs),
tool-call drift (personality traits biasing safety-critical parameters), and
memory-induced jailbreaks (adversaries planting benign memories to legitimize
harmful requests). Memory-enabled agents show dramatically higher failure rates
than memory-free baselines across these dimensions.

Method — MemGate: a lightweight neural gating module (9M parameters, 35.1MB)
positioned between vector storage and the backbone LLM. Performs task-conditioned
memory admission: computes query-conditioned masks over memory representations,
attenuating problematic dimensions while preserving beneficial semantic content.
Operates on frozen embeddings without modifying the LLM or memory database.
Trained with Direct Preference Optimization plus a preservation penalty to keep
utility while suppressing unsafe memories.

Key results: cross-domain leakage 27.0% -> 3.5% (GPT-4o-mini); jailbreak success
16.8% -> 4.4%; utility improved (LoCoMo F1 38.9 -> 40.8); negligible retrieval
latency overhead (<0.15 s).
