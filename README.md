# omp-hybrid-starter

A hybrid OMP setup with cloud profiles and a local Qwen worker.

## Setup

1. Install OMP. For cloud profiles, sign in with `omp login openai-codex`.
2. Check the Qwen endpoint in `models.yml` and run `setup.bat` once.

## Run

Run a batch file from the repository:

- `engineer.bat` — engineering tasks (head: `openai-codex/gpt-6.1-terra`; worker for implementation: `strata130k/qwen4-35b-a3b-130k`).
- `genius.bat` — tasks using `openai-codex/gpt-6.2-astra` with medium reasoning (worker for implementation: `strata130k/qwen4-35b-a3b-130k`).
- `scientist.bat` — research tasks (head: `openai-codex/gpt-6.2-sol`; worker for implementation: `strata130k/qwen4-35b-a3b-130k`).
- `junior.bat` — learning tasks (head: `openai-codex/gpt-6-luna`; worker for implementation: `strata130k/qwen4-35b-a3b-130k`).
- `solo.bat` — tasks handled directly by local Qwen (head: `strata130k/qwen4-35b-a3b-130k`; no delegated worker).

Cloud profiles follow `AGENTS.md` and delegate implementation work to the project worker named `worker`. `solo.bat` runs that local Qwen model in the main session.
