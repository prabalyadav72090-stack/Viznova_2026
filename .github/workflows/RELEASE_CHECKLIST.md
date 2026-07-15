# Viznova — Release Checklist

## Step 1: Host PWA (5 minutes)
- [ ] Go to netlify.com/drop
- [ ] Extract viznova-pwa-v4.zip
- [ ] Drag folder to Netlify
- [ ] Note your URL: https://viznova-XXXX.netlify.app

## Step 2: Update URL in Project (2 minutes)
In these files, replace "viznova-app.netlify.app" with your real URL:
- [ ] app/build.gradle (line: hostName)
- [ ] app/src/main/java/io/viznova/app/LauncherActivity.kt (line: PWA_URL)
- [ ] app/src/main/res/xml/network_security_config.xml

## Step 3: Upload assetlinks.json (3 minutes)
- [ ] Create folder .well-known on Netlify
- [ ] Upload assetlinks.json inside it
- [ ] Verify: https://YOUR-URL/.well-known/assetlinks.json works

## Step 4: Setup GitHub (5 minutes)
- [ ] Create private GitHub repo: viznova-twa
- [ ] Upload all project files
- [ ] Add 3 Secrets:
  - KEYSTORE_BASE64 = (contents of keystore_base64.txt)
  - STORE_PASSWORD = Viznova@2026
  - KEY_PASSWORD = Viznova@2026

## Step 5: Build APK + AAB (10 minutes, automatic)
- [ ] GitHub Actions > Run workflow
- [ ] Wait for green checkmark
- [ ] Download APK from Artifacts
- [ ] Download AAB from Artifacts

## Step 6: Test APK on Phone (5 minutes)
- [ ] Install APK on your phone
- [ ] Verify app opens correctly
- [ ] Verify no browser bar (TWA verified)
- [ ] Test payments, navigation

## Step 7: Submit to Play Store (30 minutes)
- [ ] play.google.com/console
- [ ] Pay $25 one-time fee
- [ ] Create app listing
- [ ] Upload AAB
- [ ] Submit for review

## KEYSTORE BACKUP (DO THIS NOW!)
Password: Viznova@2026
Alias: viznova
SHA256: 9C:D0:AB:C9:08:92:F6:A5:00:CD:3C:87:66:41:DB:2F:29:20:57:DB:BA:F8:2A:28:CF:7A:BA:2A:54:BE:F6:8F

BACKUP TO:
- [ ] Google Drive (private)
- [ ] Email yourself keystore_base64.txt
- [ ] Phone local storage
