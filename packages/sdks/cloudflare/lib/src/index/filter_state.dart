// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'filter_body.dart';

/// Input properties used for looking up and filtering Filter resources.
class const FilterState({
  final pulumi.Input<List<FilterBody>?>? bodies,

  /// An informative summary of the filter.
  final pulumi.Input<String?>? description,

  /// The filter expression. For more information, refer to [Expressions](https://developers.cloudflare.com/ruleset-engine/rules-language/expressions/).
  final pulumi.Input<String?>? expression,

  /// When true, indicates that the filter is currently paused.
  final pulumi.Input<bool?>? paused,

  /// A short reference tag. Allows you to select related filters.
  final pulumi.Input<String?>? ref,

  /// Defines an identifier.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bodies':
          ?pulumi.Input.mapOptionalInputValue<
            List<FilterBody>,
            List<Map<String, dynamic>>
          >(
            bodies,
            (value) =>
                pulumi.Input.encodeList<FilterBody, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'description': ?description,
      'expression': ?expression,
      'paused': ?paused,
      'ref': ?ref,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bodies: pulumi.decodeOptionalInput(
        map['bodies'],
        (value) => pulumi.decodeObjectList(value, FilterBody.fromMap),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      expression: pulumi.decodeOptionalInput(
        map['expression'],
        pulumi.decodeString,
      ),
      paused: pulumi.decodeOptionalInput(map['paused'], pulumi.decodeBool),
      ref: pulumi.decodeOptionalInput(map['ref'], pulumi.decodeString),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
