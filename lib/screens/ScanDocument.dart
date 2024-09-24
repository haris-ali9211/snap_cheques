import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'MyImageView.dart';

class ScanDocument extends StatefulWidget {
  const ScanDocument({super.key});

  @override
  State<ScanDocument> createState() => _ScanDocumentState();
}

class _ScanDocumentState extends State<ScanDocument> {
  static const documentScannerChannel =
  MethodChannel("documentScannerPlatform");
  var data = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.blue,
        title: const Text('Camera & Light Sensor'),
      ),
      body: Center(
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "CAPTURE_MODE_MANUAL",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: 12),
              ElevatedButton(
                onPressed: () async {
                  await _scanDocument("option1");
                },
                child: Text("Scan Document Option 01"),
              ),
              SizedBox(height: 30),
              Text(
                "SCANNER_MODE_FULL and CAPTURE_MODE_MANUAL",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: 12),
              ElevatedButton(
                onPressed: () async {
                  await _scanDocument("option2");
                },
                child: Text("Scan Document Option 02"),
              ),
              SizedBox(height: 30),
              Text(
                "SCANNER_MODE_FULL and CAPTURE_MODE_AUTO",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: 12),
              ElevatedButton(
                onPressed: () async {
                  await _scanDocument("option3");
                },
                child: Text("Scan Document Option 03"),
              ),
              SizedBox(height: 30),
              Text(
                "CAPTURE_MODE_AUTO",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: 12),
              ElevatedButton(
                onPressed: () async {
                  await _scanDocument("option4");
                },
                child: Text("Scan Document Option 04"),
              ),
              SizedBox(height: 30),
              data == ""
                  ? SizedBox()
                  : Column(
                children: [
                  SizedBox(
                    width: 200,
                    height: 200,
                    child: MyImageView(text: data),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _scanDocument(String option) async {
    try {
      final String result =
      await documentScannerChannel.invokeMethod("scan", option);
      debugPrint(result);
      setState(() {
        data = result;
      });
    } on PlatformException catch (e) {
      debugPrint("Fail: ${e.message}");
    }
  }
}
