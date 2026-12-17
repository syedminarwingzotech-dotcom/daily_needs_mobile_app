import com.android.build.gradle.AppExtension

val android = project.extensions.getByType(AppExtension::class.java)

android.apply {
    flavorDimensions("flavor-type")

    productFlavors {
        create("dev") {
            dimension = "flavor-type"
            applicationIdSuffix = ".dev"
            versionNameSuffix = "-dev"
            resValue(type = "string", name = "app_name", value = "Daily Needs Dev")
            buildConfigField("String", "BUILD_FLAVOR", "\"dev\"")
        }
        create("prod") {
            dimension = "flavor-type"
            resValue(type = "string", name = "app_name", value = "Daily Needs")
            buildConfigField("String", "BUILD_FLAVOR", "\"prod\"")
        }
    }
}
