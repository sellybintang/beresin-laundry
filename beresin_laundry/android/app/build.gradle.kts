import java.util.Properties

plugins {
    id("com.android.application")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "id.beresin.laundry"
    // flutter_local_notifications 23 butuh compileSdk 37 (hanya untuk
    // kompilasi; minSdk & targetSdk tidak berubah).
    compileSdk = 37
    ndkVersion = flutter.ndkVersion

    // Lint Android (bukan pemeriksa kode Dart) mogok saat menganalisis
    // plugin image_picker di JDK 17; tidak memengaruhi isi APK.
    lint {
        checkReleaseBuilds = false
    }

    compileOptions {
        // flutter_local_notifications butuh desugaring (java.time di API 26).
        isCoreLibraryDesugaringEnabled = true
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {
        // PERMANEN (keputusan owner 7 Des 2026): jangan diganti setelah APK
        // pertama dibagikan, karena ID Perangkat & lisensi ikut berubah.
        applicationId = "id.beresin.laundry"
        // NFR-02: Android 8.0 (API 26) ke atas.
        minSdk = 26
        targetSdk = flutter.targetSdkVersion
        // Uses the version code from pubspec.yaml. When using split APKs, 1000 * ABI_VERSION
        // is added automatically by Flutter. (https://developer.android.com/studio/build/configure-apk-splits#configure-APK-versions)
        // You can force using the value of versionCode by specifying the `-P force-version-code-ignoring-abi=true`
        // flag during build.
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    // ARSITEKTUR A8: dua mode build.
    // dev  = bisa dipasang berdampingan dengan prod, data contoh, log rinci.
    // prod = rilis ke pembeli; tanpa izin INTERNET (src/prodRelease).
    buildFeatures {
        resValues = true
    }

    flavorDimensions += "mode"
    productFlavors {
        create("dev") {
            dimension = "mode"
            applicationIdSuffix = ".dev"
            versionNameSuffix = "-dev"
            resValue("string", "app_name", "BeresIn Dev")
        }
        create("prod") {
            dimension = "mode"
            resValue("string", "app_name", "BeresIn Laundry")
        }
    }

    // Tanda tangan rilis dari android/key.properties (TIDAK masuk Git).
    // Keystore asli disimpan di luar repositori (D:\beresin-kunci) dan
    // wajib dicadangkan owner di 2 tempat. Bila key.properties tidak ada,
    // build rilis memakai kunci debug (hanya untuk coba-coba, jangan dibagikan).
    val fileKunci = rootProject.file("key.properties")
    val adaKunciRilis = fileKunci.exists()
    if (adaKunciRilis) {
        val props = Properties().apply { fileKunci.inputStream().use { load(it) } }
        signingConfigs {
            create("rilis") {
                keyAlias = props.getProperty("keyAlias")
                keyPassword = props.getProperty("keyPassword")
                storeFile = file(props.getProperty("storeFile"))
                storePassword = props.getProperty("storePassword")
            }
        }
    }

    buildTypes {
        release {
            signingConfig = if (adaKunciRilis) {
                signingConfigs.getByName("rilis")
            } else {
                logger.warn("key.properties tidak ada: APK rilis ditandatangani kunci DEBUG")
                signingConfigs.getByName("debug")
            }
        }
    }
}

kotlin {
    compilerOptions {
        jvmTarget = org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17
    }
}

flutter {
    source = "../.."
}

dependencies {
    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.1.4")
}
