// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'jokes_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

JokesDto _$JokesDtoFromJson(Map<String, dynamic> json) => JokesDto(
  data: (json['data'] as List<dynamic>?)
      ?.map((e) => JokeDataDto.fromJson(e as Map<String, dynamic>))
      .toList(),
);

JokeDataDto _$JokeDataDtoFromJson(Map<String, dynamic> json) => JokeDataDto(
  id: (json['id'] as num?)?.toInt(),
  setup: json['setup'] as String?,
  punchline: json['punchline'] as String?,
);
