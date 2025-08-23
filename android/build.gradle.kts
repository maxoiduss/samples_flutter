allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

val newBuildDir: Directory = rootProject.layout.buildDirectory.dir("../../build").get()
rootProject.layout.buildDirectory.value(newBuildDir)

subprojects {
    val newSubprojectBuildDir: Directory = newBuildDir.dir(project.name)
    project.layout.buildDirectory.value(newSubprojectBuildDir)
    // Exclude every task starting with 'lint' for shared_preferences_android
    if (project.name == "shared_preferences_android") {
        project.tasks.matching { it.name.startsWith("lint") }.configureEach {
            enabled = false
        }
    }
    project.evaluationDependsOn(":app")
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}

plugins{
    id("com.android.application") apply false
    id("com.android.library") apply false
}
