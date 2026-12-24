// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RuleGroupRuleGroupStatefulRuleOptions({
  /// How to manage the order of the rule evaluation for the rule group. Default value: `DEFAULT_ACTION_ORDER`. Valid values: `DEFAULT_ACTION_ORDER`, `STRICT_ORDER`.
  required final pulumi.Input<String> ruleOrder,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ruleOrder': ruleOrder};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ruleOrder: pulumi.decodeInput(map['ruleOrder'], pulumi.decodeString),
    );
  }
}
