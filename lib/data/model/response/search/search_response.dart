import 'package:json_annotation/json_annotation.dart';
import 'package:flutter_base/data/model/response/search/search_video_response.dart';
part 'search_response.g.dart';

@JsonSerializable()
class SearchResponse {
  @JsonKey(name: "VIDEO_STREAMING_APP")
  SearchVideoResponse? dataSearch;
  SearchResponse(this.dataSearch);
  factory SearchResponse.fromJson(Map<String, dynamic> json) =>
      _$SearchResponseFromJson(json);
}
