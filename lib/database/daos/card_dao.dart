import 'package:drift/drift.dart';
import 'package:mtg_card_scanner/database/app_database.dart';
import 'package:mtg_card_scanner/database/tables/cards.dart';
//file genrato automaticamente con la build per collegare tabella dao e db
part 'card_dao.g.dart';

//applico mixin per dare accesso a cards
@DriftAccessor(tables: [Cards])
class CardDao extends DatabaseAccessor<AppDatabase> with _$CardDaoMixin {
  CardDao(super.db);

  Future<void> addCard(CardsCompanion card) async {
    await into(cards).insert(card);
  }

  Future<List<Card>> getAllCards() {
    return select(cards).get();
  }

  Future<Card?> getCardByScryfallId(String scryfallId) {
    return (select(cards)..where((card) => card.scryfallId.equals(scryfallId)))
        .getSingleOrNull(); //scryfallid chiave
  }

  //aumenta di 1 carta gia presente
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
