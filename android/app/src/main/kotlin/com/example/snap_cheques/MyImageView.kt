package com.example.snap_cheques

import android.content.Context
import android.view.View
import android.widget.ImageView
import coil.load
import io.flutter.plugin.platform.PlatformView

class MyImageView(
        context: Context,
        id: Int,
        creationParams: Map<String?, Any?>?
) : PlatformView {
    private val imageView: ImageView

    override fun getView(): View {
        return imageView
    }

    override fun dispose() {
        // Clean up resources if any (e.g., listeners, bindings)
        // Currently, there are no resources to clean up.
        // If you add resources in the future, ensure they are properly released here.
    }

    init {
        imageView = ImageView(context)
        imageView.load(creationParams?.get("text")?.toString())
    }
}