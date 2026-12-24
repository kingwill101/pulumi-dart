// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_security_get_governance_rule_args_doc}
/// Arguments for getGovernanceRule.
/// {@endtemplate}
/// {@macro pulumi_security_get_governance_rule_args_doc}
class const GetGovernanceRuleArgs({
  /// The governance rule key - unique key for the standard governance rule (GUID)
  required final pulumi.Input<String> ruleId,

  /// The fully qualified Azure Resource manager identifier of the resource.
  required final pulumi.Input<String> scope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ruleId': ruleId, 'scope': scope};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ruleId: pulumi.decodeInput(map['ruleId'], pulumi.decodeString),
      scope: pulumi.decodeInput(map['scope'], pulumi.decodeString),
    );
  }
}
