part of 'characters_cubit.dart';

@immutable
sealed class CharactersState {}

final class CharactersInitial extends CharactersState {}

class CharactersLoaded extends CharactersState {
  final List<CharactersModel> characters;
  CharactersLoaded(this.characters);
}

class EpisodeLoaded extends CharactersState {
  final List<EpisodesModel> episodes;
  EpisodeLoaded(this.episodes);
}
