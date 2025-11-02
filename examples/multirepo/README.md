# Multi-Repo Example

Project with code split across multiple repos.

## Structure

```
~/projects/
├── my-platform-control/   # Control tower
│   ├── openspec/          # All specs
│   └── .claude/agents/    # 11 agents
│
├── backend/               # Separate repo
├── webapp/                # Separate repo
├── mobile/                # Separate repo
├── agent-abc/             # Separate repo
└── agent-xyz/             # Separate repo
```

## Usage

```bash
cd my-platform-control
/agent pm "Build notification system"
```

pm detects multi-repo and coordinates across all repos.

## workspace.json

```json
{
  "mode": "multi-repo",
  "repositories": {
    "backend": {"path": "../backend"},
    "webapp": {"path": "../webapp"},
    "mobile": {"path": "../mobile"},
    "agent-abc": {"path": "../agent-abc"},
    "agent-xyz": {"path": "../agent-xyz"}
  }
}
```
