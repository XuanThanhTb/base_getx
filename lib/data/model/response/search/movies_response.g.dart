// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'movies_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MoviesResponse _$MoviesResponseFromJson(Map<String, dynamic> json) =>
    MoviesResponse(
      movieId: json['movie_id'] as int?,
      movieTitle: json['movie_title'] as String?,
      moviePoster: json['movie_poster'] as String?,
      movieAccess: json['movie_access'] as String?,
    );

Map<String, dynamic> _$MoviesResponseToJson(MoviesResponse instance) =>
    <String, dynamic>{
      'movie_id': instance.movieId,
      'movie_title': instance.movieTitle,
      'movie_poster': instance.moviePoster,
      'movie_access': instance.movieAccess,
    };
