// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Condition to trigger an alert processing rule.
class const Condition({
  /// Field for a given condition.
  final pulumi.Input<dynamic>? field,

  /// Operator for a given condition.
  final pulumi.Input<dynamic>? operator,

  /// List of values to match for a given condition.
  final pulumi.Input<List<String>?>? values,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'field': ?field,
      'operator': ?operator,
      'values': ?values,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      field: pulumi.decodeOptionalInput(map['field'], (value) => value),
      operator: pulumi.decodeOptionalInput(map['operator'], (value) => value),
      values: pulumi.decodeOptionalInput(
        map['values'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
