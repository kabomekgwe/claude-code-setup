---
paths:
  - "src/mastra/**"
  - "mastra.config.*"
---

# Mastra.ai Rules

## Tool Definitions
- EVERY tool MUST have Zod `inputSchema` and `outputSchema`
- Tool `description` is critical — LLMs use it to decide when to invoke
- Keep tools focused and composable (one action per tool)
- Use `createTool()` from `@mastra/core/tools`

## Agent Design
- Keep agents focused on a single domain (don't make Swiss Army knife agents)
- Use `provider/model-name` format for LLM models (e.g., `anthropic/claude-sonnet`)
- List only the tools each agent actually needs
- Write clear, detailed `instructions` (the agent's system prompt)
- Use `new Agent()` from `@mastra/core/agent`

## Workflow Orchestration
- Use workflows for deterministic, multi-step processes
- Use agents for open-ended reasoning tasks
- Steps created with `createStep()`, chained with `.then()`, finalized with `.commit()`
- Workflows can invoke agents as steps when reasoning is needed

## Registration
- Register ALL agents, tools, and workflows in the Mastra instance (`src/mastra/index.ts`)
- Unregistered resources are invisible to the framework and Dev Studio

## Quality
- Write custom scorers/evals for every agent (measure quality over time)
- Test tools independently before giving them to agents
- Use Mastra Dev Studio (port 4111) for interactive testing

## Anti-Patterns
- Monolithic agents that try to do everything
- Skipping Zod schemas on tools
- Not registering resources in the Mastra instance
- Using agents for deterministic flows (use workflows)
- Ignoring evals (no way to know if agents are getting worse)
- Hardcoding model names instead of provider/model format
