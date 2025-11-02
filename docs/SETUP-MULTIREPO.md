# Multi-Repo Setup Guide

For projects with code split across multiple repositories.

## Quick Setup

```bash
# 1. Create control tower repo
mkdir my-platform-control
cd my-platform-control
git init

# 2. Extract framework here
unzip multi-agentic-framework-v2.zip
cd multi-agentic-framework-v2
./deploy.sh claude_code
cd ..

# 3. Clone code repos as siblings
cd ..
git clone git@github.com:org/backend.git
git clone git@github.com:org/webapp.git
git clone git@github.com:org/mobile.git
git clone git@github.com:org/agent-abc.git

# Directory structure:
# my-platform-control/  ← Control tower
# backend/              ← Code repo
# webapp/               ← Code repo  
# mobile/               ← Code repo
# agent-abc/            ← Code repo
```

## Configure Repos

Edit `my-platform-control/.claude/workspace.json`:

```json
{
  "mode": "multi-repo",
  "repositories": {
    "backend": {
      "path": "../backend",
      "url": "git@github.com:org/backend.git"
    },
    "webapp": {
      "path": "../webapp",
      "url": "git@github.com:org/webapp.git"
    },
    "mobile": {
      "path": "../mobile",
      "url": "git@github.com:org/mobile.git"
    },
    "agent-abc": {
      "path": "../agent-abc",
      "url": "git@github.com:org/agent-abc.git"
    }
  }
}
```

## First Feature

```bash
cd my-platform-control
/agent pm "Build notification system"

# pm detects: Multi-repo mode
# pm creates branches in all needed repos
# pm coordinates implementations
# pm pushes to each repo
# pm creates PRs everywhere
```

## Unlimited Repos

Add as many repos as needed. Each agent can have its own repo:

```json
{
  "repositories": {
    "backend": {...},
    "webapp": {...},
    "mobile": {...},
    "agent-abc": {...},
    "agent-xyz": {...},
    "agent-notifications": {...},
    "agent-analytics": {...}
  }
}
```

pm handles any number of repos!
