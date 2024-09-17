package com.example.snap_cheques

import android.content.Context
import android.view.View
import android.widget.ImageView
import coil.load
import io.flutter.plugin.platform.PlatformView


class MyImageView(context: Context, id: Int, creationParams: Map<String?, Any?>? ) : PlatformView {
    private val imageView : ImageView

    override fun getView(): View {
        return imageView
    }

    override fun dispose() {
        TODO("Not yet implemented")
    }

    init {
        imageView = ImageView(context)
        imageView.load(creationParams?.get("text")?.toString())
    }
}