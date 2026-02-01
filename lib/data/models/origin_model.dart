class OriginModel {
  late String planetName;
  late String planetUrl;
  OriginModel.fromJson(Map<String, dynamic> json) {
    planetName = json['name'];
    planetUrl = json['url'];
  }
}
