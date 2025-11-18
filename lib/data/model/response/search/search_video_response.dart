import 'package:json_annotation/json_annotation.dart';
import 'package:flutter_base/data/model/response/search/movies_response.dart';
import 'package:flutter_base/data/model/response/search/sports_response.dart';
part 'search_video_response.g.dart';

@JsonSerializable()
class SearchVideoResponse {
  List<MoviesResponse>? movies;
  List<SportsResponse>? sports;

  SearchVideoResponse({
    this.movies,
    this.sports,
  });
  factory SearchVideoResponse.fromJson(Map<String, dynamic> json) =>
      _$SearchVideoResponseFromJson(json);
}
