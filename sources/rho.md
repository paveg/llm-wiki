# Source: RHO (Retrospective Harness Optimization)

Origin: https://arxiv.org/html/2606.05922v1

Title: Retrospective Harness Optimization: Improving LLM Agents via Self-Preference
over Trajectory Rollouts

Authors: Wenbo Pan, Shujie Liu, Chin-Yew Lin, Jingying Zeng, Xianfeng Tang,
Xiangyang Zhou, Yan Lu, Xiaohua Jia (City University of Hong Kong; Microsoft
Research Asia)

Abstract (as fetched 2026-06-06): RHO is a self-supervised method enabling agents
to improve their operational harness (skills, tools, workflows) exclusively from
unlabeled historical trajectories. It selects challenging, diverse tasks from past
execution records, re-attempts them in parallel, and applies self-validation and
consistency checks to find improvement opportunities. Rather than relying on
external validation feedback, it generates competing harness modifications and
selects the strongest via the agent's own preference ranking. Across software
engineering, technical operations, and knowledge work it raises SWE-Bench Pro from
59% to 78% in a single optimization round without external grading.

Problem: traditional harness optimization depends on labeled validation datasets,
which are often impractical to obtain in real deployments — yet agents
continuously generate rich trajectory records. RHO improves harnesses using only
this unlabeled historical experience.

Method (three stages):
1. Coreset Selection — Determinantal Point Processes extract a small subset of
   past tasks that are simultaneously difficult and diverse.
2. Group Rollout — re-executes each task multiple times, analyzing within-
   trajectory correctness and cross-trajectory consistency.
3. Best-of-N Harness Proposal — generates candidate harness modifications from
   these diagnostics, then deploys whichever gets the strongest self-preference.

Key contributions: substantial gains without validation labels (+19 absolute on
SWE-Bench Pro); outperforms feedback-free baselines and competes with
validation-dependent approaches at comparable compute; analysis shows optimized
harnesses target specific failure modes and strengthen long-horizon performance.
