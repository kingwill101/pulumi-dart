import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_rule_condition.dart';
import 'firewall_policy_filter_rule_action.dart';
import 'nat_rule_condition.dart';
import 'network_rule_condition.dart';

/// Firewall Policy Filter Rule.
class const FirewallPolicyFilterRule({
  /// The action type of a Filter rule.
  final pulumi.Input<FirewallPolicyFilterRuleAction?>? action,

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
  /// Typed view of [ruleConditions].
  pulumi.Output<List<FirewallPolicyFilterRuleRuleConditionsUnion>?>?
  get ruleConditionsValue => ruleConditions
      ?.toOutput()
      .apply<List<FirewallPolicyFilterRuleRuleConditionsUnion>?>(
        (value) => pulumi
            .decodeOptional<List<FirewallPolicyFilterRuleRuleConditionsUnion>>(
              value,
              (items) => pulumi
                  .decodeList<FirewallPolicyFilterRuleRuleConditionsUnion>(
                    items,
                    FirewallPolicyFilterRuleRuleConditionsUnion.fromValue,
                  ),
            ),
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action':
          ?pulumi.Input.mapOptionalInputValue<
            FirewallPolicyFilterRuleAction,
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
        FirewallPolicyFilterRuleAction.fromMap,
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

/// Typed variants selected by the 'ruleConditionType' wire property.
sealed class FirewallPolicyFilterRuleRuleConditionsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    FirewallPolicyFilterRuleRuleConditionsUnion item => item,
    ApplicationRuleCondition item =>
      FirewallPolicyFilterRuleRuleConditionsUnionAsApplicationRuleCondition(
        item,
      ),
    NatRuleCondition item =>
      FirewallPolicyFilterRuleRuleConditionsUnionAsNatRuleCondition(item),
    NetworkRuleCondition item =>
      FirewallPolicyFilterRuleRuleConditionsUnionAsNetworkRuleCondition(item),
    Map map => pulumi.decodeObject(
      map,
      FirewallPolicyFilterRuleRuleConditionsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid FirewallPolicyFilterRuleRuleConditionsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) =>
      switch (map['ruleConditionType']) {
        'ApplicationRuleCondition' =>
          FirewallPolicyFilterRuleRuleConditionsUnionAsApplicationRuleCondition(
            ApplicationRuleCondition.fromMap(map),
          ),
        'NatRuleCondition' =>
          FirewallPolicyFilterRuleRuleConditionsUnionAsNatRuleCondition(
            NatRuleCondition.fromMap(map),
          ),
        'NetworkRuleCondition' =>
          FirewallPolicyFilterRuleRuleConditionsUnionAsNetworkRuleCondition(
            NetworkRuleCondition.fromMap(map),
          ),
        _ => throw FormatException(
          'Unknown FirewallPolicyFilterRuleRuleConditionsUnion discriminator',
        ),
      };
}

final class const FirewallPolicyFilterRuleRuleConditionsUnionAsApplicationRuleCondition(
  final ApplicationRuleCondition value,
) extends FirewallPolicyFilterRuleRuleConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'ruleConditionType': 'ApplicationRuleCondition',
    ...value.toMap(),
  };
}

final class const FirewallPolicyFilterRuleRuleConditionsUnionAsNatRuleCondition(
  final NatRuleCondition value,
) extends FirewallPolicyFilterRuleRuleConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'ruleConditionType': 'NatRuleCondition',
    ...value.toMap(),
  };
}

final class const FirewallPolicyFilterRuleRuleConditionsUnionAsNetworkRuleCondition(
  final NetworkRuleCondition value,
) extends FirewallPolicyFilterRuleRuleConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'ruleConditionType': 'NetworkRuleCondition',
    ...value.toMap(),
  };
}
