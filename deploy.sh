#!/bin/bash

# Konfigurasi
VPS_IP="192.168.1.10"
VPS_USER="deploy"
APP_DIR="~/apps/cc-app"
REPO_URL="https://github.com/asepjamaludinn/cc-app"
PM2_APP_NAME="cc-app"

echo "🚀 Starting deployment to VPS..."

# 1. Push latest code ke GitHub
echo "📤 Pushing code to GitHub..."
git push origin main

# 2. SSH ke VPS dan pull latest code
echo "🖥️ Connecting to VPS and pulling updates..."
ssh $VPS_USER@$VPS_IP << 'REMOTE'
  cd ~/apps/cc-app
  echo "⬇️ Pulling latest code..."
  git pull origin main

  echo "📦 Installing dependencies..."
  npm install --production

  echo "🔄 Restarting application with PM2..."
  pm2 reload cc-app --update-env

  echo "✅ Deployment completed!"
REMOTE

echo "🎉 Deploy finished successfully!"
echo "🌐 Check: http://$VPS_IP"
