# OMP project workflow

For implementation requests started with engineer.bat, scientist.bat, or student.bat, the main OMP session must delegate the implementation to the project subagent named `worker`, which uses the local Strata Qwen model. Do not implement the assigned changes in the main session. Wait for the worker, then inspect and review its changes. If the worker cannot be discovered or spawned, report that failure instead of silently implementing the work directly. The worker must not spawn child agents.

When started with worker.bat, the main OMP session is already running the local Qwen model. Do the requested repository work directly in that session. Do not delegate or spawn subagents; worker.bat omits the task tool.
