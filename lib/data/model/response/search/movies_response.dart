import 'package:json_annotation/json_annotation.dart';
part 'movies_response.g.dart';

@JsonSerializable()
class MoviesResponse {
  @JsonKey(name: "movie_id")
  int? movieId;
  @JsonKey(name: "movie_title")
  String? movieTitle;
  @JsonKey(name: "movie_poster")
  String? moviePoster;
  @JsonKey(name: "movie_access")
  String? movieAccess;

  MoviesResponse(
      {this.movieId, this.movieTitle, this.moviePoster, this.movieAccess});

  factory MoviesResponse.fromJson(Map<String, dynamic> json) =>
      _$MoviesResponseFromJson(json);
}
