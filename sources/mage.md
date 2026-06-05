# Source: Mage (Memory as Execution State Management)

Origin: https://arxiv.org/html/2606.06090v1

Title: Beyond Semantic Organization: Memory as Execution State Management for
Long-Horizon Agents

Authors: Yaoqi Chen, Haibin Lai, Yuru Feng, Chuyu Han, Qianxi Zhang, Baotong Lu,
Menghao Li, Xinjiang Wang, Zhirui Wang, Shusen Xu, Zengzhong Li, Zewen Jin,
Hao Wu, Cheng Li, Qi Chen

Abstract (as fetched 2026-06-06): LLM-based agents increasingly tackle
long-horizon tasks with interdependent decisions, where each action reshapes
future constraints and intermediate errors can cascade. Existing RAG and agent
memory systems organize histories by semantic similarity, retrieving
content-relevant entries at decision time. The authors argue this design
mismatches execution-state dependencies: it fragments decision trajectories and
mixes valid and erroneous traces, hindering coherent state reconstruction and
error isolation.

Method — Mage (Memory as Agent-Guided Exploration): reorganizes agent memory as a
hierarchical two-layer execution state tree rather than a semantic retrieval
system. Stores raw action-observation traces in the bottom layer; compresses
completed subgoals into summaries in the top layer; derives current state from
the active root-to-path rather than semantic queries. Four coupled operations:
Grow (extend traces), Compress (summarize boundaries), Maintain (validate
summaries), Revise (isolate errors via branching).

Key results on MemoryArena: task success-rate improvements of 7.8-20.4 percentage
points over baselines; 55.1% reduction in token consumption versus long-context
approaches; consistent gains across domains and backend models.
