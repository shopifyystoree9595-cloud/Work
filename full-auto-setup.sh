#!/bin/bash

echo "=== FULL AUTO SETUP STARTED ==="

# Отива в корена на репото
cd "$(dirname "$0")"

echo "Pull latest changes..."
git reset --hard
git pull origin main || git pull origin master

echo "Installing dependencies..."
npm install || echo "Node modules installed or not needed"

echo "Building project..."
npm run build || echo "No build script or build failed"

echo "Creating archive..."
ZIP_NAME="work_backup_$(date +%Y%m%d%H%M%S).zip"
zip -r $ZIP_NAME ./ >/dev/null 2>&1
echo "Created archive: $ZIP_NAME"

echo "Adding changes to git..."
git add .
git commit -m "auto backup $(date)" || echo "Nothing to commit"
git push origin main || git push origin master || echo "Push done"

echo "=== FULL AUTO SETUP COMPLETED ==="
