import 'package:dio/dio.dart';
import 'package:flutter_project/data/dtos/jokes_dto.dart';
import 'package:flutter_project/data/mappers/jokes_mapper.dart';
import 'package:flutter_project/domain/models/card.dart';
import 'package:flutter_project/repositories/api_interface.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

class JokeRepository extends ApiInterface {
  static final Dio _dio = Dio()
    ..interceptors.add(PrettyDioLogger(requestHeader: true, requestBody: true));

  static const String _baseUrl = 'https://official-joke-api.appspot.com';

  @override
  Future<List<CardData>?> loadData() async {
    try {
      const String url = '$_baseUrl/jokes/programming/ten';

      final Response response = await _dio.get(url);

      final List<dynamic> responseData = response.data as List<dynamic>;

      final List<CardData> data = responseData.map((item) {
        final jokeDto = JokeDataDto.fromJson(item as Map<String, dynamic>);
        return jokeDto.toDomain();
      }).toList();

      return data;
    } on DioException catch (e) {
      print('Dio error: $e');
      return null;
    } catch (e) {
      print('Error: $e');
      return null;
    }
  }
}