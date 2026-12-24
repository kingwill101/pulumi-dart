// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'firewall_policy_filter_rule_action_response.dart';

/// Firewall Policy Filter Rule.
class const FirewallPolicyFilterRuleResponse({
  /// The action type of a Filter rule.
  final pulumi.Input<FirewallPolicyFilterRuleActionResponse?>? action,

  /// The name of the rule.
  final pulumi.Input<String?>? name,

  /// Priority of the Firewall Policy Rule resource.
  final pulumi.Input<int?>? priority,

  /// Collection of rule conditions used by a rule.
  final pulumi.Input<List<dynamic>?>? ruleConditions,

  /// The type of the rule.
  /// Expected value is 'FirewallPolicyFilterRule'.
  required final pulumi.Input<String> ruleType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action':
          ?pulumi.Input.mapOptionalInputValue<
            FirewallPolicyFilterRuleActionResponse,
            Map<String, dynamic>
          >(action, (value) => value.toMap()),
      'name': ?name,
      'priority': ?priority,
      'ruleConditions': ?ruleConditions,
      'ruleType': ruleType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalObjectInput(
        map['action'],
        FirewallPolicyFilterRuleActionResponse.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      priority: pulumi.decodeOptionalInput(map['priority'], pulumi.decodeInt),
      ruleConditions: pulumi.decodeOptionalInput(
        map['ruleConditions'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      ruleType: pulumi.decodeInput(map['ruleType'], pulumi.decodeString),
    );
  }
}
