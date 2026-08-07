import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:mtg_card_scanner/features/scanner/domain/take_picture_screen.dart';

class ScannerPage extends StatefulWidget {
  const ScannerPage({super.key});

  @override
  State<ScannerPage> createState() => _ScannerPageState();
}

class _ScannerPageState extends State<ScannerPage> {
  late Future<List<CameraDescription>> _cameras;

  @override
  void initState() {
    super.initState();
    _cameras = availableCameras();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: _cameras,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        if (snapshot.hasError) {
          return Scaffold(
            body: Center(child: Text('Errore: ${snapshot.error}')),
          );
        }

        final cameras = snapshot.data!;

        return TakePictureScreen(camera: cameras.first);
      },
    );
  }
}
