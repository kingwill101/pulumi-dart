import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_rule.dart';
import 'firewall_policy_nat_rule_collection_action.dart';
import 'nat_rule.dart';
import 'network_rule.dart';

/// Firewall Policy NAT Rule Collection.
class const FirewallPolicyNatRuleCollection({
  /// The action type of a Nat rule collection.
  final pulumi.Input<FirewallPolicyNatRuleCollectionAction?>? action,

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
  /// Typed view of [rules].
  pulumi.Output<List<FirewallPolicyNatRuleCollectionRulesUnion>?>?
  get rulesValue =>
      rules?.toOutput().apply<List<FirewallPolicyNatRuleCollectionRulesUnion>?>(
        (value) => pulumi
            .decodeOptional<List<FirewallPolicyNatRuleCollectionRulesUnion>>(
              value,
              (items) =>
                  pulumi.decodeList<FirewallPolicyNatRuleCollectionRulesUnion>(
                    items,
                    FirewallPolicyNatRuleCollectionRulesUnion.fromValue,
                  ),
            ),
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action':
          ?pulumi.Input.mapOptionalInputValue<
            FirewallPolicyNatRuleCollectionAction,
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
        FirewallPolicyNatRuleCollectionAction.fromMap,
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

/// Typed variants selected by the 'ruleType' wire property.
sealed class FirewallPolicyNatRuleCollectionRulesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    FirewallPolicyNatRuleCollectionRulesUnion item => item,
    ApplicationRule item =>
      FirewallPolicyNatRuleCollectionRulesUnionAsApplicationRule(item),
    NatRule item => FirewallPolicyNatRuleCollectionRulesUnionAsNatRule(item),
    NetworkRule item => FirewallPolicyNatRuleCollectionRulesUnionAsNetworkRule(
      item,
    ),
    Map map => pulumi.decodeObject(
      map,
      FirewallPolicyNatRuleCollectionRulesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid FirewallPolicyNatRuleCollectionRulesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['ruleType']) {
    'ApplicationRule' =>
      FirewallPolicyNatRuleCollectionRulesUnionAsApplicationRule(
        ApplicationRule.fromMap(map),
      ),
    'NatRule' => FirewallPolicyNatRuleCollectionRulesUnionAsNatRule(
      NatRule.fromMap(map),
    ),
    'NetworkRule' => FirewallPolicyNatRuleCollectionRulesUnionAsNetworkRule(
      NetworkRule.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown FirewallPolicyNatRuleCollectionRulesUnion discriminator',
    ),
  };
}

final class const FirewallPolicyNatRuleCollectionRulesUnionAsApplicationRule(
  final ApplicationRule value,
) extends FirewallPolicyNatRuleCollectionRulesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'ruleType': 'ApplicationRule',
    ...value.toMap(),
  };
}

final class const FirewallPolicyNatRuleCollectionRulesUnionAsNatRule(
  final NatRule value,
) extends FirewallPolicyNatRuleCollectionRulesUnion {
  @override
  Map<String, dynamic> toMap() => {'ruleType': 'NatRule', ...value.toMap()};
}

final class const FirewallPolicyNatRuleCollectionRulesUnionAsNetworkRule(
  final NetworkRule value,
) extends FirewallPolicyNatRuleCollectionRulesUnion {
  @override
  Map<String, dynamic> toMap() => {'ruleType': 'NetworkRule', ...value.toMap()};
}
