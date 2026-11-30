package dev.zeekr.camerax_android.common

import android.util.SizeF
import dev.zeekr.camerax_android.CameraXPigeonProxyApiRegistrar
import dev.zeekr.camerax_android.PigeonApiSizeFProxyApi

class SizeFImpl(registrar: CameraXPigeonProxyApiRegistrar) : PigeonApiSizeFProxyApi(registrar) {
    override fun pigeon_defaultConstructor(width: Double, height: Double): SizeF {
        return SizeF(width.toFloat(), height.toFloat())
    }

    override fun width(pigeon_instance: SizeF): Double {
        return pigeon_instance.width.toDouble()
    }

    override fun height(pigeon_instance: SizeF): Double {
        return pigeon_instance.height.toDouble()
    }
}