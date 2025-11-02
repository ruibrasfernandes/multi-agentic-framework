# Multi-Agentic Framework v2.0

**Build software with AI agents - Simple for websites, powerful for platforms**

One command to start: `/agent pm "Build [your idea]"`

---

## 🚀 Quick Start

```bash
# 1. Deploy framework
./deploy.sh claude_code   # or 'gemini'

# 2. Start building
/agent pm "Build notification system"

# 3. Follow prompts - pm guides you through everything!
```

---

## 🏗️ Two Modes, Auto-Detected

### 🏠 Monorepo (Simple)
Everything in one repo - perfect for websites, MVPs, single-team projects.

### 🏢 Multi-Repo (Complex)  
Code split across repos - perfect for platforms, microservices, your current setup.

**pm auto-detects and adapts!**

---

## 👥 The 11 Agents

**Start Here:**
- **pm** - Project manager, orchestrates everything

**Planning:**
- product-analyst - Refines ideas
- requirements-architect - Creates specs (uses OpenSpec CLI)
- spec-critic - Critical review

**Implementation:**
- gcp-backend-architect - Backend & GCP
- frontend-architect - React/Next.js
- flutter-mobile-developer - Flutter apps
- adk-agent-builder - AI agents
- infra-cicd-engineer - Infrastructure

**Quality:**
- qa-validator - Validation
- tech-docs-architect - Documentation

---

## 📖 Documentation

**Setup:**
- [docs/SETUP-MONOREPO.md](docs/SETUP-MONOREPO.md) - Single repo
- [docs/SETUP-MULTIREPO.md](docs/SETUP-MULTIREPO.md) - Multiple repos

**Learn:**
- [docs/GUIDE.md](docs/GUIDE.md) - Complete workflow
- [docs/REFERENCE.md](docs/REFERENCE.md) - Quick reference

---

## 🎯 How It Works

```
You: /agent pm "Build feature X"

pm: Phase 0 → Refine idea
    Phase 1 → Create spec (OpenSpec)
    Phase 2 → Plan implementation  
    Phase 3 → Build (coordinates agents)
    Phase 4 → Validate
    Phase 5 → Document
    
    ✅ Feature complete!
```

**You just approve at each phase.**

---

## ✨ Features

✅ Auto-detects monorepo vs multi-repo
✅ OpenSpec CLI integration
✅ Minimal context passing (efficient)
✅ Parallel execution with dependencies
✅ Complete audit trail
✅ Works with unlimited repos

---

## 📊 What You Get

- 11 agents (1 orchestrator + 10 specialists)
- OpenSpec integration (uses standard commands)
- Deployment scripts (Claude Code + Gemini)
- Multi-repo coordination scripts
- Templates and examples
- Clear documentation

---

## 🚀 Get Started

1. Read [docs/SETUP-MONOREPO.md](docs/SETUP-MONOREPO.md) OR [docs/SETUP-MULTIREPO.md](docs/SETUP-MULTIREPO.md)
2. Run `./deploy.sh claude_code`
3. Try: `/agent pm "Build my first feature"`

---

**Version:** 2.0.0  
**Status:** Production-Ready ✅  
**Architecture:** Flexible (Monorepo + Multi-Repo)  
**OpenSpec:** Integrated ✅
