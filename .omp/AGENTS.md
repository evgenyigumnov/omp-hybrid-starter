# OMP project workflow

The instructions in this file apply regardless of which project batch launcher starts OMP. The main OMP session accepts the request and acts as orchestrator. Give all repository research, file changes, and shell commands to the sole project subagent, worker, which is pinned to the local Strata Qwen model. Use only worker for delegation.

Give worker a focused assignment with the relevant paths, constraints, and expected result. Wait for its blocking response, review changed files and verification evidence, and send focused follow-up work to worker when needed. Worker has no child agents.
