import 'package:rick_and_morty/data/models/characters_model.dart';

class CharcterResponseModel {
  late List<CharactersModel> results;
  CharcterResponseModel.fromJson(Map<String, dynamic> json) {
    results = (json['results'] as List)
        .map((result) => CharactersModel.fromJson(result))
        .toList();
  }
}
