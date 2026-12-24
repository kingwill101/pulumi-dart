import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_rule.dart';
import 'firewall_policy_filter_rule_collection_action.dart';
import 'nat_rule.dart';
import 'network_rule.dart';

/// Firewall Policy Filter Rule Collection.
class const FirewallPolicyFilterRuleCollection({
  /// The action type of a Filter rule collection.
  final pulumi.Input<FirewallPolicyFilterRuleCollectionAction?>? action,

  /// The name of the rule collection.
  final pulumi.Input<String?>? name,

  /// Priority of the Firewall Policy Rule Collection resource.
  final pulumi.Input<int?>? priority,

  /// The type of the rule collection.
  /// Expected value is 'FirewallPolicyFilterRuleCollection'.
  required final pulumi.Input<String> ruleCollectionType,

  /// List of rules included in a rule collection.
  final pulumi.Input<List<dynamic>?>? rules,
}) {
  /// Typed view of [rules].
  pulumi.Output<List<FirewallPolicyFilterRuleCollectionRulesUnion>?>?
  get rulesValue => rules
      ?.toOutput()
      .apply<List<FirewallPolicyFilterRuleCollectionRulesUnion>?>(
        (value) => pulumi
            .decodeOptional<List<FirewallPolicyFilterRuleCollectionRulesUnion>>(
              value,
              (items) => pulumi
                  .decodeList<FirewallPolicyFilterRuleCollectionRulesUnion>(
                    items,
                    FirewallPolicyFilterRuleCollectionRulesUnion.fromValue,
                  ),
            ),
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action':
          ?pulumi.Input.mapOptionalInputValue<
            FirewallPolicyFilterRuleCollectionAction,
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
        FirewallPolicyFilterRuleCollectionAction.fromMap,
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
sealed class FirewallPolicyFilterRuleCollectionRulesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    FirewallPolicyFilterRuleCollectionRulesUnion item => item,
    ApplicationRule item =>
      FirewallPolicyFilterRuleCollectionRulesUnionAsApplicationRule(item),
    NatRule item => FirewallPolicyFilterRuleCollectionRulesUnionAsNatRule(item),
    NetworkRule item =>
      FirewallPolicyFilterRuleCollectionRulesUnionAsNetworkRule(item),
    Map map => pulumi.decodeObject(
      map,
      FirewallPolicyFilterRuleCollectionRulesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid FirewallPolicyFilterRuleCollectionRulesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['ruleType']) {
    'ApplicationRule' =>
      FirewallPolicyFilterRuleCollectionRulesUnionAsApplicationRule(
        ApplicationRule.fromMap(map),
      ),
    'NatRule' => FirewallPolicyFilterRuleCollectionRulesUnionAsNatRule(
      NatRule.fromMap(map),
    ),
    'NetworkRule' => FirewallPolicyFilterRuleCollectionRulesUnionAsNetworkRule(
      NetworkRule.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown FirewallPolicyFilterRuleCollectionRulesUnion discriminator',
    ),
  };
}

final class const FirewallPolicyFilterRuleCollectionRulesUnionAsApplicationRule(
  final ApplicationRule value,
) extends FirewallPolicyFilterRuleCollectionRulesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'ruleType': 'ApplicationRule',
    ...value.toMap(),
  };
}

final class const FirewallPolicyFilterRuleCollectionRulesUnionAsNatRule(
  final NatRule value,
) extends FirewallPolicyFilterRuleCollectionRulesUnion {
  @override
  Map<String, dynamic> toMap() => {'ruleType': 'NatRule', ...value.toMap()};
}

final class const FirewallPolicyFilterRuleCollectionRulesUnionAsNetworkRule(
  final NetworkRule value,
) extends FirewallPolicyFilterRuleCollectionRulesUnion {
  @override
  Map<String, dynamic> toMap() => {'ruleType': 'NetworkRule', ...value.toMap()};
}
