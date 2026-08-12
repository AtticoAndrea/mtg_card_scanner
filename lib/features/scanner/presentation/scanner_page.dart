import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:mtg_card_scanner/database/app_database.dart';
import 'package:mtg_card_scanner/features/scanner/presentation/take_picture_screen.dart';

//stateful widget, lo stato gestisce inizializzazione selezione delle fotocamere
class ScannerPage extends StatefulWidget {
  final AppDatabase database;
  const ScannerPage({super.key, required this.database});

  @override
  State<ScannerPage> createState() => _ScannerPageState();
}

class _ScannerPageState extends State<ScannerPage> {
  //varibile da inizializzare in seguito, lista di camere del dispositivo
  late Future<List<CameraDescription>> _cameras;

  @override
  void initState() {
    super.initState();
    //_cameras contiene il Future, non lista
    _cameras = availableCameras();
  }

  @override
  Widget build(BuildContext context) {
    /* build in base a Future _cameras
    waiting -> cerchio caricamento
    error -> messaggio errore
    done -> take_picture_screen
    */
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

        //_cameras è not null quindi estraggo la lista dal Future
        final cameras = snapshot.data!;

        //chiamo schermata di scatto passando la camera principale del telefono
        return TakePictureScreen(
          camera: cameras.first,
          database: widget.database,
        );
      },
    );
  }
}
