# Flutter
-keep class io.flutter.** { *; }
-dontwarn io.flutter.**

# Kotlin
-keep class kotlin.** { *; }
-dontwarn kotlin.**

# EasyMFA
-keep class net.easydebug.easymfa.** { *; }

# Keep biometric-related classes
-keep class androidx.biometric.** { *; }

# Keep secure storage
-keep class com.it_nomads.fluttersecurestorage.** { *; }

# Keep mobile scanner
-keep class dev.steenbakker.mobile_scanner.** { *; }

# Keep local_auth
-keep class io.flutter.plugins.localauth.** { *; }
