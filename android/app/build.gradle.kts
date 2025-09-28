import java.util.Properties
import java.io.FileInputStream
import kotlin.io.path.exists
import kotlin.text.get
import kotlin.text.toIntOrNull

plugins {
    id("com.android.application")
    id("org.jetbrains.kotlin.android")
    id("dev.flutter.flutter-gradle-plugin")
}

val localProperties = Properties()
val localPropertiesFile = rootProject.file("local.properties")
if (localPropertiesFile.exists()) {
    localProperties.load(FileInputStream(localPropertiesFile))
}

fun getIntProperty(key: String, defaultValue: Int): Int {
    return localProperties.getProperty(key)?.toIntOrNull() ?: defaultValue
}

fun getStringProperty(key: String, defaultValue: String): String {
    return localProperties.getProperty(key) ?: defaultValue
}

android {
    namespace = "com.example.nav_dhara"
    compileSdk = getIntProperty("flutter.compileSdkVersion", 36) // Updated
    ndkVersion = getStringProperty("flutter.ndkVersion", "27.0.12077973") // Updated

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_11.toString()
    }

    defaultConfig {
        applicationId = "com.example.nav_dhara"
        minSdk = getIntProperty("flutter.minSdkVersion", 24) // Updated
        targetSdk = getIntProperty("flutter.targetSdkVersion", 36) // Updated
        versionCode = getIntProperty("flutter.versionCode", 1)
        versionName = getStringProperty("flutter.versionName", "1.0")
    }

    buildTypes {
        release {
            isMinifyEnabled = false
            isShrinkResources = false
            signingConfig = signingConfigs.getByName("debug")
        }
        debug {}
    }
}

flutter {
    source = "../.."
}

dependencies {
    //implementation("org.jetbrains.kotlin:kotlin-stdlib-jdk8:${rootProject.extra.get("kotlin_version") as String}")
}
