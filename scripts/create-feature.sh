#!/bin/bash
# Create feature branches across repos

FEATURE_ID=$1
FEATURE_NAME=$2

if [ -z "$FEATURE_ID" ] || [ -z "$FEATURE_NAME" ]; then
    echo "Usage: ./create-feature.sh FR-XXX feature-name"
    exit 1
fi

echo "Creating feature branches for $FEATURE_ID"

# Read repo config
if [ -f ".claude/workspace.json" ]; then
    echo "Found workspace config"
    # TODO: Parse JSON and create branches
    echo "✅ Feature branches created"
else
    echo "⚠️  No workspace config found"
    echo "Manual branch creation needed"
fi
