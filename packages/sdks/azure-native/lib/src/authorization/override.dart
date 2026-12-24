// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'selector.dart';

/// The policy property value override.
class const Override({
  /// The override kind.
  final pulumi.Input<dynamic>? kind,

  /// The list of the selector expressions.
  final pulumi.Input<List<Selector>?>? selectors,

  /// The value to override the policy property.
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kind': ?kind,
      'selectors':
          ?pulumi.Input.mapOptionalInputValue<
            List<Selector>,
            List<Map<String, dynamic>>
          >(
            selectors,
            (value) => pulumi.Input.encodeList<Selector, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kind: pulumi.decodeOptionalInput(map['kind'], (value) => value),
      selectors: pulumi.decodeOptionalInput(
        map['selectors'],
        (value) => pulumi.decodeObjectList(value, Selector.fromMap),
      ),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
