import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_rule_condition_response.dart';
import 'firewall_policy_filter_rule_action_response.dart';
import 'nat_rule_condition_response.dart';
import 'network_rule_condition_response.dart';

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
  /// Typed view of [ruleConditions].
  pulumi.Output<List<FirewallPolicyFilterRuleResponseRuleConditionsUnion>?>?
  get ruleConditionsValue => ruleConditions
      ?.toOutput()
      .apply<List<FirewallPolicyFilterRuleResponseRuleConditionsUnion>?>(
        (value) =>
            pulumi.decodeOptional<
              List<FirewallPolicyFilterRuleResponseRuleConditionsUnion>
            >(
              value,
              (items) =>
                  pulumi.decodeList<
                    FirewallPolicyFilterRuleResponseRuleConditionsUnion
                  >(
                    items,
                    FirewallPolicyFilterRuleResponseRuleConditionsUnion
                        .fromValue,
                  ),
            ),
      );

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

/// Typed variants selected by the 'ruleConditionType' wire property.
sealed class FirewallPolicyFilterRuleResponseRuleConditionsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    FirewallPolicyFilterRuleResponseRuleConditionsUnion item => item,
    ApplicationRuleConditionResponse item =>
      FirewallPolicyFilterRuleResponseRuleConditionsUnionAsApplicationRuleConditionResponse(
        item,
      ),
    NatRuleConditionResponse item =>
      FirewallPolicyFilterRuleResponseRuleConditionsUnionAsNatRuleConditionResponse(
        item,
      ),
    NetworkRuleConditionResponse item =>
      FirewallPolicyFilterRuleResponseRuleConditionsUnionAsNetworkRuleConditionResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      FirewallPolicyFilterRuleResponseRuleConditionsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid FirewallPolicyFilterRuleResponseRuleConditionsUnion value',
    ),
  };

  factory fromMap(
    Map<String, dynamic> map,
  ) => switch (map['ruleConditionType']) {
    'ApplicationRuleCondition' =>
      FirewallPolicyFilterRuleResponseRuleConditionsUnionAsApplicationRuleConditionResponse(
        ApplicationRuleConditionResponse.fromMap(map),
      ),
    'NatRuleCondition' =>
      FirewallPolicyFilterRuleResponseRuleConditionsUnionAsNatRuleConditionResponse(
        NatRuleConditionResponse.fromMap(map),
      ),
    'NetworkRuleCondition' =>
      FirewallPolicyFilterRuleResponseRuleConditionsUnionAsNetworkRuleConditionResponse(
        NetworkRuleConditionResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown FirewallPolicyFilterRuleResponseRuleConditionsUnion discriminator',
    ),
  };
}

final class const FirewallPolicyFilterRuleResponseRuleConditionsUnionAsApplicationRuleConditionResponse(
  final ApplicationRuleConditionResponse value,
) extends FirewallPolicyFilterRuleResponseRuleConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'ruleConditionType': 'ApplicationRuleCondition',
    ...value.toMap(),
  };
}

final class const FirewallPolicyFilterRuleResponseRuleConditionsUnionAsNatRuleConditionResponse(
  final NatRuleConditionResponse value,
) extends FirewallPolicyFilterRuleResponseRuleConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'ruleConditionType': 'NatRuleCondition',
    ...value.toMap(),
  };
}

final class const FirewallPolicyFilterRuleResponseRuleConditionsUnionAsNetworkRuleConditionResponse(
  final NetworkRuleConditionResponse value,
) extends FirewallPolicyFilterRuleResponseRuleConditionsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'ruleConditionType': 'NetworkRuleCondition',
    ...value.toMap(),
  };
}
