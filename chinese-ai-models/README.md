# Chinese AI Models: Build, Train and Ship LLMs the DeepSeek, Qwen and Kimi Way

Code for the TAI Labs 4-week Maven course. You build a modern transformer from scratch, fine-tune Qwen with LoRA and DPO, train reasoning with GRPO and your own RL environment, then serve and benchmark an open model and decide when self-hosting pays.

Every lab is a single notebook that opens in Colab and runs on a free T4. Each one also has a `SMOKE_TEST` mode that shrinks it to run end to end on a laptop CPU in a few minutes.

## Week by week

| Week | Topic | Notebook | Colab |
|---|---|---|---|
| 0 | Prework: tensors, autograd, softmax and cross-entropy by hand, KL divergence, a bigram model | [`week-0-prework/00_foundations_refresher.ipynb`](week-0-prework/00_foundations_refresher.ipynb) | [![Open In Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/akshika47/AI-Internship/blob/main/chinese-ai-models/week-0-prework/00_foundations_refresher.ipynb) |
| 1 | The modern transformer: GPT from scratch with RoPE, RMSNorm, SwiGLU; KV cache, GQA, MoE; DeepSeek-V3 and Qwen maths; 6ND | [`week-1-transformer/01_modern_transformer.ipynb`](week-1-transformer/01_modern_transformer.ipynb) | [![Open In Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/akshika47/AI-Internship/blob/main/chinese-ai-models/week-1-transformer/01_modern_transformer.ipynb) |
| 2 | LoRA SFT of Qwen2.5-0.5B-Instruct, DPO written by hand and checked against TRL, before/after win rate | [`week-2-finetune-dpo/02_lora_and_dpo.ipynb`](week-2-finetune-dpo/02_lora_and_dpo.ipynb) | [![Open In Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/akshika47/AI-Internship/blob/main/chinese-ai-models/week-2-finetune-dpo/02_lora_and_dpo.ipynb) |
| 3 | GRPO on GSM8K with a verifier reward, DAPO and Dr. GRPO switches, a SQL RL environment, reward hacking | [`week-3-grpo-rl/03_grpo_and_rl_env.ipynb`](week-3-grpo-rl/03_grpo_and_rl_env.ipynb) | [![Open In Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/akshika47/AI-Internship/blob/main/chinese-ai-models/week-3-grpo-rl/03_grpo_and_rl_env.ipynb) |
| 4 | Serve quantised Qwen2.5 with vLLM, benchmark TTFT, tokens/sec and concurrency, cost per 1M tokens, the fine-tune vs RAG vs prompt vs switch decision | [`week-4-serving/04_serve_and_benchmark.ipynb`](week-4-serving/04_serve_and_benchmark.ipynb) | [![Open In Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/akshika47/AI-Internship/blob/main/chinese-ai-models/week-4-serving/04_serve_and_benchmark.ipynb) |
| Capstone | RL environment track or applied fine-tune + self-host track, demo on Tue 26 Jan 2027 | [`capstone/README.md`](capstone/README.md) | |

Each week folder has its own README with goals, runtime and exercises.

## How to run

### Colab (recommended)

Click a badge above, then **Runtime > Change runtime type > T4 GPU**. The first cell installs the pinned libraries it needs (Colab already has PyTorch). Weeks 0 and 1 also run fine on a CPU runtime.

To try the quick version in Colab, run this in a cell before the setup cell:

```python
import os; os.environ["SMOKE_TEST"] = "1"
```

### Local

```bash
cd chinese-ai-models
uv venv --python 3.12 .venv          # or: python3.12 -m venv .venv
source .venv/bin/activate
uv pip install -r requirements.txt   # or: pip install -r requirements.txt
jupyter notebook                     # add `notebook` or use VS Code if you want a UI
```

### Smoke test every notebook

```bash
bash scripts/smoke_test.sh               # all notebooks, SMOKE_TEST=1, headless
bash scripts/smoke_test.sh "week-3*"     # one week
```

The script prints PASS or FAIL and the runtime for each notebook.

## Compute notes

| Week | Full lab | Smoke test (laptop CPU) | Downloads |
|---|---|---|---|
| 0 | CPU, seconds | seconds | none |
| 1 | T4 about 15 min (CPU works, slower) | under a minute | tiny Shakespeare, 1 MB (embedded fallback) |
| 2 | T4 about 15 min | a few minutes | Qwen2.5-0.5B-Instruct, about 1 GB |
| 3 | T4 about 30 to 45 min with 0.5B; rent a GPU for 1.5B to 4B models with vLLM generation | a few minutes | Qwen2.5-0.5B-Instruct, GSM8K (a few MB) |
| 4 | T4 for vLLM; about 10 min including install | a couple of minutes on the CPU fallback | Qwen2.5-1.5B-Instruct-AWQ (about 1 GB) on GPU, Qwen2.5-0.5B-Instruct on CPU |

- **GPU only:** the vLLM server in week 4 needs a CUDA GPU. Without one, the notebook skips it and runs a clearly marked CPU fallback server so the same benchmark code still runs. You can also point it at Ollama or llama.cpp with `BENCH_BASE_URL`.
- **Model size cap:** RL labs stay at or below about 4B parameters so they fit one rented GPU. The default everywhere is the 0.5B model so a free T4 is enough.
- **API keys are optional.** Week 2 can use an LLM judge if `OPENAI_API_KEY` is set and skips it otherwise. No notebook stores or needs a key to run.
- **Prices** in week 4 are third-party list prices quoted for comparison. Recheck them before you rely on them.

Questions during the course go in the Maven cohort space. Built by TAI Labs.
