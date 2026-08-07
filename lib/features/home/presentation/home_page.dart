import 'package:flutter/material.dart';
import 'package:mtg_card_scanner/features/collection/domain/collection_page.dart';
import 'package:mtg_card_scanner/features/scanner/presentation/scanner_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("MTG SCANNER")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              child: Text("Scan a card"),
              onPressed: () => {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (context) => const ScannerPage()),
                ),
              },
            ),
            ElevatedButton(
              child: Text("View collection"),
              onPressed: () => {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => const CollectionPage(),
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
