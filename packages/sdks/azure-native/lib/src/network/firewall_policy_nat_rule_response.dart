// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'firewall_policy_nat_rule_action_response.dart';

/// Firewall Policy NAT Rule.
class const FirewallPolicyNatRuleResponse({
  /// The action type of a Nat rule.
  final pulumi.Input<FirewallPolicyNatRuleActionResponse?>? action,

  /// The name of the rule.
  final pulumi.Input<String?>? name,

  /// Priority of the Firewall Policy Rule resource.
  final pulumi.Input<int?>? priority,

  /// The match conditions for incoming traffic.
  final pulumi.Input<dynamic>? ruleCondition,

  /// The type of the rule.
  /// Expected value is 'FirewallPolicyNatRule'.
  required final pulumi.Input<String> ruleType,

  /// The translated address for this NAT rule.
  final pulumi.Input<String?>? translatedAddress,

  /// The translated port for this NAT rule.
  final pulumi.Input<String?>? translatedPort,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action':
          ?pulumi.Input.mapOptionalInputValue<
            FirewallPolicyNatRuleActionResponse,
            Map<String, dynamic>
          >(action, (value) => value.toMap()),
      'name': ?name,
      'priority': ?priority,
      'ruleCondition': ?ruleCondition,
      'ruleType': ruleType,
      'translatedAddress': ?translatedAddress,
      'translatedPort': ?translatedPort,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalObjectInput(
        map['action'],
        FirewallPolicyNatRuleActionResponse.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      priority: pulumi.decodeOptionalInput(map['priority'], pulumi.decodeInt),
      ruleCondition: pulumi.decodeOptionalInput(
        map['ruleCondition'],
        (value) => value,
      ),
      ruleType: pulumi.decodeInput(map['ruleType'], pulumi.decodeString),
      translatedAddress: pulumi.decodeOptionalInput(
        map['translatedAddress'],
        pulumi.decodeString,
      ),
      translatedPort: pulumi.decodeOptionalInput(
        map['translatedPort'],
        pulumi.decodeString,
      ),
    );
  }
}
