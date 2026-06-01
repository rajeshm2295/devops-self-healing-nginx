#!/bin/bash

# Exit immediately if any command fails
set -e

# Define variables
IMAGE_NAME="my-custom-app"
CONTAINER_NAME="my-live-app"
APP_DIR="/root/devops_project/app"

# 1. What version want to deploy
echo "========================================"
echo "🚀 ENTERPRISE DEPLOYMENT ENGINE STARTED"
echo "=========================================="
read -p "Enter the version tag to deploy (e.g., 1.4.0): " VERSION

if [ -z "$VERSION" ]; then
	echo "Error: Version tag cannot be empty!"
	exit 1
fi

echo "Step 1: Compiling Docker Image [$IMAGE_NAME:$VERSION]..."
cd "$APP_DIR"
docker build -t "$IMAGE_NAME:$VERSION" .
echo "🛑 Step 2: Cleaning up old running containers..."
# Force stop and remove container if it exists, ignore errors if it doesn't
docker rm -f $CONTAINER_NAME 2>/dev/null || true

echo "🚢 Step 3: Launching fresh deployment to Production Port 80..."
docker run -d -p 80:80 --name $CONTAINER_NAME "$IMAGE_NAME:$VERSION"

echo "=========================================="
echo "✅ SUCCESS: Version $VERSION is now LIVE!"
echo "👉 Check: http://localhost"
echo "=========================================="

echo "🗄️ Step 4: Automating Version Control Tracking..."
cd /root/devops_project
git add .
git commit -m "Release: Deployed version $VERSION to production via automated engine"
it push origin main

