// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'search_params.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SearchParams _$SearchParamsFromJson(Map<String, dynamic> json) => SearchParams(
      query: json['q'] as String?,
      inTitle: json['inTitle'] as String?,
      from: json['from'] as String?,
      to: json['to'] as String?,
      domains: json['domains'] as String?,
      excludeDomains: json['excludeDomains'] as String?,
      language: json['language'] as String?,
    );

Map<String, dynamic> _$SearchParamsToJson(SearchParams instance) =>
    <String, dynamic>{
      if (instance.query case final value?) 'q': value,
      if (instance.inTitle case final value?) 'inTitle': value,
      if (instance.from case final value?) 'from': value,
      if (instance.to case final value?) 'to': value,
      if (instance.domains case final value?) 'domains': value,
      if (instance.excludeDomains case final value?) 'excludeDomains': value,
      if (instance.language case final value?) 'language': value,
    };
