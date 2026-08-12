import 'package:drift/drift.dart';
import 'package:mtg_card_scanner/database/app_database.dart';
import 'package:mtg_card_scanner/database/tables/cards.dart';

part 'card_dao.g.dart';

@DriftAccessor(tables: [Cards])
class CardDao extends DatabaseAccessor<AppDatabase> with _$CardDaoMixin {
  CardDao(AppDatabase db) : super(db);

  Future<void> addCard(CardsCompanion card) async {
    await into(cards).insert(card);
  }

  Future<List<Card>> getAllCards() {
    return select(cards).get();
  }

  Future<Card?> getCardByScryfallId(String scryfallId) {
    return (select(
      cards,
    )..where((card) => card.scryfallId.equals(scryfallId))).getSingleOrNull();
  }

  Future<void> increaseQuantity(Card card) async {
    await (update(cards)..where((c) => c.id.equals(card.id))).write(
      CardsCompanion(quantity: Value(card.quantity + 1)),
    );
  }

  Future<void> addOrIncrease(CardsCompanion card) async {
    final existingCard = await getCardByScryfallId(card.scryfallId.value);

    existingCard == null
        ? await addCard(card)
        : await increaseQuantity(existingCard);
  }
}
