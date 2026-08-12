import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import 'package:mtg_card_scanner/database/app_database.dart';
import 'dart:io';

import 'package:mtg_card_scanner/features/scanner/domain/card_identifier.dart';

//stateful widget. stato gestisce la procedura di OCR
//foto parametro obbligatorio
class CardReader extends StatefulWidget {
  const CardReader({
    super.key,
    required this.inputFile,
    required this.database,
  });

  final XFile inputFile;
  final AppDatabase database;

  @override
  State<CardReader> createState() => _CardReaderState();
}

class _CardReaderState extends State<CardReader> {
  //creo componente MLKit che fa riconoscimento testo
  final textRecognizer = TextRecognizer(script: TextRecognitionScript.latin);
  //immagine nel formato da passare ad MLKit
  late InputImage inputImage;
  //risultato di OCR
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
            : CardIdentifier(
                inputText: recognizedText!.text,
                database: widget.database,
              ),
      ),
    );
  }

  //libera risorse quando il widget è eliminato
  @override
  void dispose() {
    textRecognizer.close();
    super.dispose();
  }

  //metodo asincrono, analisi immagine richiede tempo
  Future<void> _processImage() async {
    final result = await textRecognizer.processImage(inputImage);

    //verifica che il widget esista ancora nell'albero
    if (!mounted) return;

    //terminato OCR aggiorno lo stato, innescando build
    setState(() {
      recognizedText = result;
    });
  }
}
