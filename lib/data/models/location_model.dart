class LocationModel {
  late String locationName;
  late String locationUrl;
  LocationModel.fromJson(Map<String, dynamic> json) {
    locationName = json['name'];
    locationUrl = json['url'];
  }
}
