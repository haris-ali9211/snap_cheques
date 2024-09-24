package com.example.snap_cheques

import android.content.IntentSender
import android.widget.Toast
import androidx.activity.result.IntentSenderRequest
import androidx.activity.result.contract.ActivityResultContracts
import com.google.mlkit.vision.documentscanner.GmsDocumentScannerOptions
import com.google.mlkit.vision.documentscanner.GmsDocumentScannerOptions.CAPTURE_MODE_AUTO
import com.google.mlkit.vision.documentscanner.GmsDocumentScannerOptions.CAPTURE_MODE_MANUAL
import com.google.mlkit.vision.documentscanner.GmsDocumentScannerOptions.RESULT_FORMAT_JPEG
import com.google.mlkit.vision.documentscanner.GmsDocumentScannerOptions.SCANNER_MODE_FULL
import com.google.mlkit.vision.documentscanner.GmsDocumentScanning
import com.google.mlkit.vision.documentscanner.GmsDocumentScanningResult
import io.flutter.embedding.android.FlutterFragmentActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugins.GeneratedPluginRegistrant

class MainActivity : FlutterFragmentActivity() {

    private lateinit var methodChannelResult: MethodChannel.Result

    // Scanner launcher for document scanning result
    private val scannerLauncher = registerForActivityResult(
            ActivityResultContracts.StartIntentSenderForResult()
    ) { result ->
        if (result.resultCode == RESULT_OK) {
            val dicResult = GmsDocumentScanningResult.fromActivityResultIntent(result.data)
            dicResult?.pages?.let { pages ->
                for (page in pages) {
                    val imageUri = page.imageUri
                    methodChannelResult.success("$imageUri")
                }
            }
        }
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        // Register generated plugins
        GeneratedPluginRegistrant.registerWith(flutterEngine)

        // Register document scanner MethodChannel
        MethodChannel(
                flutterEngine.dartExecutor.binaryMessenger,
                "documentScannerPlatform"
        ).setMethodCallHandler { call, result ->
            methodChannelResult = result
            if (call.method == "scan") {
                val option = call.arguments as String
                val options = getScannerOptions(option)
                val scanner = GmsDocumentScanning.getClient(options)

                scanner.getStartScanIntent(this)
                        .addOnSuccessListener { intentSender: IntentSender? ->
                            scannerLauncher.launch(
                                    IntentSenderRequest.Builder(intentSender!!).build()
                            )
                        }
                        .addOnFailureListener { e: Exception ->
                            Toast.makeText(this, e.message, Toast.LENGTH_LONG).show()
                        }
            } else {
                result.notImplemented()
            }
        }

        // Register the view factory for "myImageView"
        flutterEngine.platformViewsController.registry.registerViewFactory(
                "myImageView",
                MyImageViewFactory() // Ensure MyImageViewFactory is implemented properly
        )
    }

    private fun getScannerOptions(option: String): GmsDocumentScannerOptions {
        return when (option) {
            "option1" -> GmsDocumentScannerOptions.Builder()
                    .setGalleryImportAllowed(false)
                    .setPageLimit(2)
                    .setResultFormats(RESULT_FORMAT_JPEG, SCANNER_MODE_FULL)
                    .setScannerMode(CAPTURE_MODE_MANUAL)
                    .build()
            "option2" -> GmsDocumentScannerOptions.Builder()
                    .setGalleryImportAllowed(false)
                    .setPageLimit(2)
                    .setResultFormats(RESULT_FORMAT_JPEG)
                    .setScannerMode(CAPTURE_MODE_MANUAL)
                    .build()
            "option3" -> GmsDocumentScannerOptions.Builder()
                    .setGalleryImportAllowed(false)
                    .setPageLimit(2)
                    .setResultFormats(RESULT_FORMAT_JPEG, SCANNER_MODE_FULL)
                    .setScannerMode(CAPTURE_MODE_AUTO)
                    .build()
            "option4" -> GmsDocumentScannerOptions.Builder()
                    .setGalleryImportAllowed(false)
                    .setPageLimit(2)
                    .setResultFormats(RESULT_FORMAT_JPEG)
                    .setScannerMode(CAPTURE_MODE_AUTO)
                    .build()
            else -> GmsDocumentScannerOptions.Builder()
                    .setGalleryImportAllowed(false)
                    .build() // Default option if none matches
        }
    }

    override fun onResume() {
        super.onResume()
        // Handle any camera or scanner resume logic if needed
    }

    override fun onPause() {
        super.onPause()
        // Handle any camera or scanner pause logic if needed
    }
}
