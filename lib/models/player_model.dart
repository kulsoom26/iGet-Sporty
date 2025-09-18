class PlayerModel {
  String? imageUrl;
  String? name;
  String? gender;
  DateTime? dateOfBirth;
  String? city;
  List<String> interestedSports;
  List<String> cnicImages;

  PlayerModel({
    this.imageUrl,
    this.name,
    this.gender,
    this.dateOfBirth,
    this.city,
    this.interestedSports = const [],
    this.cnicImages = const [],
  });
}
