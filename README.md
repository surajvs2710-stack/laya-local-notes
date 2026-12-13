# Laya — local evaluation notes (explain-only)

By Suraj Singh. Notes and launcher glue only — **no Laya code or model weights are included or republished here.**

## What Laya is

[Laya](https://github.com/NandhaKishorM/laya) is a third-party open-source System 1 decision model by Nandakishor M / Convai Innovations (see also [Hugging Face: convaiinnovations/laya](https://huggingface.co/convaiinnovations/laya)). Its package metadata describes it as a "fast, non-autoregressive System 1 decision engine with calibrated probabilities" and lists Apache-2.0. OpenJev's upstream README lists `laya-1.0` as a 421M text model (1,024 tokens, up to 255 choices, PyTorch GPU/CPU) — treat upstream docs as authoritative. Locally it was evaluated as an installed package (`laya-serve`), not from a vendored source tree.

## How it is evaluated/used in this setup

- Run locally on CPU via the upstream `laya-serve` entry point, bound to localhost.
- Compared as one backend among small typed-decision encoders (e.g. alongside Verdict via OpenJev) for proceed / verify-first / stop-and-ask style routing.
- Caution recorded in local practice: agreement between similar small encoders is weak, correlated evidence; a backend is not trusted on a new task type without held-out evaluation, and low-confidence/ambiguous outputs abstain rather than decide.
- No weights, datasets, or evaluation data are published here.

## Use

1. Install Laya yourself from upstream/PyPI following its docs, in a venv.
2. Point `LAYA_VENV` at that venv, then run `./start-laya.sh`.
3. Check `curl http://127.0.0.1:8090/health`.

## Licence

Notes and `start-laya.sh` in this repo: Apache-2.0 (see LICENSE). Laya itself remains under its upstream licence and authorship; see NOTICE.
