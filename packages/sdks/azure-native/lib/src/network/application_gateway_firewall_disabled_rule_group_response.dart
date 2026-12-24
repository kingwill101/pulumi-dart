// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Allows to disable rules within a rule group or an entire rule group.
class const ApplicationGatewayFirewallDisabledRuleGroupResponse({
  /// The name of the rule group that will be disabled.
  required final pulumi.Input<String> ruleGroupName,

  /// The list of rules that will be disabled. If null, all rules of the rule group will be disabled.
  final pulumi.Input<List<int>?>? rules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ruleGroupName': ruleGroupName, 'rules': ?rules};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ruleGroupName: pulumi.decodeInput(
        map['ruleGroupName'],
        pulumi.decodeString,
      ),
      rules: pulumi.decodeOptionalInput(
        map['rules'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
    );
  }
}
