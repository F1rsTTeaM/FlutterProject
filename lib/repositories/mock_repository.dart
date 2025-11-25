import 'package:flutter/material.dart';
import 'package:flutter_project/repositories/api_interface.dart';

import '../domain/models/card.dart';

class MockRepository extends ApiInterface {
  @override
  Future<List<CardData>?> loadData() async {
    return [
      CardData(
        text: "Huh",
        description: "description",
        id: "1",
      ),
      CardData(
        text: "Yuppy",
        description: "123",
        id: "2",
      ),
      CardData(
        text: "Good morning",
        description: "Vietnam",
        id: "3",
      ),
      CardData(
        text: "Сколько?",
        description: "Не мало",
        id: "4",
      ),
      CardData(
        text: "Бу",
        description: "Бежит за бегающим гвоздем",
        id: "5",
      ),
      CardData(
        text: "Кепарик",
        description: "Бегающий гвоздь",
        id: "6",
      ),
    ];
  }
}