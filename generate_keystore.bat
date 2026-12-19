@echo off
echo ========================================================
echo   Dreams CRM - Android Release Keystore Generator
echo   Package: com.dreamsenterprises.crm
echo ========================================================
echo.
echo Checking for keytool (included with Java JDK / Android Studio JRE)...

where keytool >nul 2>nul
if %errorlevel% neq 0 (
    echo [ERROR] keytool not found in system PATH.
    echo If Android Studio is installed, keytool is located in:
    echo "C:\Program Files\Android\Android Studio\jbr\bin\keytool.exe"
    echo.
    echo Please run this batch file from Android Studio Terminal or specify keytool path.
    pause
    exit /b 1
)

echo Generating release keystore: dreams_crm_release.jks ...
keytool -genkey -v -keystore dreams_crm_release.jks -alias dreams_crm -keyalg RSA -keysize 2048 -validity 10000 -dname "CN=Amit Kumar, OU=IT Desk, O=Dreams Enterprises, L=Chandigarh, ST=Chandigarh, C=IN" -storepass DreamsCRM@2026 -keypass DreamsCRM@2026

echo.
echo Keystore generated successfully: dreams_crm_release.jks
echo Keystore Password: DreamsCRM@2026
echo Key Alias: dreams_crm
echo Key Password: DreamsCRM@2026
echo.
echo Extracting SHA-256 fingerprint for Google Play Digital Asset Links...
keytool -list -v -keystore dreams_crm_release.jks -alias dreams_crm -storepass DreamsCRM@2026

pause

