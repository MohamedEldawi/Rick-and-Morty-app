import 'package:dio/dio.dart';
import 'package:rick_and_morty/constants/strings.dart';

class CharactersApi {
  late Dio dio;
  BaseOptions options = BaseOptions(
    baseUrl: baseUrl,
    receiveDataWhenStatusError: true,
    connectTimeout: Duration(seconds: 20),
    receiveTimeout: Duration(seconds: 20),
  );
  Future<Map<String, dynamic>> getCharacters() async {
    dio = Dio(options);
    try {
      Response response = await dio.get('character');
      print(response.data);
      return response.data;
    } catch (error) {
      print("Error: ${error.toString()}");
      return {};
    }
  }

  Future<List<dynamic>> getCharacterEpisodes(String characterName) async {
    dio = Dio(options);
    try {
      Response response = await dio.get(
        'episode',
        queryParameters: {"name": characterName},
      );
      print(response.data);
      return response.data['results'];
    } on DioException catch (e) {
      print("STATUS CODE: ${e.response?.statusCode}");
      print("FINAL URL: ${e.requestOptions.uri}");
      print("RESPONSE DATA: ${e.response?.data}");
      return [];
    }
  }
}
