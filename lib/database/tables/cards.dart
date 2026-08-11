import 'package:drift/drift.dart';

class Cards extends Table {
  IntColumn get id => integer().autoIncrement()();

  TextColumn get scryfallId => text().unique()();

  TextColumn get name => text()();

  TextColumn get manaCost => text().nullable()();

  TextColumn get typeLine => text().nullable()();

  TextColumn get imageUrl => text().nullable()();

  TextColumn get setCode => text()();

  TextColumn get setName => text().nullable()();

  IntColumn get quantity => integer().withDefault(const Constant(1))();
}
