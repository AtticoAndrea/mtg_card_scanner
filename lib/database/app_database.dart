import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:drift/native.dart';
import 'tables/cards.dart';
import 'daos/card_dao.dart';
part 'app_database.g.dart';

@DriftDatabase(tables: [Cards], daos: [CardDao])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(driftDatabase(name: 'mtg_collection'));

  AppDatabase.test() : super(NativeDatabase.memory());

  @override
  int get schemaVersion => 1;
}
