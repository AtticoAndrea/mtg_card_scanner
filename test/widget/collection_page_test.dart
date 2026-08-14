import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:mtg_card_scanner/database/app_database.dart';
import 'package:mtg_card_scanner/features/collection/domain/collection_page.dart';

void main() {
  late AppDatabase database;

  setUp(() {
    database = AppDatabase.test();
  });

  tearDown(() async {
    await database.close();
  });

  testWidgets('shows empty collection message when there are no cards', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(home: CollectionPage(database: database)),
    );

    // Aspetta che il FutureBuilder completi la lettura dal database.
    await tester.pumpAndSettle();

    expect(find.text('Collection is empty'), findsOneWidget);
  });
}
