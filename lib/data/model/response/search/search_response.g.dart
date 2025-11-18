// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'search_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SearchResponse _$SearchResponseFromJson(Map<String, dynamic> json) =>
    SearchResponse(
      json['VIDEO_STREAMING_APP'] == null
          ? null
          : SearchVideoResponse.fromJson(
              json['VIDEO_STREAMING_APP'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SearchResponseToJson(SearchResponse instance) =>
    <String, dynamic>{
      'VIDEO_STREAMING_APP': instance.dataSearch,
    };
