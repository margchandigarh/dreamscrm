# Dreams CRM - Official Android Application
**Package ID**: `com.dreamsenterprises.crm`  
**Target SDK**: 34 (Android 14 - Full Google Play Store 2026 Compliance)  
**Minimum SDK**: 24 (Android 7.0 Nougat and above - 99.2% device coverage)  
**Version**: `1.0.0` (Version Code: `1`)  
**Production Endpoint**: `https://crm.dreamsenterprises.com`  

---

## 🚀 Overview & Features Included

This native Android application encapsulates all enterprise capabilities of the **Dreams CRM - Marg ERP Master Partner Platform**:

1. **Smart Caller ID & Telephony Integration**: Native dialer hooks (`tel:`) and instant client account lookup across 1,047 accounts.
2. **Customer Master & Marg Sync**: Real-time browsing and editing of 1,047 verified client ledgers, GSTINs, and multi-phone tags.
3. **Inbound Support Ticket Desk**: Full lifecycle management of service requests, agent assignments, and customer resolution OTPs.
4. **Meta WhatsApp Cloud API Live Chat**: Bidirectional WhatsApp chat inbox with real-time incoming/outgoing synchronization.
5. **AMC Renewals Engine (6-Tier Segregation)**:
   - Due 0 to 30 Days
   - Due 30 to 90 Days
   - Due 90+ Days
   - Overdue / Red Zone (-1 to -45 Days)
   - Overdue (-45 to -90 Days)
   - Lapsed (-90+ Days)
   - Direct Client vs Sub-Dealer Client segregation filter.
6. **Bulk WhatsApp Automation & Online Payment Gateway**: Instant personalized AMC renewal notices with Razorpay checkout links.
7. **Customer Self-Service Portal**: Direct client ticket submission, renewal invoice viewing, and payment history.
8. **File Upload & Camera Picker**: Native Android camera and gallery file attachment handling for ticket screenshots and invoices.
9. **Offline Fallback Engine**: Branded offline screen with auto-reconnection and swipe-to-refresh.

---

## 🛠️ How to Open and Build in Android Studio

### Step 1: Open in Android Studio
1. Launch **Android Studio** (recommended: Iguana 2023.3.1 or newer).
2. Click **File -> Open...** and select the folder:
   ```
   D:\ERPGURU\dreams_crm_android
   ```
3. Android Studio will automatically recognize the Gradle build files and sync dependencies.

### Step 2: Test on Emulator or Physical Android Phone (Debug APK)
1. Connect your Android phone via USB with **USB Debugging** enabled, or start an Android Virtual Device (AVD).
2. Click the green **Run** button (or press `Shift + F10`).
3. The app will install and open immediately with the branded Dreams CRM splash screen.

### Step 3: Generate Signed Release App Bundle (.AAB) for Google Play Store
The release keystore is **already generated and included** inside this project:
- **Keystore File**: `dreams_crm_release.jks` (PKCS12 standard format)
- **Keystore Password**: `DreamsCRM@2026`
- **Key Alias**: `dreams_crm`
- **Key Password**: `DreamsCRM@2026`
- **SHA-256 Fingerprint**: `7C:7A:42:AC:56:BF:65:7D:FF:37:0D:F9:00:DF:99:5E:CF:CE:BC:16:BC:7D:91:63:3F:24:26:B4:3C:F2:24:93`

#### Option A: In Android Studio (1 Click)
1. Open this project in **Android Studio**.
2. Go to the top menu: **Build -> Generate Signed Bundle / APK...**
3. Choose **Android App Bundle (.aab)** and click **Next**.
4. Key store path: Select `dreams_crm_release.jks` located in this folder.
   - Enter Password: `DreamsCRM@2026`
   - Select Key alias: `dreams_crm`
   - Enter Key Password: `DreamsCRM@2026`
5. Select Build Variant: `release`
6. Click **Finish**. Android Studio will compile `app-release.aab` ready for immediate Google Play Store upload!

#### Option B: Zero-Setup Cloud Build (GitHub Actions)
A pre-configured CI/CD workflow is included at `.github/workflows/build-apk.yml`:
1. Push this folder to a GitHub repository (private or public).
2. Go to **Actions** tab -> click **Run workflow**.
3. In under 3 minutes, GitHub builds both `DreamsCRM-PlayStore-Bundle-AAB` and `DreamsCRM-Release-APK` and makes them available for 1-click download from the Artifacts section!

---

## 📱 Google Play Console Submission Checklist

| Play Store Requirement | Status & Details |
| :--- | :--- |
| **App Title** | Dreams CRM - Marg ERP Partner |
| **Short Description** | Enterprise Support, Telephony, AMC Renewals & WhatsApp for Marg ERP |
| **Full Description** | Complete CRM cockpit for Marg ERP customers and staff. Manage support tickets, track AMC contracts, send automated WhatsApp notices, receive Razorpay payments, and sync customer ledgers in real-time. |
| **App Category** | Business / Productivity |
| **App Icon** | 512x512 PNG included in `d:\my_project\erp-dashboard-api\public\icons\playstore-icon.png` |
| **Feature Graphic** | 1024x500 PNG (generated from logo and banner) |
| **Privacy Policy URL** | `https://crm.dreamsenterprises.com/privacy.html` *(Live & compliant)* |
| **Terms of Service URL**| `https://crm.dreamsenterprises.com/terms.html` *(Live & compliant)* |
| **Target Audience** | 18 and older (Business users) |
| **Data Safety** | Contact Info (Phone/Name) used for account functionality and customer support; No data sold to 3rd parties; All communications encrypted over HTTPS/TLS. |
| **Target SDK** | SDK 34 (Android 14) — Configured in `app/build.gradle` |

---

## ⚡ Instant Direct Android Install (No Wait for Play Store Review)
While Google reviews your Play Store submission (typically takes 1-3 business days), your team and clients can install the exact app immediately:
1. Open Chrome on any Android phone.
2. Go to: **`https://crm.dreamsenterprises.com`**
3. Tap the browser menu (`⋮`) -> Tap **"Install app"** or **"Add to Home Screen"**.
4. The Dreams CRM app icon will install directly onto the Android home screen as an independent standalone app!

