// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AppVersionSnapshotAgentTransferRuleDisablePlannerTransferExpressionCondition({
  /// (Output)
  /// The string representation of cloud.api.Expression condition.
  final pulumi.Input<String?>? expression,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'expression': ?expression};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expression: pulumi.decodeOptionalInput(
        map['expression'],
        pulumi.decodeString,
      ),
    );
  }
}
