// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_filters_result.dart';

/// Result data returned by getFilters.
class const GetFiltersInvokeResult({
  /// A case-insensitive string to find in the description.
  final String? description,

  /// A case-insensitive string to find in the expression.
  final String? expression,

  /// The unique identifier of the filter.
  final String? id,

  /// Max items to fetch, default: 1000
  final int? maxItems,

  /// When true, indicates that the filter is currently paused.
  final bool? paused,

  /// The filter ref (a short reference tag) to search for. Must be an exact match.
  final String? ref,

  /// The items returned by the data source
  final List<GetFiltersResult>? results,

  /// Defines an identifier.
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'expression': ?expression,
      'id': ?id,
      'maxItems': ?maxItems,
      'paused': ?paused,
      'ref': ?ref,
      'results': ?switch (results) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetFiltersResult, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      expression: pulumi.decodeOptional(map['expression'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      maxItems: pulumi.decodeOptional(map['maxItems'], pulumi.decodeInt),
      paused: pulumi.decodeOptional(map['paused'], pulumi.decodeBool),
      ref: pulumi.decodeOptional(map['ref'], pulumi.decodeString),
      results: pulumi.decodeOptional(
        map['results'],
        (value) => pulumi.decodeObjectList(value, GetFiltersResult.fromMap),
      ),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
