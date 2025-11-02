#!/bin/bash

# Multi-Agentic Framework v2.0 - Deployment Script
# Usage: ./deploy.sh [claude_code|gemini]

set -e

PLATFORM=${1:-claude_code}
FRAMEWORK_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "🚀 Multi-Agentic Framework v2.0 Deployment"
echo "Platform: $PLATFORM"
echo ""

# Check if OpenSpec is installed
if ! command -v openspec &> /dev/null; then
    echo "⚠️  OpenSpec CLI not found"
    echo "Install: npm install -g @openspec/cli"
    echo "Or continue without OpenSpec (manual setup needed)"
    read -p "Continue? (y/n) " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        exit 1
    fi
    SKIP_OPENSPEC=true
fi

# Step 1: Initialize OpenSpec
if [ "$SKIP_OPENSPEC" != "true" ]; then
    echo "📋 Step 1: Initializing OpenSpec..."
    if [ ! -d ".openspec" ]; then
        openspec init
        echo "✅ OpenSpec initialized"
    else
        echo "✅ OpenSpec already initialized"
    fi
else
    echo "⏭️  Step 1: Skipping OpenSpec init"
fi

# Step 2: Create directory structure
echo ""
echo "📁 Step 2: Creating directory structure..."
mkdir -p openspec/intake
mkdir -p openspec/plans
mkdir -p openspec/handoffs
mkdir -p openspec/templates
echo "✅ Directories created"

# Step 3: Copy templates
echo ""
echo "📄 Step 3: Installing templates..."
cp "$FRAMEWORK_DIR/templates/feature-request.md" openspec/templates/
cp "$FRAMEWORK_DIR/templates/handoff.md" openspec/templates/
echo "✅ Templates installed"

# Step 4: Deploy agents (platform-specific)
echo ""
echo "🤖 Step 4: Deploying agents..."

case $PLATFORM in
    claude_code)
        echo "Deploying to Claude Code..."
        mkdir -p .claude/agents
        cp "$FRAMEWORK_DIR/agents/"*.md .claude/agents/
        echo "✅ Agents deployed to .claude/agents/"
        ;;
    
    gemini)
        echo "Deploying to Gemini..."
        mkdir -p .gemini/agents
        cp "$FRAMEWORK_DIR/agents/"*.md .gemini/agents/
        echo "✅ Agents deployed to .gemini/agents/"
        ;;
    
    *)
        echo "❌ Unknown platform: $PLATFORM"
        echo "Usage: ./deploy.sh [claude_code|gemini]"
        exit 1
        ;;
esac

# Step 5: Copy scripts (if multi-repo)
echo ""
echo "📜 Step 5: Installing coordination scripts..."
mkdir -p scripts
cp "$FRAMEWORK_DIR/scripts/"*.sh scripts/ 2>/dev/null || echo "No scripts to copy"
chmod +x scripts/*.sh 2>/dev/null || true
echo "✅ Scripts installed (if applicable)"

# Step 6: Create .claude/workspace.json (if needed)
echo ""
echo "⚙️  Step 6: Checking workspace configuration..."
if [ ! -f ".claude/workspace.json" ]; then
    cat > .claude/workspace.json << 'WORKSPACE'
{
  "mode": "auto",
  "note": "Framework will auto-detect monorepo or multi-repo"
}
WORKSPACE
    echo "✅ Workspace config created"
else
    echo "✅ Workspace config exists"
fi

# Success!
echo ""
echo "✅ Framework Deployed Successfully!"
echo ""
echo "📖 Next Steps:"
echo "1. Read: docs/SETUP-MONOREPO.md or docs/SETUP-MULTIREPO.md"
echo "2. Start: /agent pm \"Build my first feature\""
echo ""
echo "🎯 pm will auto-detect your project structure!"
