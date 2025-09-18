class VenueOwnerModel {
  String? imageUrl;
  String? name;
  String? gender;
  DateTime? dateOfBirth;
  String? city;
  List<String> cnicImages;

  VenueOwnerModel({
    this.imageUrl,
    this.name,
    this.gender,
    this.dateOfBirth,
    this.city,
    this.cnicImages = const [],
  });
}
