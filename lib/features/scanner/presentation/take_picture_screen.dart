import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import 'package:mtg_card_scanner/database/app_database.dart';
import 'package:mtg_card_scanner/features/scanner/domain/card_reader.dart';

//stateful widget, stato gestisce il camera controller
//camera parametro obbligatorio
class TakePictureScreen extends StatefulWidget {
  const TakePictureScreen({
    super.key,
    required this.camera,
    required this.database,
  });

  final AppDatabase database;
  //info sulla camera da usare
  final CameraDescription camera;

  @override
  TakePictureScreenState createState() => TakePictureScreenState();
}

class TakePictureScreenState extends State<TakePictureScreen> {
  //controller fotocamera
  late CameraController _controller;
  //Future di inizializzazione della fotocamera
  late Future<void> _initializeControllerFuture;

  @override
  void initState() {
    super.initState();
    //creo il controller
    _controller = CameraController(widget.camera, ResolutionPreset.medium);
    //chiedo al controller di inizializzare la fotocamera
    _initializeControllerFuture = _controller.initialize();
  }

  //rilascia risorse quando schermata viene chiusa
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Take a picture")),
      /*build in base a stato di inzializzazione fotocamera
      wainting -> cerchio caricamento 
      done -> camera preview
      */
      body: FutureBuilder<void>(
        future: _initializeControllerFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.done) {
            return CameraPreview(_controller);
          } else {
            return const Center(child: CircularProgressIndicator());
          }
        },
      ),
      //pulsante per scattare
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          try {
            //aspetto camera sia inizializzata
            await _initializeControllerFuture;
            //scatto foto
            final image = await _controller.takePicture();
            //se questo widget non è più presente nell'albero fermati
            if (!context.mounted) return;
            //passo a card identifeir per identificazione
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) =>
                    CardReader(inputFile: image, database: widget.database),
              ),
            );
          } catch (e) {
            debugPrint(e.toString());
          }
        },
        child: const Icon(Icons.camera_alt),
      ),
    );
  }
}
