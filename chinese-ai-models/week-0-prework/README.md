# Week 0: Prework, Foundations Refresher

[![Open In Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/akshika47/AI-Internship/blob/main/chinese-ai-models/week-0-prework/00_foundations_refresher.ipynb)

Do this before the first live session. It covers the four ideas the rest of the course leans on.

| Section | What you do |
|---|---|
| Tensors | Shapes, broadcasting, the matmul inside every linear layer |
| Autograd | Check `loss.backward()` against calculus, write a tiny gradient descent loop |
| Softmax and cross-entropy | Write both by hand, numerically stable, and match PyTorch |
| KL divergence | Write it, see that it is asymmetric, connect it to cross-entropy |
| Bigram model | Train a character-level bigram model and sample from it |

**Runtime:** CPU, under a minute. No downloads, no GPU, no API keys.

**Smoke test:** `SMOKE_TEST=1 jupyter nbconvert --to notebook --execute 00_foundations_refresher.ipynb`
