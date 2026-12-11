import org.jetbrains.kotlin.gradle.dsl.JvmTarget

plugins {
    id("com.android.library")
    id("org.jetbrains.kotlin.android")
}

android {
    namespace = "com.harmanibike.tataretrosaf"
    compileSdk = 35
    buildFeatures { buildConfig = true }
    defaultConfig {
        minSdk = 23
        manifestPlaceholders["godotPluginName"] = "TataRetroSAF"
        manifestPlaceholders["godotPluginPackageName"] = "com.harmanibike.tataretrosaf"
        buildConfigField("String", "GODOT_PLUGIN_NAME", "\"TataRetroSAF\"")
        setProperty("archivesBaseName", "TataRetroSAF")
    }
    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }
    kotlin { compilerOptions { jvmTarget.set(JvmTarget.JVM_17) } }
}
dependencies {
    implementation("org.godotengine:godot:4.5.1.stable")
}
