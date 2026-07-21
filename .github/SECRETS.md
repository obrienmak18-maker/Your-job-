# YOUR JOB — CI/CD Secrets Reference
#
# Configure these secrets in GitHub Settings > Secrets and variables > Actions
# when ready for signed Play Store releases.

# Android signing (optional — release builds use debug signing without these)
# ANDROID_KEYSTORE_BASE64    Base64-encoded upload-keystore.jks
# ANDROID_KEYSTORE_PASSWORD    Keystore password
# ANDROID_KEY_ALIAS            Key alias
# ANDROID_KEY_PASSWORD         Key password

# iOS signing (future — current CI builds with --no-codesign)
# IOS_CERTIFICATE_BASE64       Distribution certificate
# IOS_PROVISIONING_PROFILE_BASE64
# IOS_KEYCHAIN_PASSWORD

# Firebase (future)
# FIREBASE_OPTIONS_DART        Contents of firebase_options.dart
