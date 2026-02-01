import 'package:rick_and_morty/data/api/character_web_service.dart';
import 'package:rick_and_morty/data/models/characters_model.dart';
import 'package:rick_and_morty/data/models/charcter_response_model.dart';
import 'package:rick_and_morty/data/models/episodes_model.dart';

class CharactersRepository {
  final CharactersApi charactersApi;
  CharactersRepository(this.charactersApi);
  Future<List<CharactersModel>> getCharacters() async {
    final json = await charactersApi.getCharacters();
    return CharcterResponseModel.fromJson(json).results;
  }

  Future<List<EpisodesModel>> getCharactersEpisodes(
    String characterName,
  ) async {
    final json = await charactersApi.getCharacterEpisodes(characterName);
    return json.map((episode) => EpisodesModel.fromJson(episode)).toList();
  }
}
