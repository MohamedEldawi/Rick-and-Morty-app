import 'dart:math';
import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rick_and_morty/business_logic/cubit/characters_cubit.dart';
import 'package:rick_and_morty/constants/my_colors.dart';
import 'package:rick_and_morty/data/models/characters_model.dart';
import 'package:rick_and_morty/data/models/episodes_model.dart';

class CharactersDetailsScreen extends StatelessWidget {
  final CharactersModel character;
  const CharactersDetailsScreen({super.key, required this.character});
  Widget buildSliverAppbar() {
    return SliverAppBar(
      backgroundColor: MyColors.myGrey,
      expandedHeight: 600,
      pinned: true,
      stretch: true,
      flexibleSpace: FlexibleSpaceBar(
        background: Hero(
          tag: character.id,
          child: Image(image: NetworkImage(character.image), fit: BoxFit.cover),
        ),
        title: Text(
          character.name,
          style: TextStyle(
            color: MyColors.myWhite,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget buildCharacterInfo(String title, String value) {
    return RichText(
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      text: TextSpan(
        children: [
          TextSpan(
            text: title,
            style: TextStyle(
              color: MyColors.myWhite,
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
          TextSpan(
            text: value,
            style: TextStyle(color: MyColors.myWhite, fontSize: 16),
          ),
        ],
      ),
    );
  }

  Widget buildDivider(double endIndent) {
    return Divider(
      color: MyColors.myYellow,
      endIndent: endIndent,
      height: 30,
      thickness: 2,
    );
  }

  Widget checksIfEpisodesAreLoaded(dynamic state) {
    if (state is EpisodeLoaded) {
      return displayEpisodeNameOrEmptySpace(state);
    } else {
      return showProgressIndicator();
    }
  }

  Widget displayEpisodeNameOrEmptySpace(dynamic state) {
    final List<EpisodesModel> episodes = (state).episodes;
    if (episodes.isNotEmpty) {
      int randomEpisodeIndex = Random().nextInt(episodes.length);
      return Center(
        child: DefaultTextStyle(
          textAlign: TextAlign.center,
          style: TextStyle(
            color: MyColors.myWhite,
            fontSize: 20,
            fontWeight: FontWeight.bold,
            shadows: [
              Shadow(
                blurRadius: 7.0,
                color: MyColors.myWhite,
                offset: Offset(0, 0),
              ),
            ],
          ),
          child: AnimatedTextKit(
            repeatForever: true,
            animatedTexts: [
              FlickerAnimatedText(episodes[randomEpisodeIndex].episodeName),
            ],
          ),
        ),
      );
    } else {
      return Container();
    }
  }

  Widget showProgressIndicator() {
    return Center(child: CircularProgressIndicator(color: MyColors.myYellow));
  }

  @override
  Widget build(BuildContext context) {
    context.read<CharactersCubit>().getCharactersEpisodes(
      character.name.split(" ")[0],
    );
    return Scaffold(
      backgroundColor: MyColors.myGrey,
      body: CustomScrollView(
        physics: BouncingScrollPhysics(),
        slivers: [
          buildSliverAppbar(),
          SliverList(
            delegate: SliverChildListDelegate([
              Container(
                margin: EdgeInsets.fromLTRB(14, 14, 14, 0),
                padding: EdgeInsets.all(8),
                color: MyColors.myGrey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    buildCharacterInfo("Species: ", character.species),
                    buildDivider(275),
                    buildCharacterInfo("Status: ", character.status),
                    buildDivider(280),
                    buildCharacterInfo("Gender: ", character.gender),
                    buildDivider(280),
                    buildCharacterInfo("Origin: ", character.origin.planetName),
                    buildDivider(280),
                    buildCharacterInfo(
                      "Location: ",
                      character.location.locationName,
                    ),
                    buildDivider(260),
                    SizedBox(height: 20),
                    BlocBuilder<CharactersCubit, CharactersState>(
                      builder: (context, state) {
                        return checksIfEpisodesAreLoaded(state);
                      },
                    ),
                  ],
                ),
              ),

              SizedBox(height: 500),
            ]),
          ),
        ],
      ),
    );
  }
}
