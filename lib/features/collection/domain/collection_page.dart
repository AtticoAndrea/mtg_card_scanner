import 'package:flutter/material.dart';
import 'package:mtg_card_scanner/database/app_database.dart' as db;

//state contiene future con le carte
class CollectionPage extends StatefulWidget {
  const CollectionPage({super.key, required this.database});

  final db.AppDatabase database;

  @override
  State<CollectionPage> createState() => _CollectionPageState();
}

class _CollectionPageState extends State<CollectionPage> {
  late Future<List<db.Card>> cards;

  @override
  void initState() {
    super.initState();
    cards = widget.database.cardDao.getAllCards();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Collection')),
      body: FutureBuilder<List<db.Card>>(
        future: cards,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text('Errore ${snapshot.error}'));
          }

          final cards =
              snapshot.data ?? []; //prendi il future, se null usa lista vuota

          if (cards.isEmpty) {
            return const Center(child: Text('Collection is empty'));
          }

          return ListView.builder(
            itemCount: cards.length, //quanti elementi contiene la lista
            itemBuilder: (context, index) {
              final card = cards[index];

              return ListTile(
                leading: card.imageUrl != null
                    ? Image.network(
                        card.imageUrl!,
                        width: 50,
                        fit: BoxFit.contain,
                      )
                    : const Icon(Icons.image_not_supported),
                title: Text(card.name),
                subtitle: Text('Quantity: ${card.quantity}'),
              );
            },
          );
        },
      ),
    );
  }
}
