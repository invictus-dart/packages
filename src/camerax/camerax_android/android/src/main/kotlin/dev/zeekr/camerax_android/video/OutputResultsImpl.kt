package dev.zeekr.camerax_android.video

import androidx.camera.video.OutputResults
import dev.zeekr.camerax_android.CameraXPigeonProxyApiRegistrar
import dev.zeekr.camerax_android.PigeonApiOutputResultsProxyApi
import dev.zeekr.camerax_android.common.api

class OutputResultsImpl(registrar: CameraXPigeonProxyApiRegistrar) : PigeonApiOutputResultsProxyApi(registrar) {
    override fun outputUri(pigeon_instance: OutputResults): String? {
        return pigeon_instance.outputUri.api
    }
}