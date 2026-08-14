import 'package:flutter/material.dart';
import 'package:mtg_card_scanner/database/app_database.dart';
import 'package:mtg_card_scanner/features/collection/domain/collection_page.dart';
import 'package:mtg_card_scanner/features/scanner/presentation/scanner_page.dart';

class HomePage extends StatelessWidget {
  final AppDatabase database;

  const HomePage({super.key, required this.database});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("MTG SCANNER")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              child: const Text("Scan a card"),
              onPressed: () => {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => ScannerPage(database: database),
                  ),
                ),
              },
            ),
            ElevatedButton(
              child: const Text("View collection"),
              onPressed: () => {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => CollectionPage(database: database),
                  ),
                ),
              },
            ),
          ],
        ),
      ),
    );
  }
}
