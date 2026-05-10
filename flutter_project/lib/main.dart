import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image/image.dart' as img;
import 'package:image_picker/image_picker.dart';
import 'package:tflite_flutter/tflite_flutter.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'DeepFake Detector',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late Interpreter _interpreter;
  File? _image;
  String _result = "Select an image to detect";

  @override
  void initState() {
    super.initState();
    _loadModel();
  }

  Future<void> _loadModel() async {
    try {
      _interpreter = await Interpreter.fromAsset('deepfake_detector.tflite');
      print("Model loaded successfully!");
    } catch (e) {
      print("Error loading model: $e");
      setState(() {
        _result = "Error loading model: $e";
      });
    }
  }

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      setState(() {
        _image = File(pickedFile.path);
        _result = "Processing...";
      });
      await _runModel(_image!);
    }
  }

  Future<void> _runModel(File image) async {
    try {
      // Preprocess the image
      final input = await _preprocessImage(image);

      // Prepare output tensor
      final output = List.filled(1, 0.0).reshape([1, 1]);

      // Run inference
      _interpreter.run([input], output);

      setState(() {
        _result = output[0][0] > 0.5 ? "Fake" : "Real";
      });
    } catch (e) {
      print("Error processing the image: $e");
      setState(() {
        _result = "Error processing the image: $e";
      });
    }
  }

  Future<List<List<List<double>>>> _preprocessImage(File image) async {
    try {
      // Read the image as bytes
      final bytes = await image.readAsBytes();

      // Decode the image to a usable format
      final img.Image? decodedImage = img.decodeImage(bytes);
      if (decodedImage == null) {
        throw Exception("Failed to decode the image. Please use a valid image file.");
      }

      // Resize the image to 224x224
      final img.Image resizedImage = img.copyResize(decodedImage, width: 224, height: 224);

      // Ensure dimensions are correct
      if (resizedImage.width != 224 || resizedImage.height != 224) {
        throw Exception("Resizing failed. Image dimensions are not 224x224.");
      }

      // Convert image pixels to a tensor (List<List<List<double>>>)
      final List<List<List<double>>> input = List.generate(
        224,
        (y) => List.generate(
          224,
          (x) {
            final pixel = resizedImage.getPixel(x, y);

            // Extract RGB values and normalize to [0.0, 1.0]
            final double r = img.getRed(pixel) / 255.0;
            final double g = img.getGreen(pixel) / 255.0;
            final double b = img.getBlue(pixel) / 255.0;

            return [r, g, b];
          },
        ),
      );

      return input;
    } catch (e) {
      throw Exception("Error preprocessing the image: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('DeepFake Detector')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (_image != null) Image.file(_image!),
            const SizedBox(height: 20),
            Text(
              _result,
              style: const TextStyle(fontSize: 20),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _pickImage,
              child: const Text('Pick an Image'),
            ),
          ],
        ),
      ),
    );
  }
}