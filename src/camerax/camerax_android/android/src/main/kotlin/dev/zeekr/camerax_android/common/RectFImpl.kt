package dev.zeekr.camerax_android.common

import android.graphics.RectF
import dev.zeekr.camerax_android.CameraXPigeonProxyApiRegistrar
import dev.zeekr.camerax_android.PigeonApiRectFProxyApi

class RectFImpl(registrar: CameraXPigeonProxyApiRegistrar) : PigeonApiRectFProxyApi(registrar) {
    override fun pigeon_defaultConstructor(
        left: Double, top: Double, right: Double, bottom: Double
    ): RectF {
        return RectF(left.toFloat(), top.toFloat(), right.toFloat(), bottom.toFloat())
    }

    override fun left(pigeon_instance: RectF): Double {
        return pigeon_instance.left.toDouble()
    }

    override fun top(pigeon_instance: RectF): Double {
        return pigeon_instance.top.toDouble()
    }

    override fun right(pigeon_instance: RectF): Double {
        return pigeon_instance.right.toDouble()
    }

    override fun bottom(pigeon_instance: RectF): Double {
        return pigeon_instance.bottom.toDouble()
    }
}