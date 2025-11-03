#!/bin/bash
# Deploy COMM-CAT project using Firebase CLI

# 1️⃣  Navigate to your project directory
cd /COMM-CAT/COMM-CAT || { echo "❌ Project folder not found"; exit 1; }

# 2️⃣  Make sure Firebase CLI is installed
if ! command -v firebase &>/dev/null; then
  echo "❌ Firebase CLI not found. Install with: npm install -g firebase-tools"
    exit 1
    fi

    # 3️⃣  Log in to Firebase (interactive)
    firebase login

    # 4️⃣  Select the correct Firebase project
    firebase use autopulse-connect || firebase use --add autopulse-connect

    # 5️⃣  Build your project (if Next.js / React)
    if [ -f "package.json" ]; then
      npm install
        npm run build
        fi

        # 6️⃣  Deploy to Firebase Hosting
        firebase deploy --only hosting

        echo "✅ Deployment complete for /COMM-CAT/COMM-CAT"
        #!/bin/bash
        # Deploy COMM-CAT project using Firebase CLI

        # 1️⃣  Navigate to your actual project directory
        cd ~/community-cat/Comm-Cat || { echo "❌ Project folder not found"; exit 1; }

        # 2️⃣  Make sure Firebase CLI is installed
        if ! command -v firebase &>/dev/null; then
          echo "❌ Firebase CLI not found. Install with: npm install -g firebase-tools"
            exit 1
            fi

            # 3️⃣  Log in to Firebase (interactive)
            firebase login

            # 4️⃣  Select the correct Firebase project
            firebase use autopulse-connect || firebase use --add autopulse-connect

            # 5️⃣  Build your project (if Next.js / React)
            if [ -f "package.json" ]; then
              npm install
                npm run build
                fi

                # 6️⃣  Deploy to Firebase Hosting
                firebase deploy --only hosting

                echo "✅ Deployment complete for ~/community-cat/Comm-Cat"