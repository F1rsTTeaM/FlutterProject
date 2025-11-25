import 'package:json_annotation/json_annotation.dart';

part 'jokes_dto.g.dart';

@JsonSerializable(createToJson: false)
class JokesDto {
  final List<JokeDataDto>? data;

  const JokesDto({this.data});

  factory JokesDto.fromJson(Map<String, dynamic> json) => _$JokesDtoFromJson(json);
}

@JsonSerializable(createToJson: false)
class JokeDataDto {
  final int? id;
  final String? setup;
  final String? punchline;

  const JokeDataDto({this.id, this.setup, this.punchline});

  factory JokeDataDto.fromJson(Map<String, dynamic> json) => _$JokeDataDtoFromJson(json);
}