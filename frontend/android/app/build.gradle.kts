plugins {
    id("com.android.application")
    // ✅ Firebase / Google Services
    id("com.google.gms.google-services")
    // ✅ Kotlin
    id("kotlin-android")
    // ✅ Flutter plugin (ต้องอยู่ล่างสุด)
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.example.frontend"
    compileSdk = flutter.compileSdkVersion

    // ✅ ใช้ ndkVersion ที่ตรงกับ SDK Manager ของคุณ
    ndkVersion = "27.0.12077973"

    defaultConfig {
        applicationId = "com.example.frontend"
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    compileOptions {
        // ✅ ใช้ Java 17
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_17.toString()
    }

    buildTypes {
        release {
            // ✅ ตอน release ต้องเปลี่ยนเป็น keystore จริง
            signingConfig = signingConfigs.getByName("debug")
            isMinifyEnabled = false
        }
        debug {
            signingConfig = signingConfigs.getByName("debug")
        }
    }
}

flutter {
    source = "../.."
}
