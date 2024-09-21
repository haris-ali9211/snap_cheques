import 'package:camera/camera.dart';
import 'package:light/light.dart';
import 'package:flutter/material.dart';
import 'dart:async';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<CameraDescription> cameras = [];
  CameraController? cameraController;
  bool isTorchOn = false;
  bool isManualOverride = false;
  late Light _light;
  int _luxValue = 0;
  StreamSubscription<int>? _lightSubscription;

  @override
  void initState() {
    super.initState();
    _setupCameraController();
    _light = Light();
    _lightSubscription = _light.lightSensorStream.listen(_onData);
  }

  void _onData(int luxValue) async {
    if (!mounted) return;
    setState(() {
      _luxValue = luxValue;
    });

    if (!isManualOverride) {
      if (_luxValue < 20 && !isTorchOn) {
        _turnFlashOn();
      } else if (_luxValue >= 20 && isTorchOn) {
        _turnFlashOff();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.blue,
        title: const Text('Camera & Light Sensor'),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(child: _buildCameraPreview()),
            _buildFlashToggleButton(),
            _buildInfoPanel(),
            _buildManualOverrideSwitch(),
          ],
        ),
      ),
    );
  }

  Widget _buildCameraPreview() {
    if (cameraController == null || cameraController?.value.isInitialized == false) {
      return const Center(child: CircularProgressIndicator());
    }
    return CameraPreview(cameraController!);
  }

  Widget _buildFlashToggleButton() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: ElevatedButton.icon(
        onPressed: _toggleFlashlight,
        icon: Icon(isTorchOn ? Icons.flash_off : Icons.flash_on),
        label: Text(isTorchOn ? 'Turn Off Flashlight' : 'Turn On Flashlight'),
        style: ElevatedButton.styleFrom(
          minimumSize: const Size.fromHeight(50),
          textStyle: const TextStyle(fontSize: 18),
        ),
      ),
    );
  }

  Widget _buildInfoPanel() {
    return Container(
      padding: const EdgeInsets.all(16.0),
      color: Colors.white,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'Brightness: $_luxValue',
            style: const TextStyle(fontSize: 20, color: Colors.black),
          ),
          Icon(
            isTorchOn ? Icons.flash_on : Icons.flash_off,
            color: Colors.black,
            size: 30,
          ),
        ],
      ),
    );
  }

  Widget _buildManualOverrideSwitch() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: SwitchListTile(
        title: const Text("Manual Flashlight Override"),
        value: isManualOverride,
        onChanged: (value) {
          setState(() {
            isManualOverride = value;
          });
          if (!isManualOverride) {
            _handleAutoFlashlightControl();
          }
        },
      ),
    );
  }

  Future<void> _setupCameraController() async {
    List<CameraDescription> _camera = await availableCameras();
    if (_camera.isNotEmpty) {
      setState(() {
        cameras = _camera;
        cameraController = CameraController(_camera.first, ResolutionPreset.high);
      });
      cameraController?.initialize().then((_) {
        if (mounted) {
          setState(() {});
        }
      });
    }
  }

  void _turnFlashOn() async {
    if (cameraController != null && cameraController!.value.isInitialized) {
      setState(() {
        isTorchOn = true;
      });

      try {
        await cameraController!.setFlashMode(FlashMode.torch);
      } catch (e) {
        print('Error turning on flashlight: $e');
      }
    }
  }

  void _turnFlashOff() async {
    if (cameraController != null && cameraController!.value.isInitialized) {
      setState(() {
        isTorchOn = false;
      });

      try {
        await cameraController!.setFlashMode(FlashMode.off);
      } catch (e) {
        print('Error turning off flashlight: $e');
      }
    }
  }

  void _toggleFlashlight() async {
    setState(() {
      isManualOverride = true;
    });

    if (isTorchOn) {
      _turnFlashOff();
    } else {
      _turnFlashOn();
    }
  }

  void _handleAutoFlashlightControl() {
    if (_luxValue < 20 && !isTorchOn) {
      _turnFlashOn();
    } else if (_luxValue >= 20 && isTorchOn) {
      _turnFlashOff();
    }
  }

  @override
  void dispose() {
    _lightSubscription?.cancel();
    cameraController?.dispose();
    super.dispose();
  }
}
