class EpisodesModel {
  late String episodeName;
  late String episode;

  EpisodesModel.fromJson(Map<String, dynamic> json) {
    episode = json['episode'];
    episodeName = json['name'];
  }
}
