import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_offline/flutter_offline.dart';
import 'package:rick_and_morty/business_logic/cubit/characters_cubit.dart';
import 'package:rick_and_morty/constants/my_colors.dart';
import 'package:rick_and_morty/data/models/characters_model.dart';
import 'package:rick_and_morty/presentation/widgets/appbar.dart';
import 'package:rick_and_morty/presentation/widgets/character_card.dart';

class CharactersScreen extends StatefulWidget {
  const CharactersScreen({super.key});

  @override
  State<CharactersScreen> createState() => _CharactersScreenState();
}

class _CharactersScreenState extends State<CharactersScreen> {
  late List<CharactersModel> allCharacters;
  late List<CharactersModel> searchedForCharactersList;
  bool isSearching = false;
  TextEditingController searchFieldController = TextEditingController();
  @override
  void initState() {
    super.initState();
    context.read<CharactersCubit>().getCharacters();
  }

  Widget buildAppbarTextField() {
    return TextField(
      controller: searchFieldController,
      cursorColor: MyColors.myGrey,
      decoration: InputDecoration(
        border: InputBorder.none,
        hintText: 'Find a character ... ',
        hintStyle: TextStyle(color: MyColors.myGrey),
      ),
      style: TextStyle(color: MyColors.myGrey, fontSize: 12),
      onChanged: (searchedCharacter) {
        addSearchedForItemsToSearchedList(searchedCharacter);
        setState(() {});
      },
    );
  }

  void addSearchedForItemsToSearchedList(String searchedCharacter) {
    searchedForCharactersList = allCharacters
        .where(
          (character) =>
              character.name.toLowerCase().startsWith(searchedCharacter),
        )
        .toList();
  }

  List<Widget> buildAppbarActions() {
    if (isSearching) {
      return [
        IconButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          icon: Icon(Icons.clear),
          color: MyColors.myGrey,
        ),
      ];
    } else {
      return [
        IconButton(
          onPressed: startSearch,
          icon: Icon(Icons.search),
          color: MyColors.myGrey,
        ),
      ];
    }
  }

  void startSearch() {
    ModalRoute.of(
      context,
    )!.addLocalHistoryEntry(LocalHistoryEntry(onRemove: stopSearch));
    setState(() {
      isSearching = true;
    });
  }

  void stopSearch() {
    clearSearch();
    setState(() {
      isSearching = false;
    });
  }

  void clearSearch() {
    setState(() {
      searchFieldController.clear();
    });
  }

  Widget buildBlockWidget() {
    return BlocBuilder<CharactersCubit, CharactersState>(
      builder: (context, state) {
        if (state is CharactersLoaded) {
          allCharacters = (state).characters;
          return buildLoadedListWidget();
        } else {
          return Center(
            child: CircularProgressIndicator(color: MyColors.myYellow),
          );
        }
      },
    );
  }

  Widget buildLoadedListWidget() {
    return SingleChildScrollView(
      child: Container(color: MyColors.myGrey, child: buildCharactersList()),
    );
  }

  Widget buildCharactersList() {
    return GridView.builder(
      itemCount: searchFieldController.text.isEmpty
          ? allCharacters.length
          : searchedForCharactersList.length,
      shrinkWrap: true,
      padding: EdgeInsets.only(left: 10, right: 10),
      physics: ClampingScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 3,
        mainAxisSpacing: 0,
        childAspectRatio: 0.6,
      ),
      itemBuilder: (context, index) {
        return CharacterCard(
          character: searchFieldController.text.isEmpty
              ? allCharacters[index]
              : searchedForCharactersList[index],
        );
      },
    );
  }

  Widget buildNoInternetPage() {
    return Container(
      color: Colors.white,
      child: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Can't connect.. Check internet",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Image(image: AssetImage('assets/images/no_internet.png')),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MyColors.myGrey,
      appBar: AppBar(
        backgroundColor: MyColors.myYellow,
        leading: isSearching ? BackButton(color: MyColors.myGrey) : Container(),
        title: isSearching ? buildAppbarTextField() : buildAppbarTitle(),
        actions: buildAppbarActions(),
      ),
      body: OfflineBuilder(
        child: buildBlockWidget(),
        connectivityBuilder:
            (
              BuildContext context,
              List<ConnectivityResult> connectivity,
              Widget child,
            ) {
              final bool connected = !connectivity.contains(
                ConnectivityResult.none,
              );

              if (connected) {
                return child;
              } else {
                return buildNoInternetPage();
              }
            },
      ),
    );
  }
}
