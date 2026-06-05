# Source: MLEvolve

Origin: https://arxiv.org/abs/2606.06473

Title: MLEvolve: A Self-Evolving Framework for Automated Machine Learning
Algorithm Discovery

Authors: Shangheng Du, Xiangchao Yan, Jinxin Shi, Zongsheng Cao, Shiyang Feng,
Zichen Liang, Boyuan Sun, Tianshuo Peng, Yifan Zhou, Xin Li, Jie Zhou, Liang He,
Bo Zhang, Lei Bai

Subjects: Artificial Intelligence (cs.AI); Computation and Language (cs.CL)

Abstract (as fetched 2026-06-05): The paper addresses limitations in LLM-based
machine learning engineering agents — inter-branch information isolation,
memoryless search, and lack of hierarchical control. It proposes MLEvolve, which
extends tree search into Progressive MCGS with graph-based reference edges for
cross-branch information flow and uses an entropy-inspired progressive schedule
to shift from exploration to exploitation. The framework introduces Retrospective
Memory combining domain knowledge with dynamic global memory, plus adaptive
coding modes decoupling planning from code generation.

Key results: state-of-the-art on MLE-Bench, including the highest medal rate and
valid submission rate within a 12-hour budget (half the standard runtime); also
outperforms specialized algorithm-discovery methods including AlphaEvolve,
demonstrating cross-domain capability.
