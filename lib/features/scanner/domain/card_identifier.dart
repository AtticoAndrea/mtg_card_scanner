import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:mtg_card_scanner/features/scanner/data/mtgcard.dart';

class CardIdentifier extends StatefulWidget {
  const CardIdentifier({super.key, required this.inputText});

  final String inputText;

  @override
  State<CardIdentifier> createState() => _CardIdentifierState();
}

class _CardIdentifierState extends State<CardIdentifier> {
  late final String cardName;
  MTGCard? identifiedCard;

  @override
  void initState() {
    super.initState();
    cardName = widget.inputText.split('\n')[0];
    //TEST
    print(cardName);
    _scryfallService(cardName);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: identifiedCard == null
            ? const CircularProgressIndicator()
            : Image.network(identifiedCard!.imageUrl!),
      ),
    );
  }

  @override
  void dispose() {
    super.dispose();
  }

  Future<void> _scryfallService(String cardName) async {
    final uri = Uri.https('api.scryfall.com', '/cards/named', {
      'fuzzy': cardName,
    });

    //TEST
    //print(uri);

    final response = await http.get(
      uri,
      headers: {
        'Accept': 'apllication/json',
        'User-Agent': 'MTGCardScanner/1.0',
      },
    );

    //TEST
    /*print('Status: ${response.statusCode}');
    print('Body: ${response.body}');*/

    if (response.statusCode == 200) {
      final json = jsonDecode(response.body);
      final resultCard = MTGCard.fromJson(json);
      if (!mounted) return;

      setState(() {
        identifiedCard = resultCard;
      });
    } else {
      print('Errore Scryfall: ${response.statusCode}');
    }
  }
}
