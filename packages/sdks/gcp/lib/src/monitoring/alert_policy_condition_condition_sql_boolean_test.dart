// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AlertPolicyConditionConditionSqlBooleanTest({
  /// The name of the column containing the boolean value. If the value in a row is
  /// NULL, that row is ignored.
  required final pulumi.Input<String> column,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'column': column};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(column: pulumi.decodeInput(map['column'], pulumi.decodeString));
  }
}
