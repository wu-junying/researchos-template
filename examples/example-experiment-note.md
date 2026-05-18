---
type: experiment
status: finished
project: P001_GPU_Direction_Exploration
repo: R001_Triton_Experiments
date: 2026-05-18
gpu: A100
machine: lab-gpu-01
driver: 550.xx
cuda: "12.4"
commit: abcdef1
seed: 0
warmup: 25
repeat: 100
result_dir: ~/work/experiments/softmax/results/2026-05-18/
---

# X2026-05-18 Triton Softmax Baseline

## 目的

建立 baseline latency，给后续 kernel variation 做参照。

