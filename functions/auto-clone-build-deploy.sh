#!/bin/bash

# ===============================
# Auto Build & Deploy Script
# ===============================

# Project folder
PROJECT_DIR="COMM-CAT"

# Firebase project ID
FIREBASE_PROJECT_ID="autopulse-connect"

# Move into project folder
cd "$PROJECT_DIR" || { echo "Project folder not found"; exit 1; }

# 1️⃣ Install dependencies
echo "Installing dependencies..."
npm install || { echo "npm install failed"; exit 1; }

# 2️⃣ Build the project
echo "Building the project..."
npm run build || { echo "Build failed"; exit 1; }

# 3️⃣ Login to Firebase
echo "Logging into Firebase..."
firebase login || { echo "Firebase login failed"; exit 1; }

# 4️⃣ Deploy to Firebase Hosting
echo "Deploying to Firebase Hosting..."
firebase deploy --only hosting --project "$FIREBASE_PROJECT_ID" || { echo "Deployment failed"; exit 1; }

# 5️⃣ Open live app
echo "Opening deployed site..."
firebase open hosting --project "$FIREBASE_PROJECT_ID"