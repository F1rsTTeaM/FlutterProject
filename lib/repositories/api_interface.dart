import 'package:flutter_project/domain/models/card.dart';

abstract class ApiInterface {
  Future<List<CardData>?> loadData();
}