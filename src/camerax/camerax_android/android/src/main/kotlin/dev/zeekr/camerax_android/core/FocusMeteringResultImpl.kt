package dev.zeekr.camerax_android.core

import androidx.camera.core.FocusMeteringResult
import dev.zeekr.camerax_android.CameraXPigeonProxyApiRegistrar
import dev.zeekr.camerax_android.PigeonApiFocusMeteringResultProxyApi

class FocusMeteringResultImpl(registrar: CameraXPigeonProxyApiRegistrar) :
    PigeonApiFocusMeteringResultProxyApi(registrar) {
    override fun isFocusSuccessful(pigeon_instance: FocusMeteringResult): Boolean {
        return pigeon_instance.isFocusSuccessful
    }
}