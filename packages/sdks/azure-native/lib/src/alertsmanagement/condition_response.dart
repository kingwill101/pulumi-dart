// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// condition to trigger an action rule
class const ConditionResponse({
  /// operator for a given condition
  final pulumi.Input<String?>? operator,

  /// list of values to match for a given condition.
  final pulumi.Input<List<String>?>? values,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'operator': ?operator, 'values': ?values};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      operator: pulumi.decodeOptionalInput(
        map['operator'],
        pulumi.decodeString,
      ),
      values: pulumi.decodeOptionalInput(
        map['values'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
