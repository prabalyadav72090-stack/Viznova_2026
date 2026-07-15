# VIZNOVA — GitHub Actions Setup Guide
# Auto-build APK & AAB from your Android phone!

## STEP 1: Create GitHub Account (if not done)
1. github.com pe jaao
2. "Sign Up" karo — free hai
3. Email verify karo

---

## STEP 2: Create Private Repository
1. github.com/new kholo
2. Repository name: viznova-twa
3. Select: PRIVATE (important!)
4. Click "Create repository"

---

## STEP 3: Upload Project Files
### Option A: GitHub Website (Phone se)
1. Repository page pe jaao
2. "Add file" > "Upload files" click karo
3. Viznova-TWA-AndroidStudio.zip extract karo
4. Saari files drag karo aur upload karo
5. "Commit changes" click karo

### Option B: Git Command (Computer se)
```bash
cd viznova-twa
git init
git remote add origin https://github.com/YOUR_USERNAME/viznova-twa.git
git add .
git commit -m "Initial TWA project"
git push -u origin main
```

---

## STEP 4: Add Secrets (CRITICAL!)
Ye secrets GitHub Actions ko keystore access dete hain.

1. Repository > Settings > Secrets and variables > Actions
2. "New repository secret" click karo
3. Add these 3 secrets:

### Secret 1: KEYSTORE_BASE64
- Name: KEYSTORE_BASE64
- Value: (keystore_base64.txt ka poora content copy karo)

### Secret 2: STORE_PASSWORD
- Name: STORE_PASSWORD
- Value: Viznova@2026

### Secret 3: KEY_PASSWORD
- Name: KEY_PASSWORD
- Value: Viznova@2026

---

## STEP 5: Trigger Build
1. Repository > Actions tab kholo
2. "Build Viznova APK & AAB" workflow select karo
3. "Run workflow" click karo
4. "Run workflow" button press karo
5. Wait 5-10 minutes

---

## STEP 6: Download APK & AAB
1. Actions tab mein completed build click karo
2. "Artifacts" section mein neeche scroll karo
3. "viznova-release-apk" download karo — APK file
4. "viznova-release-aab" download karo — Play Store file

---

## STEP 7: Install APK on Phone
1. APK file phone mein download karo
2. Settings > Security > Unknown sources: ON
3. File manager mein APK open karo
4. Install karo

---

## STEP 8: Upload AAB to Play Store
1. play.google.com/console
2. $25 one-time fee pay karo
3. Create new app > Upload viznova-release.aab
4. Fill store listing
5. Submit for review

---

## IMPORTANT: Update Netlify URL
Pehle PWA Netlify pe host karo.
Tab ye files mein URL replace karo:

1. app/build.gradle:
   hostName: "YOUR-ACTUAL-SITE.netlify.app"

2. app/src/main/java/io/viznova/app/LauncherActivity.kt:
   PWA_URL = "https://YOUR-ACTUAL-SITE.netlify.app/index.html"

3. network_security_config.xml:
   <domain>YOUR-ACTUAL-SITE.netlify.app</domain>

---

## Keystore Info (SAVE THIS!)
- File: viznova-release.keystore
- Password: Viznova@2026
- Alias: viznova
- SHA256: 9C:D0:AB:C9:08:92:F6:A5:00:CD:3C:87:66:41:DB:2F:29:20:57:DB:BA:F8:2A:28:CF:7A:BA:2A:54:BE:F6:8F

WARNING: Keystore ko Google Drive + email pe backup karo.
If lost = app kabhi update nahi kar sakte Play Store pe!

---

## Play Store Checklist
- [ ] PWA hosted on Netlify (HTTPS)
- [ ] assetlinks.json at /.well-known/assetlinks.json
- [ ] AAB built via GitHub Actions
- [ ] Privacy Policy URL live
- [ ] App icon 512x512 ready (play_store_icon.png)
- [ ] Feature graphic 1024x500 ready
- [ ] Screenshots (min 2) ready
- [ ] Content rating filled
- [ ] Store description written
