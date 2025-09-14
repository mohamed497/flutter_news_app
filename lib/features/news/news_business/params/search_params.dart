import 'package:json_annotation/json_annotation.dart';

part 'search_params.g.dart';

@JsonSerializable(includeIfNull: false)
class SearchParams {
  @JsonKey(name: "q")
  final String? query;
  final String? inTitle;
  final String? from;
  final String? to;
  final String? domains;
  final String? excludeDomains;
  final String? language;

  const SearchParams({
    this.query,
    this.inTitle,
    this.from,
    this.to,
    this.domains,
    this.excludeDomains,
    this.language,
  });

  Map<String, dynamic> toQueryMap() => _$SearchParamsToJson(this);
}
