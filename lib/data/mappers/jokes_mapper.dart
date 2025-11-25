import 'package:flutter/material.dart';
import 'package:flutter_project/data/dtos/jokes_dto.dart';
import 'package:flutter_project/domain/models/card.dart';

extension JokeDataDtoToModel on JokeDataDto {
  CardData toDomain() => CardData(
    text: setup ?? 'No joke available',
    description: punchline ?? 'No punchline available',
    id: id?.toString() ?? '0',
  );
}