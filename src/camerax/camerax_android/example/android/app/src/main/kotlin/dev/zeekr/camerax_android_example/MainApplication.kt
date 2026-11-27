package dev.zeekr.camerax_android_example

import android.app.Application
import android.util.Log
import androidx.camera.camera2.Camera2Config
import androidx.camera.core.CameraXConfig

class MainApplication : Application(), CameraXConfig.Provider {
    override fun getCameraXConfig(): CameraXConfig {
        val configuration = Camera2Config.defaultConfig()
        return CameraXConfig.Builder.fromConfig(configuration).setMinimumLoggingLevel(Log.WARN)
            .build()
    }
}