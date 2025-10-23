package com.nativecomponents

import android.graphics.Color
import com.facebook.react.bridge.Native
import com.facebook.react.bridge.ReadableArray
import com.facebook.react.module.annotations.ReactModule;
import com.facebook.react.uimanager.SimpleViewManager;
import com.facebook.react.uimanager.ThemedReactContext;
import android.util.Log

@ReactModule(name = ImageNativeManager.REACT_CLASS)
class ReactWebViewManager(context: ReactApplicationContext) : SimpleViewManager<ImageNative>() {

    override fun getName(): String = REACT_CLASS
    override fun createViewInstance(context: ThemedReactContext): ImageNative = ImageNative(context)

    override fun getCommandsMap(): Map<String, Int> {
        return mapOf(
            "setImageUrl" to 1,
        )
    }

    override fun receiveCommand(
        root: ImageNative,
        commandId: String,
        args: ReadableArray?
    ) {
        when (commandId) {
            "setImageUrl" -> {
                val imageUrl = args?.getString(0) ?: "green"
                root.setImageUrl(imageUrl)
            }
        }
    }

    companion object {
        const val REACT_CLASS = "CustomWebView"
    }
}