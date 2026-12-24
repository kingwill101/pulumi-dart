// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines the scope of the rule.
class const RuleScopeResponse({
  /// Defines the rule id.
  required final pulumi.Input<String> ruleId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ruleId': ruleId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(ruleId: pulumi.decodeInput(map['ruleId'], pulumi.decodeString));
  }
}
