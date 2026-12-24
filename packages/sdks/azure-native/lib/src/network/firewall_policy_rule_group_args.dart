import 'package:pulumi/pulumi.dart' as pulumi;

import 'firewall_policy_filter_rule.dart';
import 'firewall_policy_nat_rule.dart';

/// {@template pulumi_network_firewall_policy_rule_group_args_doc}
/// The set of arguments for FirewallPolicyRuleGroup.
/// {@endtemplate}
/// {@macro pulumi_network_firewall_policy_rule_group_args_doc}
class const FirewallPolicyRuleGroupArgs({
  /// The name of the Firewall Policy.
  required final pulumi.Input<String> firewallPolicyName,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// The name of the resource that is unique within a resource group. This name can be used to access the resource.
  final pulumi.Input<String?>? name,

  /// Priority of the Firewall Policy Rule Group resource.
  final pulumi.Input<int?>? priority,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the FirewallPolicyRuleGroup.
  final pulumi.Input<String?>? ruleGroupName,

  /// Group of Firewall Policy rules.
  final pulumi.Input<List<dynamic>?>? rules,
}) {
  /// Typed view of [rules].
  pulumi.Output<List<FirewallPolicyRuleGroupArgsRulesUnion>?>? get rulesValue =>
      rules?.toOutput().apply<List<FirewallPolicyRuleGroupArgsRulesUnion>?>(
        (value) =>
            pulumi.decodeOptional<List<FirewallPolicyRuleGroupArgsRulesUnion>>(
              value,
              (items) =>
                  pulumi.decodeList<FirewallPolicyRuleGroupArgsRulesUnion>(
                    items,
                    FirewallPolicyRuleGroupArgsRulesUnion.fromValue,
                  ),
            ),
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'firewallPolicyName': firewallPolicyName,
      'id': ?id,
      'name': ?name,
      'priority': ?priority,
      'resourceGroupName': resourceGroupName,
      'ruleGroupName': ?ruleGroupName,
      'rules': ?rules,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      firewallPolicyName: pulumi.decodeInput(
        map['firewallPolicyName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      priority: pulumi.decodeOptionalInput(map['priority'], pulumi.decodeInt),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      ruleGroupName: pulumi.decodeOptionalInput(
        map['ruleGroupName'],
        pulumi.decodeString,
      ),
      rules: pulumi.decodeOptionalInput(
        map['rules'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
    );
  }
}

/// Typed variants selected by the 'ruleType' wire property.
sealed class FirewallPolicyRuleGroupArgsRulesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    FirewallPolicyRuleGroupArgsRulesUnion item => item,
    FirewallPolicyFilterRule item =>
      FirewallPolicyRuleGroupArgsRulesUnionAsFirewallPolicyFilterRule(item),
    FirewallPolicyNatRule item =>
      FirewallPolicyRuleGroupArgsRulesUnionAsFirewallPolicyNatRule(item),
    Map map => pulumi.decodeObject(
      map,
      FirewallPolicyRuleGroupArgsRulesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid FirewallPolicyRuleGroupArgsRulesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['ruleType']) {
    'FirewallPolicyFilterRule' =>
      FirewallPolicyRuleGroupArgsRulesUnionAsFirewallPolicyFilterRule(
        FirewallPolicyFilterRule.fromMap(map),
      ),
    'FirewallPolicyNatRule' =>
      FirewallPolicyRuleGroupArgsRulesUnionAsFirewallPolicyNatRule(
        FirewallPolicyNatRule.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown FirewallPolicyRuleGroupArgsRulesUnion discriminator',
    ),
  };
}

final class const FirewallPolicyRuleGroupArgsRulesUnionAsFirewallPolicyFilterRule(
  final FirewallPolicyFilterRule value,
) extends FirewallPolicyRuleGroupArgsRulesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'ruleType': 'FirewallPolicyFilterRule',
    ...value.toMap(),
  };
}

final class const FirewallPolicyRuleGroupArgsRulesUnionAsFirewallPolicyNatRule(
  final FirewallPolicyNatRule value,
) extends FirewallPolicyRuleGroupArgsRulesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'ruleType': 'FirewallPolicyNatRule',
    ...value.toMap(),
  };
}
