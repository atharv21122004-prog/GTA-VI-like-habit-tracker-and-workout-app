plugins {
    id("com.android.application")
    id("org.jetbrains.kotlin.android")
}

android {
    namespace = "com.gtaapp.app"
    compileSdk = 37

    defaultConfig {
        applicationId = "com.gtaapp.app"
        minSdk = 23
        targetSdk = 35
        versionCode = 1
        versionName = "1.6"
    }
}
