# Complete Workflow Guide

Your step-by-step guide to using the Multi-Agentic Framework with pm orchestration.

---

## 🎯 The Simple Truth

**You use ONE command for everything:**

```bash
/agent pm "Build [your feature idea]"
```

Then just follow pm's prompts. That's it.

---

## 📋 The 6 Phases

### Phase 0: Feature Intake
**What happens:** pm → product-analyst refines your vague idea

```bash
You: /agent pm "Add notifications"

pm: "Starting Phase 0: Feature Intake
     
     Your idea is brief. Invoking product-analyst to ask
     clarifying questions...
     
     ⏳ Working..."

product-analyst: 
  - What platforms? (iOS, Android, Web?)
  - What triggers notifications?
  - User preferences needed?
  - GDPR requirements?

You: [Answer questions]

pm: "✅ Phase 0 Complete
     
     Created:
     - FR-042-raw.md (your original)
     - FR-042-refined.md (detailed requirements)
     
     Ready for Phase 1? (yes/review/stop)"
```

**Output:** Refined requirements ready for specification

---

### Phase 1: Specification  
**What happens:** pm → requirements-architect creates OpenSpec

```bash
You: "yes"

pm: "Phase 1: Creating Specification
     Invoking: requirements-architect
     ⏳ Working..."

requirements-architect:
  - Reads refined requirements
  - Creates formal OpenSpec
  - Uses: /openspec:proposal (CLI command)
  - Creates: CP-042-notifications.md

pm: "✅ Specification Created: CP-042
     
     Location: openspec/proposals/CP-042-notifications.md
     
     Contents:
     - 15 functional requirements
     - 6 non-functional requirements
     - API contracts
     - Data models
     - Acceptance criteria
     
     Ready for critical review? (yes/revise/stop)"

You: "yes"

pm: "Phase 1: Critical Review
     Invoking: spec-critic
     ⏳ Working..."

spec-critic:
  - Reviews specification
  - Identifies gaps, risks
  - Validates completeness

pm: "✅ Review Complete
     
     Status: APPROVED ✅
     Minor notes: 3 (documented)
     
     Ready for Phase 2? (yes/review spec/stop)"
```

**Output:** Approved OpenSpec proposal

---

### Phase 2: Planning
**What happens:** pm → requirements-architect creates plan

```bash
You: "yes"

pm: "Phase 2: Creating Implementation Plan
     Invoking: requirements-architect
     ⏳ Working..."

requirements-architect:
  - Analyzes approved spec
  - Breaks into tasks
  - Identifies dependencies
  - Assigns to agents

pm: "✅ Plan Created: PLAN-042
     
     Task Breakdown:
     Backend (gcp-backend-architect): 8 tasks
     Frontend (frontend-architect): 6 tasks
     Mobile (flutter-mobile-developer): 4 tasks
     
     Dependencies:
     Backend must complete first (APIs needed)
     Frontend + Mobile can run in parallel
     
     Estimated: 3-4 days
     
     Ready for implementation? (yes/review plan/stop)"
```

**Output:** Detailed implementation plan

---

### Phase 3: Implementation
**What happens:** pm coordinates agent execution

#### Monorepo Mode:
```bash
You: "yes"

pm: "Phase 3: Implementation
     Mode: Monorepo
     
     Sequence 1: Backend (blocking)
     Invoking: gcp-backend-architect
     Directory: ./backend/
     Tasks: BE-1 to BE-8
     ⏳ Working..."

[Backend completes in ./backend/]

pm: "✅ Backend Complete
     
     Changes:
     - backend/api/notifications.py
     - backend/models/notification.py
     - backend/tests/test_notifications.py
     
     Ready for parallel execution? (yes/test first/stop)"

You: "yes"

pm: "⚡ Parallel Execution
     
     Starting simultaneously:
     - Frontend (./frontend/)
     - Mobile (./mobile/)
     
     Both can work independently now.
     ⏳ Working..."

[Both complete]

pm: "✅ All Implementation Complete!
     
     Single repository updated.
     Ready for validation? (yes/review code/stop)"
```

#### Multi-Repo Mode:
```bash
You: "yes"

pm: "Phase 3: Implementation
     Mode: Multi-Repo
     Control Tower: ./my-platform-control
     
     Creating feature branches...
     Running: scripts/create-feature.sh FR-042
     
     ✅ Created branches:
     - backend: feature/FR-042-notifications
     - webapp: feature/FR-042-notifications
     - mobile: feature/FR-042-notifications
     
     Sequence 1: Backend (blocking)
     Repository: ../backend
     Agent: gcp-backend-architect
     ⏳ Working..."

[Backend completes in ../backend/]

pm: "✅ Backend Complete
     
     Repository: backend
     Commits: 8
     
     Push to backend? (yes/review/stop)"

You: "yes"

pm: "📤 Pushing to backend repo...
     ✅ Pushed
     
     ⚡ Parallel Execution
     Starting: webapp + mobile
     ⏳ Working..."

[Both complete]

pm: "✅ All Implementations Complete!
     
     Updated repositories:
     - backend ✅
     - webapp ✅
     - mobile ✅
     
     Create PRs? (yes/manual/stop)"

You: "yes"

pm: "🔀 Creating Pull Requests...
     Running: scripts/create-prs.sh FR-042
     
     ✅ Created PRs:
     - backend: PR #456
     - webapp: PR #789
     - mobile: PR #123
     
     Ready for validation? (yes/stop)"
```

