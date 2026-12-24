// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'firewall_policy_nat_rule_collection_action_response.dart';

/// Firewall Policy NAT Rule Collection.
class const FirewallPolicyNatRuleCollectionResponse({
  /// The action type of a Nat rule collection.
  final pulumi.Input<FirewallPolicyNatRuleCollectionActionResponse?>? action,

  /// The name of the rule collection.
  final pulumi.Input<String?>? name,

  /// Priority of the Firewall Policy Rule Collection resource.
  final pulumi.Input<int?>? priority,

  /// The type of the rule collection.
  /// Expected value is 'FirewallPolicyNatRuleCollection'.
  required final pulumi.Input<String> ruleCollectionType,

  /// List of rules included in a rule collection.
  final pulumi.Input<List<dynamic>?>? rules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action':
          ?pulumi.Input.mapOptionalInputValue<
            FirewallPolicyNatRuleCollectionActionResponse,
            Map<String, dynamic>
          >(action, (value) => value.toMap()),
      'name': ?name,
      'priority': ?priority,
      'ruleCollectionType': ruleCollectionType,
      'rules': ?rules,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalObjectInput(
        map['action'],
        FirewallPolicyNatRuleCollectionActionResponse.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      priority: pulumi.decodeOptionalInput(map['priority'], pulumi.decodeInt),
      ruleCollectionType: pulumi.decodeInput(
        map['ruleCollectionType'],
        pulumi.decodeString,
      ),
      rules: pulumi.decodeOptionalInput(
        map['rules'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
    );
  }
}
