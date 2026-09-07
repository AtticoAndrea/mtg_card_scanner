import 'package:drift/drift.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:mtg_card_scanner/database/app_database.dart';
import 'dart:convert';
import 'package:mtg_card_scanner/features/scanner/data/mtgcard.dart';

//stateful widget, lo stato gestisce la procedura di identificazione della carta
//input text parametro obbligatorio
class CardIdentifier extends StatefulWidget {
  const CardIdentifier({
    super.key,
    required this.inputText,
    required this.database,
  });

  final String inputText;
  final AppDatabase database;

  @override
  State<CardIdentifier> createState() => _CardIdentifierState();
}

class _CardIdentifierState extends State<CardIdentifier> {
  //conterrà il nome della carta estratto dall'ocr in input
  late final String cardName;
  MTGCard? identifiedCard;

  @override
  void initState() {
    super.initState();
    //estraggo la prima riga dall'ocr che ho in input (nome della carta)
    cardName = widget.inputText.split('\n')[0];
    //TEST
    //print(cardName);

    //chiamata al metodo che farà richiesta http all'api
    _scryfallService(cardName);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: identifiedCard == null
            ? const CircularProgressIndicator()
            : Flex(
                direction: Axis.vertical,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.network(identifiedCard!.imageUrl!),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {
                      _saveCard(identifiedCard!);
                    },
                    child: const Text('Add to collection'),
                  ),
                ],
              ),
      ),
    );
  }

  @override
  void dispose() {
    super.dispose();
  }

  Future<void> _scryfallService(String cardName) async {
    //costruisco l'url per la richiesta parametrizzando il nome
    //il tag fuzzy permette ricerca approssimata gestendo eventuali typo dell'ocr
    final uri = Uri.https('api.scryfall.com', '/cards/named', {
      'fuzzy': cardName,
    });

    //TEST
    //print(uri);

    final response = await http.get(
      uri,
      headers: {
        //richiesto da api, indica che voglio risposta json
        'Accept': 'application/json',
        //richiesto da api, identifica il mio programma al server
        'User-Agent': 'MTGCardScanner/1.0',
      },
    );

    //TEST
    /*print('Status: ${response.statusCode}');
    print('Body: ${response.body}');*/

    //controllo sullo stato della risposta
    //200 -> richiesta riuscita
    if (response.statusCode == 200) {
      final json = jsonDecode(response.body);
      final resultCard = MTGCard.fromJson(json);

      //controllo che la pagina esista ancora nell'albero dei widget
      if (!mounted) return;

      setState(() {
        identifiedCard = resultCard;
      });
    } else {
      debugPrint('Errore Scryfall: ${response.statusCode}');
    }
  }

  void _saveCard(MTGCard inputCard) async {
    //converto MTGcard(modello app) in Cards(modello db), CardsCompanion generato da drift
    final card = CardsCompanion(
      scryfallId: Value(inputCard.scryfallId),
      name: Value(inputCard.name),
      manaCost: Value(inputCard.manaCost),
      typeLine: Value(inputCard.typeLine),
      imageUrl: Value(inputCard.imageUrl),
      setCode: Value(inputCard.setCode),
      setName: Value(inputCard.setName),
      quantity: const Value(1),
    );
    try {
      await widget.database.cardDao.addOrIncrease(card);

      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Card added to collection')));
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        //serve per aggangiare scaffold giusto
        const SnackBar(
          content: Text('An error occoured while saving the card'),
        ),
      );
    }
  }
}
