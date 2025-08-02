import 'package:collection/collection.dart';

import 'paging.dart';
import 'parameters.dart';
import 'matches_response.dart';

class Matches {
  String? matchesGet;
  Parameters? parameters;
  List<dynamic>? errors;
  num? results;
  Paging? paging;
  List<MatchesResponse>? matchesResponse;

  Matches({
    this.matchesGet,
    this.parameters,
    this.errors,
    this.results,
    this.paging,
    this.matchesResponse,
  });

  factory Matches.fromJson(Map<String, dynamic> json) => Matches(
    matchesGet: json['get']?.toString(),
    parameters:
        json['parameters'] == null
            ? null
            : Parameters.fromJson(
              Map<String, dynamic>.from(json['parameters']),
            ),
    errors: List<dynamic>.from(json['errors'] ?? []),
    results: num.tryParse(json['results'].toString()),
    paging:
        json['paging'] == null
            ? null
            : Paging.fromJson(Map<String, dynamic>.from(json['paging'])),
    matchesResponse:
        (json['response'] as List<dynamic>?)
            ?.map((e) => MatchesResponse.fromJson(Map<String, dynamic>.from(e)))
            .toList(),
  );

  Map<String, dynamic> toJson() => {
    if (matchesGet != null) 'get': matchesGet,
    if (parameters != null) 'parameters': parameters?.toJson(),
    if (errors != null) 'errors': errors,
    if (results != null) 'results': results,
    if (paging != null) 'paging': paging?.toJson(),
    if (matchesResponse != null) 'response': matchesResponse?.map((e) => e.toJson()).toList(),
  };

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    if (other is! Matches) return false;
    final mapEquals = const DeepCollectionEquality().equals;
    return mapEquals(other.toJson(), toJson());
  }

  @override
  int get hashCode =>
      matchesGet.hashCode ^
      parameters.hashCode ^
      errors.hashCode ^
      results.hashCode ^
      paging.hashCode ^
      matchesResponse.hashCode;
}
