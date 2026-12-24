import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_rule_response.dart';
import 'firewall_policy_nat_rule_collection_action_response.dart';
import 'nat_rule_response.dart';
import 'network_rule_response.dart';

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
  /// Typed view of [rules].
  pulumi.Output<List<FirewallPolicyNatRuleCollectionResponseRulesUnion>?>?
  get rulesValue => rules
      ?.toOutput()
      .apply<List<FirewallPolicyNatRuleCollectionResponseRulesUnion>?>(
        (value) =>
            pulumi.decodeOptional<
              List<FirewallPolicyNatRuleCollectionResponseRulesUnion>
            >(
              value,
              (items) =>
                  pulumi.decodeList<
                    FirewallPolicyNatRuleCollectionResponseRulesUnion
                  >(
                    items,
                    FirewallPolicyNatRuleCollectionResponseRulesUnion.fromValue,
                  ),
            ),
      );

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

/// Typed variants selected by the 'ruleType' wire property.
sealed class FirewallPolicyNatRuleCollectionResponseRulesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    FirewallPolicyNatRuleCollectionResponseRulesUnion item => item,
    ApplicationRuleResponse item =>
      FirewallPolicyNatRuleCollectionResponseRulesUnionAsApplicationRuleResponse(
        item,
      ),
    NatRuleResponse item =>
      FirewallPolicyNatRuleCollectionResponseRulesUnionAsNatRuleResponse(item),
    NetworkRuleResponse item =>
      FirewallPolicyNatRuleCollectionResponseRulesUnionAsNetworkRuleResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      FirewallPolicyNatRuleCollectionResponseRulesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid FirewallPolicyNatRuleCollectionResponseRulesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['ruleType']) {
    'ApplicationRule' =>
      FirewallPolicyNatRuleCollectionResponseRulesUnionAsApplicationRuleResponse(
        ApplicationRuleResponse.fromMap(map),
      ),
    'NatRule' =>
      FirewallPolicyNatRuleCollectionResponseRulesUnionAsNatRuleResponse(
        NatRuleResponse.fromMap(map),
      ),
    'NetworkRule' =>
      FirewallPolicyNatRuleCollectionResponseRulesUnionAsNetworkRuleResponse(
        NetworkRuleResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown FirewallPolicyNatRuleCollectionResponseRulesUnion discriminator',
    ),
  };
}

final class const FirewallPolicyNatRuleCollectionResponseRulesUnionAsApplicationRuleResponse(
  final ApplicationRuleResponse value,
) extends FirewallPolicyNatRuleCollectionResponseRulesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'ruleType': 'ApplicationRule',
    ...value.toMap(),
  };
}

final class const FirewallPolicyNatRuleCollectionResponseRulesUnionAsNatRuleResponse(
  final NatRuleResponse value,
) extends FirewallPolicyNatRuleCollectionResponseRulesUnion {
  @override
  Map<String, dynamic> toMap() => {'ruleType': 'NatRule', ...value.toMap()};
}

final class const FirewallPolicyNatRuleCollectionResponseRulesUnionAsNetworkRuleResponse(
  final NetworkRuleResponse value,
) extends FirewallPolicyNatRuleCollectionResponseRulesUnion {
  @override
  Map<String, dynamic> toMap() => {'ruleType': 'NetworkRule', ...value.toMap()};
}
