# OMP project workflow

For implementation requests started with `engineer.bat`, `scientist.bat`, `junior.bat`, or `genius.bat`, delegate implementation to the project worker named `worker`. Review each result. If the worker cannot be discovered or spawned, report that instead of implementing the delegated work in the main session. The worker must not spawn child agents.

For complex changes, split the work into small subtasks and invoke the worker sequentially, one subtask at a time. Treat 130k tokens as the worker's total context budget, including instructions, repository context, and output. The worker runs a local GPU model with more limited reasoning than the cloud models, so give it bounded tasks, relevant context, and clear completion criteria; review each result before assigning the next subtask.

`solo.bat` is the direct execution profile: local Qwen runs as the main session and handles repository work there.
