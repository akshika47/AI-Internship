# Week 3: GRPO and RL Environments

[![Open In Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/akshika47/AI-Internship/blob/main/chinese-ai-models/week-3-grpo-rl/03_grpo_and_rl_env.ipynb)

Train reasoning the DeepSeek-R1 way: sample a group, score with a verifier, push towards the better answers.

| Section | What you do |
|---|---|
| GSM8K + verifier | Correctness and format rewards with self-checks; baseline accuracy |
| Algorithm switches | `ALGO = "grpo" | "dapo" | "dr_grpo"` mapped to TRL flags (`epsilon_high`, `loss_type`, `scale_rewards`, `mask_truncated_completions`) |
| Dynamic sampling | Not built into TRL; an offline pass-rate filter approximates it |
| SQL environment | `SQLEnv` with reset/step, in-memory SQLite, result-set reward, runaway-query guard, trained with `GRPOTrainer` |
| Reward hacking | A recall-only SQL reward and a number-spraying maths answer, each with the fix |

**Runtime:** about 30 to 45 minutes on a Colab T4 with the default 0.5B model. For 1.5B to 4B models (`W3_MODEL=Qwen/Qwen2.5-1.5B-Instruct`, `Qwen/Qwen3-4B`), rent one GPU and set `USE_VLLM = True` after `pip install vllm`. Smoke test: a few minutes on a laptop CPU.

**Env vars:** `W3_MODEL` (model id), `W3_ALGO` (`grpo`, `dapo`, `dr_grpo`).
