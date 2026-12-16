# Capstone

Pick one track. Both end with a working artefact, an honest evaluation, and a short live demo in the final session on **Tuesday 26 January 2027**.

## Track A: Build an RL environment

Design an environment where a model can learn a skill from a checkable reward, then show that training on it moves a number.

**Ideas:** SQL over a schema you choose (extend the week 3 `SQLEnv`), unit-test-graded Python functions, JSON tool calls checked against an API spec, spreadsheet formulas, regex synthesis, a small text game.

**Deliverables**
1. The environment as Python code: `reset`, `step`, and a reward function with self-checks for correct, wrong and malformed actions.
2. At least 30 tasks, with a held-out split the model never trains on.
3. A GRPO (or DAPO / Dr. GRPO) run with TRL on a model of at most 4B parameters, with the reward curve.
4. Held-out accuracy before and after training.
5. One reward-hacking attempt you tried against your own reward, and how your reward blocks it.

## Track B: Applied fine-tune and self-host

Take a real narrow task, fine-tune an open model for it, serve it, and decide whether it beats the alternatives.

**Ideas:** structured extraction from your own documents, a support-ticket classifier, a house-style rewriter, a domain-specific SQL or code helper.

**Deliverables**
1. A dataset of at least 200 examples with a held-out test set, plus a rubric or automatic metric.
2. Baselines: the base model with your best prompt, and (if relevant) a RAG version.
3. A LoRA SFT run, optionally followed by DPO, on Qwen2.5 or another open model.
4. The fine-tuned model served behind an OpenAI-compatible endpoint (vLLM on a GPU, or Ollama / llama.cpp), with TTFT, tokens/sec and throughput at a realistic concurrency.
5. A one-page decision memo: fine-tune vs prompt vs RAG vs switch model, with cost per 1M tokens and the numbers behind the call.

## Rubric (100 points)

| Criterion | Points | What earns full marks |
|---|---|---|
| Problem and evaluation design | 25 | Clear task, held-out data, a metric you can explain in one sentence |
| Technical execution | 25 | Code runs from a clean checkout, training is configured sensibly, results are reproducible |
| Results and honesty | 20 | Before/after numbers on held-out data, failure cases shown, no cherry-picking |
| Reward or data quality | 15 | Track A: exact, sandboxed, hack-resistant reward. Track B: clean labels, realistic examples |
| Demo and communication | 15 | Stays in time, shows the thing working, ends with a clear recommendation |

Notebooks that only run with an API key you did not provide, or results without a held-out set, cap the technical score at 10.

## Demo format (final session, Tue 26 Jan 2027)

- **5 minutes per person or team, plus 2 minutes of questions.** Hard stop.
- **Minute 1:** the problem and why it matters, in plain words.
- **Minutes 2 to 3:** a live run. Track A: the environment scoring a good, a bad and a hacked action, then the reward curve. Track B: a request to your served model and the benchmark table.
- **Minute 4:** before/after numbers on held-out data, and one failure case.
- **Minute 5:** what you would do next and your recommendation (ship it, change it, or drop it).
- Submit a link to your repo or notebook in the Maven cohort space before the session starts.

TAI Labs reviewers score live using the rubric above and send written feedback within a week.
