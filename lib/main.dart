import 'package:flutter/material.dart';
import 'package:mtg_card_scanner/features/home/presentation/home_page.dart';
import 'package:mtg_card_scanner/database/app_database.dart';

void main() {
  final database = AppDatabase();
  runApp(MaterialApp(home: HomePage(database: database)));
}
