# Week 2: LoRA Fine-Tuning and DPO

[![Open In Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/akshika47/AI-Internship/blob/main/chinese-ai-models/week-2-finetune-dpo/02_lora_and_dpo.ipynb)

Teach `Qwen/Qwen2.5-0.5B-Instruct` to return strict JSON, then align it with preferences.

| Section | What you do |
|---|---|
| Data and rubric | Generate a verifiable extraction task; score replies on format and content |
| Baseline | Measure the base model on a held-out set with unseen names |
| LoRA SFT | PEFT + TRL `SFTTrainer`, loss on the answer only, merge the adapter |
| DPO by hand | Write `sequence_logps` and the DPO loss (about 40 lines), train with TRL `DPOTrainer`, check both losses match on the same batch |
| Win rate | Base vs SFT vs SFT + DPO on the rubric; optional LLM judge |

**Runtime:** about 15 minutes on a Colab T4. Smoke test: a few minutes on a laptop CPU.

**Optional:** set `OPENAI_API_KEY` (and optionally `JUDGE_MODEL`) to add an LLM judge. Without it the notebook uses the rubric only.
