# Week 1: The Modern Transformer

[![Open In Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/akshika47/AI-Internship/blob/main/chinese-ai-models/week-1-transformer/01_modern_transformer.ipynb)

Build the architecture that Qwen, DeepSeek and Kimi share, then the three choices that set serving cost.

| Section | What you do |
|---|---|
| GPT from scratch | About 300 lines: RoPE, RMSNorm, SwiGLU, weight tying, trained on tiny Shakespeare |
| KV cache | Add it, prove it matches the full forward pass, measure the decode speed-up |
| GQA | Share key/value heads and compare KV bytes per token and loss |
| Mixture of Experts | Top-2 routing; watch experts collapse without load balancing, fix it with an aux loss |
| Real-model maths | KV-cache size for Qwen2.5 and DeepSeek-V3 (MLA), active vs total params for DeepSeek-V3 and Qwen3-30B-A3B, the 6ND rule |

**Runtime:** about 15 minutes on a Colab T4 (the default 2000 steps per model). CPU works but is slower. Smoke test: under a minute on a laptop.

**Exercises:** DeepSeek-V3's auxiliary-loss-free balancing, a shared expert, and the longest context Qwen2.5-7B can serve on a 24 GB GPU.
