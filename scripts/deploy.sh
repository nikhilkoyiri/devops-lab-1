#!/bin/bash
# Automated Deployment Script triggered by Jenkins Deploy Stage

set -e

DEPLOY_TARGET="/tmp/lab1-deployed-app"
mkdir -p "$DEPLOY_TARGET"

cp -r app "$DEPLOY_TARGET/"
echo "Deployed version 1.0.0 at $(date -u)" > "$DEPLOY_TARGET/deploy.log"

echo "Application files synced to $DEPLOY_TARGET"
cat "$DEPLOY_TARGET/deploy.log"
