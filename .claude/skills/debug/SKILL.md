---
name: debug
description: Systematic debugging of an issue
argument-hint: "<error-description>"
user-invocable: true
context: fork
agent: on-call-debugger
---

# Systematic Debugging

1. **Understand the problem**: parse $ARGUMENTS for error messages, symptoms, context
2. **Formulate hypotheses** (3-5 ranked by likelihood):
   - Recent code change introduced bug
   - Configuration/environment issue
   - External service dependency failure
   - Data integrity problem
   - Race condition or timing issue
3. **Gather evidence** for each:
   - Search logs: `grep -r "ERROR\|Exception\|FATAL" logs/ | tail -50`
   - Check recent changes: `git log --oneline -20`
   - Trace code execution from entry point to error
   - Check config and environment variables
   - Check external service status
4. **Test hypotheses**: for each, find evidence to confirm or rule out
5. **Isolate root cause**: narrow to specific code, config, or data
6. **Suggest fix**: minimal change that addresses root cause, explain WHY it works
7. **Prevent recurrence**: suggest test, monitoring, or validation to catch this in future
