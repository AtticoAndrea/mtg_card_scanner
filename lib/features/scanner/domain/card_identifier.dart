import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import 'dart:io';

class CardIdentifier extends StatefulWidget {
  const CardIdentifier({super.key, required this.inputFile});

  final XFile inputFile;

  @override
  State<CardIdentifier> createState() => _CardIdentifierState();
}

class _CardIdentifierState extends State<CardIdentifier> {
  final textRecognizer = TextRecognizer(script: TextRecognitionScript.latin);
  late InputImage inputImage;
  RecognizedText? recognizedText;

  @override
  void initState() {
    super.initState();
    final file = File(widget.inputFile.path);
    inputImage = InputImage.fromFile(file);

    _processImage();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: recognizedText == null
            ? const CircularProgressIndicator()
            : Text(recognizedText!.text),
      ),
    );
  }

  @override
  void dispose() {
    textRecognizer.close();
    super.dispose();
  }

  Future<void> _processImage() async {
    final result = await textRecognizer.processImage(inputImage);

    if (!mounted) return;

    setState(() {
      recognizedText = result;
    });
  }
}
