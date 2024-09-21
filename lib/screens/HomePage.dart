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
  bool isManualOverride = false;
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

  // Build the camera preview widget
  Widget _buildCameraPreview() {
    if (cameraController == null || cameraController?.value.isInitialized == false) {
      return const Center(child: CircularProgressIndicator());
    }
    return CameraPreview(cameraController!);
  }

  // Flashlight toggle button with high priority and full width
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

  // Manual override switch for the flashlight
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
            // Re-enable automatic control when manual override is turned off
            _handleAutoFlashlightControl();
          }
        },
      ),
    );
  }

  // Setup camera controller
  Future<void> _setupCameraController() async {
    List<CameraDescription> _camera = await availableCameras();
    if (_camera.isNotEmpty) {
      setState(() {
        cameras = _camera;
        cameraController = CameraController(_camera.first, ResolutionPreset.high);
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
        await cameraController!.setFlashMode(FlashMode.torch);
      } catch (e) {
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
        await cameraController!.setFlashMode(FlashMode.off);
      } catch (e) {
        print('Error turning off flashlight: $e');
      }
    }
  }

  // Toggle flashlight based on user action
  void _toggleFlashlight() async {
    setState(() {
      isManualOverride = true; // Enable manual override when button is pressed
    });

    if (isTorchOn) {
      _turnFlashOff();
    } else {
      _turnFlashOn();
    }
  }

  // Automatically control flashlight based on light sensor when manual override is off
  void _handleAutoFlashlightControl() {
    if (_luxValue < 20 && !isTorchOn) {
      _turnFlashOn();
    } else if (_luxValue >= 20 && isTorchOn) {
      _turnFlashOff();
    }
  }

  @override
  void dispose() {
    cameraController?.dispose();
    super.dispose();
  }
}
