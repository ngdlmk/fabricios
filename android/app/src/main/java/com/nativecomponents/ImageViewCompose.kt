package com.nativecomponents
import android.util.Log
import androidx.compose.foundation.background
import androidx.compose.foundation.layout.*
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.compose.foundation.Image
import coil.compose.rememberAsyncImagePainter

@Composable
fun ImageViewCompose(imageUrl: String) {
    Box(
        modifier = Modifier
            .fillMaxSize()
            .background(Color.LightGray),
        contentAlignment = Alignment.Center
    ) {
        Column(
            horizontalAlignment = Alignment.CenterHorizontally,
            verticalArrangement = Arrangement.spacedBy(16.dp)
        ) {
            // 🔴 Red square
            Box(
                modifier = Modifier
                    .size(120.dp)
                    .background(Color.Red)
            )

            // 🟢 Green square
            Box(
                modifier = Modifier
                    .size(120.dp)
                    .background(Color.Green)
            )
            Image(
                painter = rememberAsyncImagePainter(imageUrl),
                contentDescription = "Web image",
                modifier = Modifier.size(150.dp)
            )

            // Text
            Text(
                text = "Hello from Compose 🎉",
                fontSize = 20.sp,
                color = Color.Black
            )
        }
    }
}
