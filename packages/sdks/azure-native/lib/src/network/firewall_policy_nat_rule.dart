import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_rule_condition.dart';
import 'firewall_policy_nat_rule_action.dart';
import 'nat_rule_condition.dart';
import 'network_rule_condition.dart';

/// Firewall Policy NAT Rule.
class const FirewallPolicyNatRule({
  /// The action type of a Nat rule.
  final pulumi.Input<FirewallPolicyNatRuleAction?>? action,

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
  /// Typed view of [ruleCondition].
  pulumi.Output<FirewallPolicyNatRuleRuleConditionUnion?>?
  get ruleConditionValue => switch (ruleCondition) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<FirewallPolicyNatRuleRuleConditionUnion?>(
        input,
        (value) => value == null
            ? null
            : FirewallPolicyNatRuleRuleConditionUnion.fromValue(value),
      ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action':
          ?pulumi.Input.mapOptionalInputValue<
            FirewallPolicyNatRuleAction,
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
        FirewallPolicyNatRuleAction.fromMap,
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

/// Typed variants selected by the 'ruleConditionType' wire property.
sealed class FirewallPolicyNatRuleRuleConditionUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    FirewallPolicyNatRuleRuleConditionUnion item => item,
    ApplicationRuleCondition item =>
      FirewallPolicyNatRuleRuleConditionUnionAsApplicationRuleCondition(item),
    NatRuleCondition item =>
      FirewallPolicyNatRuleRuleConditionUnionAsNatRuleCondition(item),
    NetworkRuleCondition item =>
      FirewallPolicyNatRuleRuleConditionUnionAsNetworkRuleCondition(item),
    Map map => pulumi.decodeObject(
      map,
      FirewallPolicyNatRuleRuleConditionUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid FirewallPolicyNatRuleRuleConditionUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) =>
      switch (map['ruleConditionType']) {
        'ApplicationRuleCondition' =>
          FirewallPolicyNatRuleRuleConditionUnionAsApplicationRuleCondition(
            ApplicationRuleCondition.fromMap(map),
          ),
        'NatRuleCondition' =>
          FirewallPolicyNatRuleRuleConditionUnionAsNatRuleCondition(
            NatRuleCondition.fromMap(map),
          ),
        'NetworkRuleCondition' =>
          FirewallPolicyNatRuleRuleConditionUnionAsNetworkRuleCondition(
            NetworkRuleCondition.fromMap(map),
          ),
        _ => throw FormatException(
          'Unknown FirewallPolicyNatRuleRuleConditionUnion discriminator',
        ),
      };
}

final class const FirewallPolicyNatRuleRuleConditionUnionAsApplicationRuleCondition(
  final ApplicationRuleCondition value,
) extends FirewallPolicyNatRuleRuleConditionUnion {
  @override
  Map<String, dynamic> toMap() => {
    'ruleConditionType': 'ApplicationRuleCondition',
    ...value.toMap(),
  };
}

final class const FirewallPolicyNatRuleRuleConditionUnionAsNatRuleCondition(
  final NatRuleCondition value,
) extends FirewallPolicyNatRuleRuleConditionUnion {
  @override
  Map<String, dynamic> toMap() => {
    'ruleConditionType': 'NatRuleCondition',
    ...value.toMap(),
  };
}

final class const FirewallPolicyNatRuleRuleConditionUnionAsNetworkRuleCondition(
  final NetworkRuleCondition value,
) extends FirewallPolicyNatRuleRuleConditionUnion {
  @override
  Map<String, dynamic> toMap() => {
    'ruleConditionType': 'NetworkRuleCondition',
    ...value.toMap(),
  };
}
