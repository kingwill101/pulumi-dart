// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_filter_filter.dart';

/// Result data returned by getFilter.
class const GetFilterResult({
  /// An informative summary of the filter.
  final String? description,

  /// The filter expression. For more information, refer to [Expressions](https://developers.cloudflare.com/ruleset-engine/rules-language/expressions/).
  final String? expression,
  final GetFilterFilter? filter,

  /// The unique identifier of the filter.
  final String? filterId,

  /// The unique identifier of the filter.
  final String? id,

  /// When true, indicates that the filter is currently paused.
  final bool? paused,

  /// A short reference tag. Allows you to select related filters.
  final String? ref,

  /// Defines an identifier.
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'expression': ?expression,
      'filter': ?filter?.toMap(),
      'filterId': ?filterId,
      'id': ?id,
      'paused': ?paused,
      'ref': ?ref,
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
      filter: pulumi.decodeNullableObject(
        map['filter'],
        GetFilterFilter.fromMap,
      ),
      filterId: pulumi.decodeOptional(map['filterId'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      paused: pulumi.decodeOptional(map['paused'], pulumi.decodeBool),
      ref: pulumi.decodeOptional(map['ref'], pulumi.decodeString),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
