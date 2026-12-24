import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_rule_response.dart';
import 'firewall_policy_filter_rule_collection_action_response.dart';
import 'nat_rule_response.dart';
import 'network_rule_response.dart';

/// Firewall Policy Filter Rule Collection.
class const FirewallPolicyFilterRuleCollectionResponse({
  /// The action type of a Filter rule collection.
  final pulumi.Input<FirewallPolicyFilterRuleCollectionActionResponse?>? action,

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
  pulumi.Output<List<FirewallPolicyFilterRuleCollectionResponseRulesUnion>?>?
  get rulesValue => rules
      ?.toOutput()
      .apply<List<FirewallPolicyFilterRuleCollectionResponseRulesUnion>?>(
        (value) =>
            pulumi.decodeOptional<
              List<FirewallPolicyFilterRuleCollectionResponseRulesUnion>
            >(
              value,
              (items) =>
                  pulumi.decodeList<
                    FirewallPolicyFilterRuleCollectionResponseRulesUnion
                  >(
                    items,
                    FirewallPolicyFilterRuleCollectionResponseRulesUnion
                        .fromValue,
                  ),
            ),
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action':
          ?pulumi.Input.mapOptionalInputValue<
            FirewallPolicyFilterRuleCollectionActionResponse,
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
        FirewallPolicyFilterRuleCollectionActionResponse.fromMap,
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
sealed class FirewallPolicyFilterRuleCollectionResponseRulesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    FirewallPolicyFilterRuleCollectionResponseRulesUnion item => item,
    ApplicationRuleResponse item =>
      FirewallPolicyFilterRuleCollectionResponseRulesUnionAsApplicationRuleResponse(
        item,
      ),
    NatRuleResponse item =>
      FirewallPolicyFilterRuleCollectionResponseRulesUnionAsNatRuleResponse(
        item,
      ),
    NetworkRuleResponse item =>
      FirewallPolicyFilterRuleCollectionResponseRulesUnionAsNetworkRuleResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      FirewallPolicyFilterRuleCollectionResponseRulesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid FirewallPolicyFilterRuleCollectionResponseRulesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['ruleType']) {
    'ApplicationRule' =>
      FirewallPolicyFilterRuleCollectionResponseRulesUnionAsApplicationRuleResponse(
        ApplicationRuleResponse.fromMap(map),
      ),
    'NatRule' =>
      FirewallPolicyFilterRuleCollectionResponseRulesUnionAsNatRuleResponse(
        NatRuleResponse.fromMap(map),
      ),
    'NetworkRule' =>
      FirewallPolicyFilterRuleCollectionResponseRulesUnionAsNetworkRuleResponse(
        NetworkRuleResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown FirewallPolicyFilterRuleCollectionResponseRulesUnion discriminator',
    ),
  };
}

final class const FirewallPolicyFilterRuleCollectionResponseRulesUnionAsApplicationRuleResponse(
  final ApplicationRuleResponse value,
) extends FirewallPolicyFilterRuleCollectionResponseRulesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'ruleType': 'ApplicationRule',
    ...value.toMap(),
  };
}

final class const FirewallPolicyFilterRuleCollectionResponseRulesUnionAsNatRuleResponse(
  final NatRuleResponse value,
) extends FirewallPolicyFilterRuleCollectionResponseRulesUnion {
  @override
  Map<String, dynamic> toMap() => {'ruleType': 'NatRule', ...value.toMap()};
}

final class const FirewallPolicyFilterRuleCollectionResponseRulesUnionAsNetworkRuleResponse(
  final NetworkRuleResponse value,
) extends FirewallPolicyFilterRuleCollectionResponseRulesUnion {
  @override
  Map<String, dynamic> toMap() => {'ruleType': 'NetworkRule', ...value.toMap()};
}
