allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

val newBuildDir: Directory =
    rootProject.layout.buildDirectory
        .dir("../../build")
        .get()
rootProject.layout.buildDirectory.value(newBuildDir)

subprojects {
    val newSubprojectBuildDir: Directory = newBuildDir.dir(project.name)
    project.layout.buildDirectory.value(newSubprojectBuildDir)
}

// --- Penambal Namespace & Pemaksa NDK/SDK/CMake ---
subprojects {
    afterEvaluate {
        if (hasProperty("android")) {
            try {
                val ext = extensions.getByName("android")

                // 1. Suntik Namespace yang hilang (diperlukan untuk plugin lama seperti isar_flutter_libs)
                val getNamespace = ext.javaClass.getMethod("getNamespace")
                if (getNamespace.invoke(ext) == null) {
                    val setNamespace = ext.javaClass.getMethod("setNamespace", String::class.java)
                    val namespaceValue = if (group.toString().isNotEmpty()) group.toString() else "com.example.${project.name.replace("-", "_")}"
                    setNamespace.invoke(ext, namespaceValue)
                }

                // 2. Paksa semua package pakai NDK 26 agar tidak usah download lagi
                val setNdkVersion = ext.javaClass.getMethod("setNdkVersion", String::class.java)
                setNdkVersion.invoke(ext, "26.3.11579264")
                
                // 3. Paksa compileSdk ke 35 agar tidak mencari SDK yang tidak ada
                val setCompileSdk = ext.javaClass.getMethod("setCompileSdk", Integer::class.java)
                setCompileSdk.invoke(ext, 35)

                // 4. Paksa CMake version jika subproject menggunakan externalNativeBuild
                // Ini menangani error [CXX1300] CMake '3.22.1' was not found
                try {
                    val externalNativeBuild = ext.javaClass.getMethod("getExternalNativeBuild").invoke(ext)
                    val cmake = externalNativeBuild.javaClass.getMethod("getCmake").invoke(externalNativeBuild)
                    val setVersion = cmake.javaClass.getMethod("setVersion", String::class.java)
                    setVersion.invoke(cmake, "3.31.6")
                } catch (e: Exception) {
                    // Abaikan jika tidak ada externalNativeBuild atau cmake block
                }

            } catch (e: Exception) {
                // Abaikan jika tidak ada akses ke method tertentu
            }
        }
    }
}

subprojects {
    project.evaluationDependsOn(":app")
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