**Output:** Working code (tested locally)

---

### Phase 4: Validation
**What happens:** pm → qa-validator verifies everything

```bash
You: "yes"

pm: "Phase 4: Validation
     Invoking: qa-validator
     Reference: CP-042 (OpenSpec)
     ⏳ Working..."

qa-validator:
  - Checks all acceptance criteria
  - Runs integration tests
  - Verifies no scope creep
  - Validates against spec

pm: "✅ Validation Passed
     
     Results:
     - All acceptance criteria met ✅
     - All tests passing ✅
     - Code quality: Good ✅
     - Performance: Within targets ✅
     
     Ready to apply OpenSpec? (yes/skip/stop)"

You: "yes"

pm: "📦 Applying OpenSpec
     Running: /openspec:apply CP-042
     
     ✅ CP-042 status: draft → applied
     
     Ready for documentation? (yes/stop)"
```

**Output:** Validated, approved implementation

---

### Phase 5: Documentation
**What happens:** pm → tech-docs-architect documents everything

```bash
You: "yes"

pm: "Phase 5: Documentation
     Invoking: tech-docs-architect
     ⏳ Working..."

tech-docs-architect:
  - Analyzes implementation
  - Creates README
  - Documents APIs
  - Adds architecture diagrams

pm: "✅ Documentation Complete
     
     Created:
     - README.md
     - API_DOCS.md
     - ARCHITECTURE.md
     - DEPLOYMENT.md
     
     Archive OpenSpec? (yes/keep active/stop)"

You: "yes"

pm: "📦 Archiving OpenSpec
     Running: /openspec:archive CP-042
     
     ✅ CP-042 moved to archive
     
     🎉 Feature Complete!
     
     Summary:
     - Feature: FR-042 Notification System
     - OpenSpec: CP-042 (archived)
     - [Monorepo: Ready to merge]
     - [Multi-repo: PRs ready in 3 repos]
     - Documentation: Complete
     - Timeline: 3 days (as estimated)
     
     Start next feature? (yes/stop)"
```

**Output:** Complete, documented, deployable feature

---

## 🎯 Key Commands During Workflow

### Proceed
```bash
"yes" or "y"
→ Continue to next phase
```

### Review
```bash
"review" or "check"
→ Show me the output first
```

### Stop
```bash
"stop" or "pause"
→ Save progress, resume later
```

### Resume
```bash
/agent pm "Continue FR-042"
→ Pick up where you left off
```

### Status
```bash
/agent pm "Status of FR-042"
→ Show current progress
```

---

## 💡 Tips for Success

### 1. Start with pm
Always begin with `/agent pm "Build X"` - don't invoke other agents directly.

### 2. Answer Questions Thoroughly
In Phase 0, give product-analyst detailed answers. Better input = better output.

### 3. Review Before Approving
Use "review" to check outputs before saying "yes".

### 4. Trust the Process
pm enforces quality gates for good reason. Don't skip phases.

### 5. Let It Run Parallel
In Phase 3, approve parallel execution when offered - saves time.

---

## 🔧 Troubleshooting

### pm doesn't detect my structure
Check `.claude/workspace.json` exists. Run `./deploy.sh` again if needed.

### OpenSpec commands fail
Install: `npm install -g @openspec/cli`

### Scripts fail (multi-repo)
Ensure repos are cloned as siblings to control tower.

### Agent seems stuck
Check if waiting for approval. Look for "(yes/review/stop)" prompt.

---

## 📊 Typical Timelines

| Feature Size | Time with pm |
|--------------|--------------|
| Small | 1-2 days |
| Medium | 3-4 days |
| Large | 1-2 weeks |

pm makes it faster by:
- Better specs (less rework)
- Parallel coordination
- Early issue detection

---

## 🎓 Example Session (Small Feature)

```bash
# Day 1 Morning (2 hours)
/agent pm "Add dark mode toggle"
→ Phase 0: 15 min (questions + refinement)
→ Phase 1: 45 min (spec + review)
→ Phase 2: 30 min (plan)

# Day 1 Afternoon (4 hours)  
→ Phase 3: 3 hours (implementation)
  - Backend: 1 hour
  - Frontend: 2 hours (parallel with backend CSS)

# Day 2 Morning (2 hours)
→ Phase 4: 1 hour (validation)
→ Phase 5: 1 hour (documentation)

✅ Feature complete in 1.5 days!
```

---

## 🚀 You're Ready!

Just remember one command:

```bash
/agent pm "Build [your idea]"
```

Then follow the prompts. pm handles everything else!

---

**Next:** See [REFERENCE.md](./REFERENCE.md) for quick command reference
