import 'package:camera/camera.dart';
import 'package:light/light.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<CameraDescription> cameras = [];
  CameraController? cameraController;
  bool isTorchOn = false;
  late Light _light;
  int _luxValue = 0;

  @override
  void initState() {
    super.initState();
    _setupCameraController();
    _light = Light();
    _light.lightSensorStream.listen(_onData);
  }

  void _onData(int luxValue) async {
    print('Lux value: $luxValue');

    setState(() {
      _luxValue = luxValue;
    });

    // Define a threshold for darkness (e.g., luxValue < 20)
    if (_luxValue < 20 && !isTorchOn) {
      _turnFlashOn();
    } else if (_luxValue >= 20 && isTorchOn) {
      _turnFlashOff();
    }
  }

  @override
  Widget build(BuildContext context) {


    return _buildUI();
  }

  Widget _buildUI() {
    if (cameraController == null || cameraController?.value.isInitialized == false) {
      return const Center(child: CircularProgressIndicator());
    }
    return SafeArea(
      child: SizedBox.expand(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(
              child: CameraPreview(
                cameraController!,
              ),
            ),
            Text("brightness ${_luxValue}",
                style: TextStyle(color: Colors.white, fontSize: 20)),
            ElevatedButton(
              onPressed: _toggleFlashlight,
              child: Text(isTorchOn ? 'Turn Off Flashlight' : 'Turn On Flashlight'),
            ),
          ],
        ),
      ),
    );
  }

  // Setup camera controller to access the camera
  Future<void> _setupCameraController() async {
    List<CameraDescription> _camera = await availableCameras();
    if (_camera.isNotEmpty) {
      setState(() {
        cameras = _camera;
        cameraController = CameraController(
          _camera.first,
          ResolutionPreset.high,
        );
      });
      cameraController?.initialize().then((_) {
        setState(() {});
      });
    }
  }

  // Method to turn on the flashlight
  void _turnFlashOn() async {
    if (cameraController != null && cameraController!.value.isInitialized) {
      setState(() {
        isTorchOn = true;
      });

      try {
        // Turn on the flashlight
        await cameraController!.setFlashMode(FlashMode.torch);
      } catch (e) {
        // Handle any errors that occur while setting the flashlight
        print('Error turning on flashlight: $e');
      }
    }
  }

  // Method to turn off the flashlight
  void _turnFlashOff() async {
    if (cameraController != null && cameraController!.value.isInitialized) {
      setState(() {
        isTorchOn = false;
      });

      try {
        // Turn off the flashlight
        await cameraController!.setFlashMode(FlashMode.off);
      } catch (e) {
        // Handle any errors that occur while turning off the flashlight
        print('Error turning off flashlight: $e');
      }
    }
  }

  // Toggle flashlight manually
  void _toggleFlashlight() async {
    if (isTorchOn) {
      _turnFlashOff();
    } else {
      _turnFlashOn();
    }
  }

  @override
  void dispose() {
    cameraController?.dispose();
    super.dispose();
  }
}
