import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_rule_condition_response.dart';
import 'firewall_policy_nat_rule_action_response.dart';
import 'nat_rule_condition_response.dart';
import 'network_rule_condition_response.dart';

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
  /// Typed view of [ruleCondition].
  pulumi.Output<FirewallPolicyNatRuleResponseRuleConditionUnion?>?
  get ruleConditionValue => switch (ruleCondition) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<FirewallPolicyNatRuleResponseRuleConditionUnion?>(
        input,
        (value) => value == null
            ? null
            : FirewallPolicyNatRuleResponseRuleConditionUnion.fromValue(value),
      ),
  };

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

/// Typed variants selected by the 'ruleConditionType' wire property.
sealed class FirewallPolicyNatRuleResponseRuleConditionUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    FirewallPolicyNatRuleResponseRuleConditionUnion item => item,
    ApplicationRuleConditionResponse item =>
      FirewallPolicyNatRuleResponseRuleConditionUnionAsApplicationRuleConditionResponse(
        item,
      ),
    NatRuleConditionResponse item =>
      FirewallPolicyNatRuleResponseRuleConditionUnionAsNatRuleConditionResponse(
        item,
      ),
    NetworkRuleConditionResponse item =>
      FirewallPolicyNatRuleResponseRuleConditionUnionAsNetworkRuleConditionResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      FirewallPolicyNatRuleResponseRuleConditionUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid FirewallPolicyNatRuleResponseRuleConditionUnion value',
    ),
  };

  factory fromMap(
    Map<String, dynamic> map,
  ) => switch (map['ruleConditionType']) {
    'ApplicationRuleCondition' =>
      FirewallPolicyNatRuleResponseRuleConditionUnionAsApplicationRuleConditionResponse(
        ApplicationRuleConditionResponse.fromMap(map),
      ),
    'NatRuleCondition' =>
      FirewallPolicyNatRuleResponseRuleConditionUnionAsNatRuleConditionResponse(
        NatRuleConditionResponse.fromMap(map),
      ),
    'NetworkRuleCondition' =>
      FirewallPolicyNatRuleResponseRuleConditionUnionAsNetworkRuleConditionResponse(
        NetworkRuleConditionResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown FirewallPolicyNatRuleResponseRuleConditionUnion discriminator',
    ),
  };
}

final class const FirewallPolicyNatRuleResponseRuleConditionUnionAsApplicationRuleConditionResponse(
  final ApplicationRuleConditionResponse value,
) extends FirewallPolicyNatRuleResponseRuleConditionUnion {
  @override
  Map<String, dynamic> toMap() => {
    'ruleConditionType': 'ApplicationRuleCondition',
    ...value.toMap(),
  };
}

final class const FirewallPolicyNatRuleResponseRuleConditionUnionAsNatRuleConditionResponse(
  final NatRuleConditionResponse value,
) extends FirewallPolicyNatRuleResponseRuleConditionUnion {
  @override
  Map<String, dynamic> toMap() => {
    'ruleConditionType': 'NatRuleCondition',
    ...value.toMap(),
  };
}

final class const FirewallPolicyNatRuleResponseRuleConditionUnionAsNetworkRuleConditionResponse(
  final NetworkRuleConditionResponse value,
) extends FirewallPolicyNatRuleResponseRuleConditionUnion {
  @override
  Map<String, dynamic> toMap() => {
    'ruleConditionType': 'NetworkRuleCondition',
    ...value.toMap(),
  };
}
