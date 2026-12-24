// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const UserAgentBlockingRuleConfiguration({
  /// The configuration target. You must set the target to `ua` when specifying a user agent in the rule.
  /// Available values: "ua".
  final pulumi.Input<String?>? target,

  /// the user agent to exactly match
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'target': ?target, 'value': ?value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      target: pulumi.decodeOptionalInput(map['target'], pulumi.decodeString),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
