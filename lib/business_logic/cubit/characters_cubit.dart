import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rick_and_morty/data/models/characters_model.dart';
import 'package:rick_and_morty/data/models/episodes_model.dart';
import 'package:rick_and_morty/data/repository/characters_repository.dart';
part 'characters_state.dart';

class CharactersCubit extends Cubit<CharactersState> {
  final CharactersRepository charactersRepository;
  CharactersCubit(this.charactersRepository) : super(CharactersInitial());
  Future<void> getCharacters() async {
    List<CharactersModel> characters = await charactersRepository
        .getCharacters();
    emit(CharactersLoaded(characters));
  }

  Future<void> getCharactersEpisodes(String chracterName) async {
    List<EpisodesModel> episodes = await charactersRepository
        .getCharactersEpisodes(chracterName);
    emit(EpisodeLoaded(episodes));
  }
}
