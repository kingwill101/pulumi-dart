// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_filters_get_filters_args_doc}
/// Arguments for getFilters.
/// {@endtemplate}
/// {@macro pulumi_index_get_filters_get_filters_args_doc}
class const GetFiltersArgs({
  /// A case-insensitive string to find in the description.
  final pulumi.Input<String?>? description,

  /// A case-insensitive string to find in the expression.
  final pulumi.Input<String?>? expression,

  /// The unique identifier of the filter.
  final pulumi.Input<String?>? id,

  /// Max items to fetch, default: 1000
  final pulumi.Input<int?>? maxItems,

  /// When true, indicates that the filter is currently paused.
  final pulumi.Input<bool?>? paused,

  /// The filter ref (a short reference tag) to search for. Must be an exact match.
  final pulumi.Input<String?>? ref,

  /// Defines an identifier.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'expression': ?expression,
      'id': ?id,
      'maxItems': ?maxItems,
      'paused': ?paused,
      'ref': ?ref,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      expression: pulumi.decodeOptionalInput(
        map['expression'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      maxItems: pulumi.decodeOptionalInput(map['maxItems'], pulumi.decodeInt),
      paused: pulumi.decodeOptionalInput(map['paused'], pulumi.decodeBool),
      ref: pulumi.decodeOptionalInput(map['ref'], pulumi.decodeString),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
