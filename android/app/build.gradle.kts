import java.util.Properties
import java.io.FileInputStream

plugins {
    id("com.android.application")
    id("kotlin-android")
    id("dev.flutter.flutter-gradle-plugin")
    id("com.google.gms.google-services")
    id("com.google.firebase.crashlytics")
}

/* 🔐 Load keystore properties */
val keystoreProperties = Properties()
val keystorePropertiesFile = rootProject.file("key.properties")
if (keystorePropertiesFile.exists()) {
    keystoreProperties.load(FileInputStream(keystorePropertiesFile))
}

android {
    namespace = "com.talent_force_recruiter"
    compileSdk = flutter.compileSdkVersion

    // ✅ Updated NDK to r28+ for 16 KB page size support (minimum r28, r29 is better)
    ndkVersion = "29.0.14206865"

    compileOptions {
        isCoreLibraryDesugaringEnabled = true
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_11.toString()
    }

    defaultConfig {
        applicationId = "com.talent_force_recruiter"
        minSdk = 23
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    packaging  {
        resources {
            excludes += setOf(
                "META-INF/DEPENDENCIES",
                "META-INF/LICENSE",
                "META-INF/LICENSE.txt",
                "META-INF/NOTICE",
                "META-INF/NOTICE.txt"
            )
        }
    }

    /* ✅ RELEASE SIGNING CONFIG */
    signingConfigs {
        create("release") {
            keyAlias = keystoreProperties["keyAlias"] as String
            keyPassword = keystoreProperties["keyPassword"] as String
            storeFile = file(keystoreProperties["storeFile"] as String)
            storePassword = keystoreProperties["storePassword"] as String
        }
    }

    buildTypes {
        release {
            signingConfig = signingConfigs.getByName("release")
            isMinifyEnabled = false
            isShrinkResources = false
        }
        debug {
            signingConfig = signingConfigs.getByName("debug")
        }
    }
}

flutter {
    source = "../.."
}

dependencies {
    implementation(platform("com.google.firebase:firebase-bom:34.5.0"))
    implementation("com.google.firebase:firebase-analytics")
    implementation("com.google.android.material:material:1.11.0")
    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.0.3")
    implementation("com.google.firebase:firebase-crashlytics")
    implementation("com.google.firebase:firebase-analytics")
}

//import org.gradle.api.tasks.Delete
//import org.gradle.api.file.Directory
//
//// ✅ Updated buildscript for 16 KB support
//buildscript {
//    repositories {
//        google()
//        mavenCentral()
//    }
//    dependencies {
//        // ✅ Updated AGP to 8.7.3+ for 16 KB page size support
//        classpath("com.android.tools.build:gradle:8.7.3")
//        classpath("com.google.firebase:firebase-crashlytics-gradle:2.9.9")
//        classpath("com.google.gms:google-services:4.4.0")
//    }
//}
//
//allprojects {
//    repositories {
//        google()
//        mavenCentral()
//    }
//}
//
//val newBuildDir: Directory =
//    rootProject.layout.buildDirectory.dir("../../build").get()
//rootProject.layout.buildDirectory.value(newBuildDir)
//
//subprojects {
//    val newSubprojectBuildDir: Directory = newBuildDir.dir(project.name)
//    project.layout.buildDirectory.value(newSubprojectBuildDir)
//}
//
//subprojects {
//    project.evaluationDependsOn(":app")
//}
//
//tasks.register<Delete>("clean") {
//    delete(rootProject.layout.buildDirectory)
//}
//
//
////import java.util.Properties
////import java.io.FileInputStream
////
////plugins {
////    id("com.android.application")
////    id("kotlin-android")
////    id("dev.flutter.flutter-gradle-plugin")
////    id("com.google.gms.google-services")
////    id("com.google.firebase.crashlytics")
////}
////
/////* 🔐 Load keystore properties */
////val keystoreProperties = Properties()
////val keystorePropertiesFile = rootProject.file("key.properties")
////if (keystorePropertiesFile.exists()) {
////    keystoreProperties.load(FileInputStream(keystorePropertiesFile))
////}
////
////android {
////    namespace = "com.talent_force_recruiter"
////    compileSdk = flutter.compileSdkVersion
//////    ndkVersion = "27.0.12077973"
////    ndkVersion = "29.0.14206865"
////
////
////    compileOptions {
////        isCoreLibraryDesugaringEnabled = true
////        sourceCompatibility = JavaVersion.VERSION_11
////        targetCompatibility = JavaVersion.VERSION_11
////    }
////
////    kotlinOptions {
////        jvmTarget = JavaVersion.VERSION_11.toString()
////    }
////
////    defaultConfig {
////        applicationId = "com.talent_force_recruiter"
////        minSdk = 23
////        targetSdk = flutter.targetSdkVersion
////        versionCode = flutter.versionCode
////        versionName = flutter.versionName
////
////        // ✅ Add 16 KB page size support
////        ndk {
////            //noinspection ChromeOsAbiSupport
////            abiFilters += listOf("armeabi-v7a", "arm64-v8a", "x86_64")
////        }
////    }
////
////    packaging  {
////        resources {
////            excludes += setOf(
////                "META-INF/DEPENDENCIES",
////                "META-INF/LICENSE",
////                "META-INF/LICENSE.txt",
////                "META-INF/NOTICE",
////                "META-INF/NOTICE.txt"
////            )
////        }
////    }
////
////    /* ✅ RELEASE SIGNING CONFIG */
////    signingConfigs {
////        create("release") {
////            keyAlias = keystoreProperties["keyAlias"] as String
////            keyPassword = keystoreProperties["keyPassword"] as String
////            storeFile = file(keystoreProperties["storeFile"] as String)
////            storePassword = keystoreProperties["storePassword"] as String
////        }
////    }
////
////    buildTypes {
////        release {
////            signingConfig = signingConfigs.getByName("release")
////            isMinifyEnabled = false
////            isShrinkResources = false
////        }
////        debug {
////            signingConfig = signingConfigs.getByName("debug")
////        }
////    }
////}
////
////flutter {
////    source = "../.."
////}
////
////dependencies {
////    implementation(platform("com.google.firebase:firebase-bom:34.5.0"))
////    implementation("com.google.firebase:firebase-analytics")
////    implementation("com.google.android.material:material:1.11.0")
////    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.0.3")
////    implementation("com.google.firebase:firebase-crashlytics")
////    implementation("com.google.firebase:firebase-analytics")
////}
////
////
//
//
//
////import java.util.Properties
////import java.io.FileInputStream
////
////plugins {
////    id("com.android.application")
////    id("kotlin-android")
////    // Flutter Gradle Plugin
////    id("dev.flutter.flutter-gradle-plugin")
////    id("com.google.gms.google-services")
////}
////
/////* 🔐 Load keystore properties */
////val keystoreProperties = Properties()
////val keystorePropertiesFile = rootProject.file("key.properties")
////if (keystorePropertiesFile.exists()) {
////    keystoreProperties.load(FileInputStream(keystorePropertiesFile))
////}
////
////android {
////    namespace = "com.talent_force_recruiter"
////    compileSdk = flutter.compileSdkVersion
////    ndkVersion = "27.0.12077973"
////
////    compileOptions {
////        isCoreLibraryDesugaringEnabled = true
////        sourceCompatibility = JavaVersion.VERSION_11
////        targetCompatibility = JavaVersion.VERSION_11
////    }
////
////    kotlinOptions {
////        jvmTarget = JavaVersion.VERSION_11.toString()
////    }
////
////    defaultConfig {
////        applicationId = "com.talent_force_recruiter"
////        minSdk = 23
////        targetSdk = flutter.targetSdkVersion
////        versionCode = flutter.versionCode
////        versionName = flutter.versionName
////    }
////
////    /* ✅ RELEASE SIGNING CONFIG */
////    signingConfigs {
////        create("release") {
////            keyAlias = keystoreProperties["keyAlias"] as String
////            keyPassword = keystoreProperties["keyPassword"] as String
////            storeFile = file(keystoreProperties["storeFile"] as String)
////            storePassword = keystoreProperties["storePassword"] as String
////        }
////    }
////
////    buildTypes {
////        release {
////            signingConfig = signingConfigs.getByName("release")
////            isMinifyEnabled = false
////            isShrinkResources = false
////        }
////        debug {
////            signingConfig = signingConfigs.getByName("debug")
////        }
////    }
////}
////
////flutter {
////    source = "../.."
////}
////
////dependencies {
////    // Firebase BOM
////    implementation(platform("com.google.firebase:firebase-bom:34.5.0"))
////
////    // Firebase Analytics
////    implementation("com.google.firebase:firebase-analytics")
////
////    // Material Components
////    implementation("com.google.android.material:material:1.11.0")
////
////    // Java 8+ desugaring
////    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.0.3")
////}
////
////
////
////
//////plugins {
//////    id("com.android.application")
//////    id("kotlin-android")
//////    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
//////    id("dev.flutter.flutter-gradle-plugin")
//////    id("com.google.gms.google-services")
//////}
//////
//////android {
//////    namespace = "com.talent_force_recruiter"
//////    compileSdk = flutter.compileSdkVersion
//////    ndkVersion = "27.0.12077973"
//////
//////    compileOptions {
//////        isCoreLibraryDesugaringEnabled = true
//////        sourceCompatibility = JavaVersion.VERSION_11
//////        targetCompatibility = JavaVersion.VERSION_11
//////    }
//////
//////    kotlinOptions {
//////        jvmTarget = JavaVersion.VERSION_11.toString()
//////    }
//////
//////    defaultConfig {
//////        // TODO: Specify your own unique Application ID (https://developer.android.com/studio/build/application-id.html).
//////        applicationId = "com.talent_force_recruiter"
//////        // You can update the following values to match your application needs.
//////        // For more information, see: https://flutter.dev/to/review-gradle-config.
//////        // minSdk = flutter.minSdkVersion
//////        minSdk = 23
//////        targetSdk = flutter.targetSdkVersion
//////        versionCode = flutter.versionCode
//////        versionName = flutter.versionName
//////    }
//////
//////    buildTypes {
//////        release {
//////            // TODO: Add your own signing config for the release build.
//////            // Signing with the debug keys for now, so `flutter run --release` works.
//////            signingConfig = signingConfigs.getByName("debug")
//////        }
//////    }
//////}
//////
//////flutter {
//////    source = "../.."
//////}
//////dependencies {
//////    // Import the Firebase BoM
//////    implementation(platform("com.google.firebase:firebase-bom:34.5.0"))
//////
//////
//////    // TODO: Add the dependencies for Firebase products you want to use
//////    // When using the BoM, don't specify versions in Firebase dependencies
//////    implementation("com.google.firebase:firebase-analytics")
//////    implementation("com.google.android.material:material:1.11.0")
//////
//////    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.0.3")
//////
//////
//////
//////    // Add the dependencies for any other desired Firebase products
//////    // https://firebase.google.com/docs/android/setup#available-libraries
//////}