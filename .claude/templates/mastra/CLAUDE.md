# Mastra.ai Project

## Stack
- Mastra (@mastra/core) + TypeScript
- Zod for all schemas (tools, workflows, validation)
- Vercel AI SDK (ai package) for LLM abstraction
- pgvector / Pinecone / Qdrant for vector storage (RAG)
- @mastra/memory for conversation management
- Vitest for testing

## Project Structure
```
src/
└── mastra/
    ├── index.ts              # Central Mastra instance (registers everything)
    ├── agents/               # AI agent definitions
    │   ├── assistant.ts      # General assistant agent
    │   └── researcher.ts     # Research-focused agent
    ├── tools/                # Tool definitions (Zod-validated)
    │   ├── search-tool.ts
    │   ├── db-tool.ts
    │   └── api-tool.ts
    ├── workflows/            # Deterministic multi-step workflows
    │   └── onboarding.ts
    ├── scorers/              # Evaluation metrics for agent quality
    │   └── accuracy.ts
    └── mcp/                  # MCP server definitions (optional)
.env                          # API keys (OPENAI_API_KEY, etc.)
.env.example                  # Template for required env vars
```

## Commands
- `npx create-mastra@latest` — Scaffold new project
- `npx mastra dev` — Dev server + Studio (port 4111)
- `npx mastra build` — Build to Hono server
- `npx mastra start` — Run production server
- `npm run test` — Run tests

## Key Conventions

### Agent Definition
```typescript
import { Agent } from '@mastra/core/agent'

export const researchAgent = new Agent({
  id: 'research-agent',
  name: 'Research Agent',
  instructions: 'You are a research assistant. Use tools to find accurate answers.',
  model: 'anthropic/claude-sonnet',  // provider/model-name format
  tools: { searchTool, dbTool },
})
```
- Use `provider/model-name` format (supports 40+ providers)
- Keep agents focused on single domains
- List only the tools each agent needs

### Tool Creation
```typescript
import { createTool } from '@mastra/core/tools'
import { z } from 'zod'

export const searchTool = createTool({
  id: 'search-web',
  description: 'Search the web for information',
  inputSchema: z.object({ query: z.string().describe('Search query') }),
  outputSchema: z.object({ results: z.array(z.string()) }),
  execute: async ({ context: { query } }) => {
    const results = await searchAPI(query)
    return { results }
  },
})
```
- EVERY tool requires Zod `inputSchema` and `outputSchema`
- `description` is critical — LLM uses it to decide when to call the tool
- Keep tools focused and composable

### Workflow Orchestration
```typescript
import { createWorkflow, createStep } from '@mastra/core/workflows'

const enrichStep = createStep({ id: 'enrich', inputSchema, outputSchema, execute })
const scoreStep = createStep({ id: 'score', inputSchema, outputSchema, execute })

export const pipeline = createWorkflow({ id: 'pipeline', inputSchema, outputSchema })
  .then(enrichStep)
  .then(scoreStep)
  .commit()
```
- Workflows for deterministic, multi-step processes
- Agents for open-ended reasoning tasks
- Workflows can invoke agents as steps

### RAG Pipeline
```typescript
import { MDocument } from '@mastra/rag'
const doc = MDocument.fromText(content)
const chunks = await doc.chunk({ strategy: 'recursive', size: 512, overlap: 50 })
// Embed → Store → Query via vector store
```

### Mastra Instance (index.ts)
```typescript
import { Mastra } from '@mastra/core'
export const mastra = new Mastra({
  agents: { researchAgent, assistantAgent },
  workflows: { pipeline },
})
```
- Register ALL agents, tools, and workflows here
- This is the single entry point for the framework

## Anti-Patterns
- Monolithic agents (one agent doing everything) — split by domain
- Skipping Zod schemas on tools — breaks type safety and validation
- Not registering resources in the Mastra instance
- Using agents for deterministic flows (use workflows instead)
- Ignoring evals/scorers — no way to measure agent quality
- Hardcoding model names instead of using provider/model format

## Deployment
- `mastra build` → Hono HTTP server
- Deploy anywhere: Docker, Vercel, Cloudflare Workers, AWS Lambda
- Mastra Dev Studio (port 4111): Swagger UI, agent playground, workflow visualizer
