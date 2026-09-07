import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:drift/native.dart';
//import tabella del db
import 'tables/cards.dart';
//import data access object che contiene le operazioni che si possono fare sulla tabella
import 'daos/card_dao.dart';
/*file generato automaticamente con la build per trasformare definizioni Dart in db*/
part 'app_database.g.dart';

@DriftDatabase(tables: [Cards], daos: [CardDao])
class AppDatabase extends _$AppDatabase {
  //_$AppDatabase generato da drift
  //costruttore normale, db nella memoria dell'app
  AppDatabase() : super(driftDatabase(name: 'mtg_collection'));
  //costruttore db di test nella RAM
  AppDatabase.test() : super(NativeDatabase.memory());

  @override
  int get schemaVersion => 1;
}
