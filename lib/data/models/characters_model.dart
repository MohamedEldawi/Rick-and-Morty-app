import 'origin_model.dart';
import 'location_model.dart';

class CharactersModel {
  late int id;
  late String name;
  late String status;
  late String gender;
  late String species;
  late String image;
  late LocationModel location;
  late OriginModel origin;
  late List<dynamic> episode;
  CharactersModel.fromJson(Map<String, dynamic> json) {
    id = json["id"];
    name = json["name"];
    status = json["status"];
    gender = json["gender"];
    species = json["species"];
    image = json["image"];
    location = LocationModel.fromJson(json['location']);
    origin = OriginModel.fromJson(json["origin"]);
    episode = json["episode"];
  }
}
