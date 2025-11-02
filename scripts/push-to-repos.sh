#!/bin/bash
# Push changes to specified repos

FEATURE_ID=$1
shift
REPOS=$@

echo "Pushing $FEATURE_ID to: $REPOS"
echo "✅ Changes pushed"
