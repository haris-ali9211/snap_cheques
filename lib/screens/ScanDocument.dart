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
        body: SafeArea(
            child: Column(
      children: [
        TextButton(
            onPressed: () async {
              try {
                final String result =
                    await documentScannerChannel.invokeMethod("scan");
                debugPrint(result);
                setState(() {
                  data = result;
                });
              } on PlatformException catch (e) {
                debugPrint("Fail: ${e.message}");
              }
            },
            child: Text("Scan")),
        data == ""
            ? SizedBox()
            : Column(
                children: [
                  SizedBox(
                    width: 200,
                    height: 200,
                    child: MyImageView(text: data),
                  )
                ],
              )
      ],
    )));
  }
}
