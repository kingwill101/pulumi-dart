// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetEmailRoutingRulesResultMatcher({
  /// Field for type matcher. Required for `literal` matchers, and must be `to`.
  /// Available values: "to".
  required final pulumi.Input<String> field,

  /// Type of matcher.
  /// Available values: "all", "literal".
  required final pulumi.Input<String> type,

  /// Value for matcher.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'field': field, 'type': type, 'value': value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      field: pulumi.decodeInput(map['field'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
