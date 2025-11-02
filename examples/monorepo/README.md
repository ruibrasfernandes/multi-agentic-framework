# Monorepo Example

Simple project structure with all code in one repo.

## Structure

```
my-website/
├── openspec/              # Multi-Agentic Framework
├── .claude/agents/        # 11 agents
├── backend/              # FastAPI
├── frontend/             # Next.js
└── README.md
```

## Usage

```bash
cd my-website
/agent pm "Add user authentication"
```

pm detects monorepo and works within this directory.
