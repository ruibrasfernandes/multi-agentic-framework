# Monorepo Setup Guide

For projects with all code in one repository.

## Quick Setup

```bash
# 1. Extract framework
unzip multi-agentic-framework-v2.zip
cd multi-agentic-framework-v2

# 2. Deploy
./deploy.sh claude_code

# 3. Done! Start using:
/agent pm "Build my feature"
```

## Directory Structure

After deployment:

```
your-project/
├── openspec/
│   ├── proposals/      # OpenSpec managed
│   ├── archive/        # OpenSpec managed  
│   ├── intake/         # Framework adds
│   ├── plans/          # Framework adds
│   ├── handoffs/       # Framework adds
│   └── templates/      # Framework adds
├── .claude/
│   └── agents/         # 11 agents
├── backend/            # Your code
├── frontend/           # Your code
└── mobile/             # Your code (optional)
```

## First Feature

```bash
/agent pm "Build user dashboard"

# pm detects: Monorepo mode
# pm guides you through all phases
# All work happens in this repo
# One commit, one PR
```

## Migration to Multi-Repo

When your project grows:

1. Create control tower repo
2. Split code into separate repos
3. pm auto-detects new structure
4. Continue using same commands!

See SETUP-MULTIREPO.md for details.
