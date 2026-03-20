#!/bin/bash
set -e
REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DEPLOY_DIR="/var/www/ainobonsai.ch"

echo "🌿 ainobonsai.ch deploy"
echo "========================"

echo "📥 Pulling latest..."
GIT_SSH_COMMAND="ssh -i ~/.ssh/github_shivrocks" git pull origin master

echo "📦 Installing dependencies..."
npm install --silent

echo "🔨 Building..."
npm run build

echo "🚀 Deploying to $DEPLOY_DIR..."
rsync -av --delete "$REPO_DIR/dist/" "$DEPLOY_DIR/"

echo ""
echo "✅ Deployed → https://ainobonsai.ch"
