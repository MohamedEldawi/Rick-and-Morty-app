import 'package:flutter/material.dart';
import 'package:rick_and_morty/constants/my_colors.dart';
import 'package:rick_and_morty/constants/strings.dart';
import 'package:rick_and_morty/data/models/characters_model.dart';

class CharacterCard extends StatelessWidget {
  final CharactersModel character;
  const CharacterCard({super.key, required this.character});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(5),
      padding: EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: MyColors.myWhite,
        borderRadius: BorderRadius.circular(8),
      ),
      child: InkWell(
        onTap: () {
          Navigator.pushNamed(context, detailsScreen, arguments: character);
        },
        child: Hero(
          tag: character.id,
          child: GridTile(
            footer: Container(
              height: 35,
              padding: EdgeInsets.symmetric(vertical: 3, horizontal: 15),
              color: Colors.black54,
              alignment: Alignment.center,
              child: Text(
                character.name,
                style: TextStyle(
                  color: MyColors.myWhite,
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                  height: 1.3,
                ),
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
              ),
            ),
            child: Container(
              color: MyColors.myGrey,
              child: character.image.isNotEmpty
                  ? FadeInImage(
                      placeholder: AssetImage('assets/images/loading.gif'),
                      image: NetworkImage(character.image),
                      fit: BoxFit.cover,
                    )
                  : Image(
                      image: AssetImage('assets/images/empty.jpg'),
                      fit: BoxFit.cover,
                    ),
            ),
          ),
        ),
      ),
    );
  }
}
