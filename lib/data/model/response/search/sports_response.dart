import 'package:json_annotation/json_annotation.dart';

part 'sports_response.g.dart';

@JsonSerializable()
class SportsResponse {
  @JsonKey(name: "sport_id")
  int? sportId;
  @JsonKey(name: "sport_title")
  String? sportTitle;
  @JsonKey(name: "sport_image")
  String? sportImage;
  @JsonKey(name: "sport_access")
  String? sportAccess;

  SportsResponse(
      {this.sportId, this.sportTitle, this.sportImage, this.sportAccess});

  factory SportsResponse.fromJson(Map<String, dynamic> json) =>
      _$SportsResponseFromJson(json);
}
