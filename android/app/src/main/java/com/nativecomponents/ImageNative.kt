package com.nativecomponents

import android.content.Context
import android.widget.LinearLayout
import androidx.compose.ui.platform.ComposeView
import android.util.Log
import androidx.compose.runtime.mutableStateOf


class ImageNative(context: Context) : LinearLayout(context) {
    private val imageUrlState = mutableStateOf("https://images.bursadabugun.com/galeriler/2019/04/08/57505-victoria-s-secret-melegi-barbara-palvin-modellik-daha-once-dusundugum-bir-fikir-degildi-5cab3f14c8376.jpg")
    private val composeView = ComposeView(context).apply {
        Log.d("appcontext", context::class.java.name)
        setContent {
            // 🔹 Call our Compose component here
            ImageViewCompose(imageUrlState.value)
        }
    }

    fun setImageUrl(url: String) {
        imageUrlState.value = url
        composeView.setContent { ImageViewCompose(imageUrlState.value) }
    }

    init {
        orientation = VERTICAL
        addView(
            composeView,
            LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.MATCH_PARENT)
        )
    }
}