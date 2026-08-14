import 'package:flutter_test/flutter_test.dart';
import 'package:mtg_card_scanner/features/scanner/data/mtgcard.dart';

void main() {
  test('MTGCard.fromJson converts Scryfall JSON correctly', () {
    final json = {
      'name': 'Lightning Bolt',
      'id': '12345',
      'mana_cost': '{R}',
      'type_line': 'Instant',
      'oracle_text': 'Lightning Bolt deals 3 damage to any target.',
      'image_uris': {'normal': 'https://example.com/lightning-bolt.jpg'},
      'set_name': 'Magic 2010',
      'set': 'abc',
      'collector_number': '146',
    };

    final card = MTGCard.fromJson(json);

    expect(card.name, 'Lightning Bolt');
    expect(card.scryfallId, '12345');
    expect(card.manaCost, '{R}');
    expect(card.typeLine, 'Instant');
    expect(card.oracleText, 'Lightning Bolt deals 3 damage to any target.');
    expect(card.imageUrl, 'https://example.com/lightning-bolt.jpg');
    expect(card.setName, 'Magic 2010');
    expect(card.setCode, 'abc');
    expect(card.collectorNumber, '146');
  });
}
