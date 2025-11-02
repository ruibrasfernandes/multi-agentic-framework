# Quick Reference

## Start Command

```bash
/agent pm "Build [your idea]"
```

## The 11 Agents

| Agent | Role | Phase |
|-------|------|-------|
| pm | Orchestrator | All |
| product-analyst | Refine ideas | 0 |
| requirements-architect | Specs & plans | 1, 2 |
| spec-critic | Review | 1 |
| gcp-backend-architect | Backend | 3 |
| frontend-architect | Web UI | 3 |
| flutter-mobile-developer | Mobile | 3 |
| adk-agent-builder | AI agents | 3 |
| infra-cicd-engineer | Infrastructure | 3 |
| qa-validator | Validate | 4 |
| tech-docs-architect | Document | 5 |

## Phase Overview

| Phase | What Happens | Output |
|-------|-------------|--------|
| 0 | Refine idea | FR-XXX-refined.md |
| 1 | Create & review spec | CP-XXX.md (OpenSpec) |
| 2 | Plan implementation | PLAN-XXX.md |
| 3 | Build feature | Working code |
| 4 | Validate | Test results |
| 5 | Document | Documentation |

## Commands During Workflow

- `yes` - Proceed
- `review` - Show me first
- `stop` - Pause here
- `/agent pm "Continue FR-XXX"` - Resume
- `/agent pm "Status of FR-XXX"` - Check progress

## OpenSpec Integration

Framework uses OpenSpec CLI:
- `/openspec:proposal` - Create spec (Phase 1)
- `/openspec:apply` - Mark applied (Phase 4)
- `/openspec:archive` - Archive (Phase 5)

## Directory Structure

```
openspec/
├── proposals/      # OpenSpec (active specs)
├── archive/        # OpenSpec (completed)
├── intake/         # Framework (feature requests)
├── plans/          # Framework (implementation plans)
└── handoffs/       # Framework (agent coordination)
```

## Modes

**Monorepo:** Everything in one repo
- Auto-detected
- Single commit
- Single PR

**Multi-Repo:** Code split across repos
- Auto-detected
- Coordinated commits
- Multiple PRs

## Getting Help

- Stuck? Check [GUIDE.md](./GUIDE.md)
- Setup? See [SETUP-MONOREPO.md](./SETUP-MONOREPO.md) or [SETUP-MULTIREPO.md](./SETUP-MULTIREPO.md)
