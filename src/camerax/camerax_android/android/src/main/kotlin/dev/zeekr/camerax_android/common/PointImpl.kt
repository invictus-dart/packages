package dev.zeekr.camerax_android.common

import android.graphics.Point
import dev.zeekr.camerax_android.CameraXPigeonProxyApiRegistrar
import dev.zeekr.camerax_android.PigeonApiPointProxyApi

class PointImpl(registrar: CameraXPigeonProxyApiRegistrar) : PigeonApiPointProxyApi(registrar) {
    override fun pigeon_defaultConstructor(x: Long, y: Long): Point {
        return Point(x.toInt(), y.toInt())
    }

    override fun x(pigeon_instance: Point): Long {
        return pigeon_instance.x.toLong()
    }

    override fun y(pigeon_instance: Point): Long {
        return pigeon_instance.y.toLong()
    }
}