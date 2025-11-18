// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'search_video_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SearchVideoResponse _$SearchVideoResponseFromJson(Map<String, dynamic> json) =>
    SearchVideoResponse(
      movies: (json['movies'] as List<dynamic>?)
          ?.map((e) => MoviesResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
      sports: (json['sports'] as List<dynamic>?)
          ?.map((e) => SportsResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$SearchVideoResponseToJson(
        SearchVideoResponse instance) =>
    <String, dynamic>{
      'movies': instance.movies,
      'sports': instance.sports,
    };
