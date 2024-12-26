import 'dart:io';
import 'package:flutter/material.dart';
import 'package:gallery_picker/gallery_picker.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:path_provider/path_provider.dart'; // Import path_provider
import 'package:flutter/services.dart' show ByteData, rootBundle; // Import rootBundle

class TextExtractor extends StatefulWidget {
  const TextExtractor({super.key});

  @override
  State<TextExtractor> createState() => _TextExtractorState();
}

class _TextExtractorState extends State<TextExtractor> {
  File? selectedMediaFile;

  // Clear function to reset the state
  void _clearSelection() {
    setState(() {
      selectedMediaFile = null;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Cleared image and text')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
        title: const Text(
          'Text Extractor',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        elevation: 4.0, // Add elevation for better visual depth
        actions: [
          IconButton(
            icon: const Icon(Icons.photo_library),
            tooltip: 'Pick from Gallery',
            onPressed: _pickImage,
          ),
          IconButton(
            icon: const Icon(Icons.image),
            tooltip: 'Load Hardcoded Image',
            onPressed: _loadHardcodedImage,
          ),
          IconButton(
            icon: const Icon(Icons.clear),
            onPressed: selectedMediaFile != null ? _clearSelection : null,
          ),
        ],
      ),
      body: _buildBody(),
      floatingActionButton: selectedMediaFile != null
          ? FloatingActionButton(
        backgroundColor: Colors.blueAccent,
        onPressed: _clearSelection,
        child: const Icon(Icons.recycling, size: 30),
      )
          : null,
    );
  }

  // Method to request permissions and pick an image
  Future<void> _pickImage() async {
    var status = await Permission.storage.status;
    if (!status.isGranted) {
      Map<Permission, PermissionStatus> statuses = await [
        Permission.storage,
        Permission.camera
      ].request();
      status = statuses[Permission.storage]!;
      if (!status.isGranted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Storage permission denied')),
        );
        return;
      }
    }

    try {
      // Picking an image
      List<MediaFile>? mediaFiles = await GalleryPicker.pickMedia(
        context: context,
        singleMedia: true,
      );

      if (mediaFiles != null && mediaFiles.isNotEmpty) {
        File? file = await mediaFiles.first.getFile();
        if (file != null) {
          setState(() {
            selectedMediaFile = file;
          });
        }
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('No media files selected.')),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e')),
      );
    }
  }

  // Method to load the hardcoded image
  Future<void> _loadHardcodedImage() async {
    try {
      File file = await _loadAssetAsFile('assets/images/p1Micr.png');
      setState(() {
        selectedMediaFile = file;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Hardcoded image loaded')),
      );
    } catch (e) {
      print("error $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error loading hardcoded image: $e')),
      );
    }
  }

  // Function to load asset as File
  Future<File> _loadAssetAsFile(String assetPath) async {
    // Load asset data as byte data
    ByteData byteData = await rootBundle.load(assetPath);

    // Get the temporary directory
    Directory tempDir = await getTemporaryDirectory();
    String tempPath = tempDir.path;

    // Create a temporary file
    File tempFile = File('$tempPath/hardcoded_image.jpg');

    // Write the byte data to the temporary file
    await tempFile.writeAsBytes(byteData.buffer.asUint8List());

    return tempFile;
  }

  Widget _buildBody() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _imageWidget(),
            if (selectedMediaFile != null)
              Expanded(
                child: _extractTextWidget(),
              ),
          ],
        ),
      ),
    );
  }

  Widget _imageWidget() {
    if (selectedMediaFile == null) {
      return InkWell(
        onTap: () async {
          await _pickImage();
        },
        child: Container(
          height: 200,
          decoration: BoxDecoration(
            color: Colors.grey[200],
            borderRadius: BorderRadius.circular(10),
          ),
          child: const Center(
            child: Text(
              'Pick an image for text recognition',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),
          ),
        ),
      );
    }

    return Container(
      height: 300,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
            spreadRadius: 2,
          )
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Image.file(
          selectedMediaFile!,
          fit: BoxFit.contain,
          errorBuilder: (context, error, stackTrace) {
            return const Center(child: Text('Failed to load image'));
          },
        ),
      ),
    );
  }

  Widget _extractTextWidget() {
    if (selectedMediaFile == null) {
      return const Center(
        child: Text(
          'No result',
          style: TextStyle(
            fontSize: 18,
            color: Colors.grey,
          ),
        ),
      );
    }
    return FutureBuilder(
      future: _extractTextFromImage(selectedMediaFile),
      builder: (context, snapshot) {
        if (snapshot.hasData) {
          return _buildScrollableText(snapshot.data.toString());
        } else if (snapshot.hasError) {
          return Text(snapshot.error.toString());
        } else {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }
      },
    );
  }

  Widget _buildScrollableText(String text) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: 10),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 16.0,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
      ),
    );
  }

  Future<String> _extractTextFromImage(File? file) async {
    final textRecognizer = TextRecognizer(script: TextRecognitionScript.latin);

    final inputImage = InputImage.fromFile(file!);
    final recognizedText = await textRecognizer.processImage(inputImage);
    String text = recognizedText.text;
    textRecognizer.close();

    return text;
  }
}
