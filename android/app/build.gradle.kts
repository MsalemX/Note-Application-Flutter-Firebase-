plugins {
    id("com.android.application")
    id("kotlin-android")

    // Flutter Gradle Plugin (يجب أن يكون بعد Android و Kotlin)
    id("dev.flutter.flutter-gradle-plugin")

    // Google Services (Firebase)
    id("com.google.gms.google-services")
}

android {
    namespace = "com.example.firebase_project"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_11.toString()
    }

    defaultConfig {
        applicationId = "com.example.firebase_project"

        // Firebase يحتاج 21 على الأقل
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion

        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    buildTypes {
        release {
            // مؤقتًا نستخدم debug signing
            signingConfig = signingConfigs.getByName("debug")
        }
    }
}

flutter {
    source = "../.."
}
