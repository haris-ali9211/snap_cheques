package com.example.snap_cheques

import android.widget.Toast
import androidx.activity.result.IntentSenderRequest
import androidx.activity.result.contract.ActivityResultContracts
import com.google.mlkit.vision.documentscanner.GmsDocumentScannerOptions
import com.google.mlkit.vision.documentscanner.GmsDocumentScanning
import com.google.mlkit.vision.documentscanner.GmsDocumentScanningResult
import io.flutter.embedding.android.FlutterFragmentActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterFragmentActivity() {

    private lateinit var methodChannelResult: MethodChannel.Result

    private val options = GmsDocumentScannerOptions.Builder()
            .setGalleryImportAllowed(false)
            .setPageLimit(2)
            .setResultFormats(
                    GmsDocumentScannerOptions.RESULT_FORMAT_JPEG,
                    GmsDocumentScannerOptions.RESULT_FORMAT_PDF
            )
            .setScannerMode(GmsDocumentScannerOptions.SCANNER_MODE_FULL)
            .build()

    private val scanner = GmsDocumentScanning.getClient(options)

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
        flutterEngine.platformViewsController.registry.registerViewFactory(
                "myImageView",
                MyImageViewFactory()
        )

        MethodChannel(
                flutterEngine.dartExecutor.binaryMessenger,
                "documentScannerPlatform"
        ).setMethodCallHandler { call, result ->
            methodChannelResult = result
            when (call.method) {
                "scan" -> {
                    scanner.getStartScanIntent(this)
                            .addOnSuccessListener { intentSender ->
                                scannerLauncher.launch(
                                        IntentSenderRequest.Builder(intentSender).build()
                                )
                            }
                            .addOnFailureListener {
                                Toast.makeText(
                                        this,
                                        "${it.message}",
                                        Toast.LENGTH_LONG
                                ).show()
                            }
                }
                else -> {
                    result.notImplemented()
                }
            }
        }
    }
}
