// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sports_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SportsResponse _$SportsResponseFromJson(Map<String, dynamic> json) =>
    SportsResponse(
      sportId: json['sport_id'] as int?,
      sportTitle: json['sport_title'] as String?,
      sportImage: json['sport_image'] as String?,
      sportAccess: json['sport_access'] as String?,
    );

Map<String, dynamic> _$SportsResponseToJson(SportsResponse instance) =>
    <String, dynamic>{
      'sport_id': instance.sportId,
      'sport_title': instance.sportTitle,
      'sport_image': instance.sportImage,
      'sport_access': instance.sportAccess,
    };
