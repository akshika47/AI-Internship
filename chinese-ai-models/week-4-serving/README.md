# Week 4: Serve, Benchmark and Decide

[![Open In Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/akshika47/AI-Internship/blob/main/chinese-ai-models/week-4-serving/04_serve_and_benchmark.ipynb)

Put an open model behind an OpenAI-compatible endpoint, measure it, and price it.

| Section | What you do |
|---|---|
| vLLM (GPU path) | Serve `Qwen/Qwen2.5-1.5B-Instruct-AWQ` with `vllm serve`; skipped automatically without CUDA |
| CPU fallback | A clearly marked teaching server (stdlib HTTP + transformers) that speaks the same API, so the benchmark runs anywhere |
| Client | Call either server with the `openai` Python client |
| Benchmarks | TTFT, decode tokens/sec, throughput and p50/p95 latency under concurrency |
| Cost | Cost per 1M tokens from measured throughput vs closed and DeepSeek API prices (third-party prices, recheck) |
| Decision framework | Fine-tune vs RAG vs prompt vs switch model, and a self-host checklist |

**Runtime:** about 10 minutes on a Colab T4 including the vLLM install. Smoke test: a couple of minutes on a laptop CPU.

**Env vars:** `VLLM_MODEL`, `BENCH_BACKEND=cpu` (force the fallback), `BENCH_BASE_URL` / `BENCH_MODEL` (benchmark Ollama, llama.cpp or any OpenAI-compatible server), `GPU_PRICE_PER_HOUR`.
