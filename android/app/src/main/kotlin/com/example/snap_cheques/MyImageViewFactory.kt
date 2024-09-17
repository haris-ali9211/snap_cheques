package com.example.snap_cheques

import android.content.Context
import io.flutter.plugin.common.StandardMessageCodec
import io.flutter.plugin.platform.PlatformView
import io.flutter.plugin.platform.PlatformViewFactory

class MyImageViewFactory : PlatformViewFactory(StandardMessageCodec.INSTANCE){
    override fun create(context: Context, viewId: Int, arg: Any?): PlatformView{
        val creationParams = arg as Map<String?, Any?>?
        return MyImageView(context, viewId, creationParams)
    }

}