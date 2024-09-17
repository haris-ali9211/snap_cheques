import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

const myImageView = "myImageView";

class MyImageView extends StatefulWidget {
  const MyImageView({required this.text, super.key});

  final String text;

  @override
  State<MyImageView> createState() => _MyImageViewState();
}

class _MyImageViewState extends State<MyImageView> {
  final Map<String, dynamic> creationParams = <String, dynamic>{};
  late Key _key;

  @override
  void initState() {
    super.initState();
    _key = UniqueKey();
    creationParams['text'] = widget.text;
  }

  @override
  void didUpdateWidget(covariant MyImageView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.text != oldWidget.text) {
      creationParams['text'] = widget.text;
      _key = UniqueKey();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Platform.isAndroid
        ? AndroidView(
            key: _key,
            viewType: myImageView,
            layoutDirection: TextDirection.ltr,
            creationParams: creationParams,
            creationParamsCodec: const StandardMessageCodec())
        : UiKitView(
            key: _key,
            viewType: myImageView,
            layoutDirection: TextDirection.ltr,
            creationParams: creationParams,
            creationParamsCodec: const StandardMessageCodec());
  }
}
