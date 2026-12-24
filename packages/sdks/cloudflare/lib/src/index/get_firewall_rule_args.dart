// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_firewall_rule_get_firewall_rule_args_doc}
/// Arguments for getFirewallRule.
/// {@endtemplate}
/// {@macro pulumi_index_get_firewall_rule_get_firewall_rule_args_doc}
class const GetFirewallRuleArgs({
  /// The unique identifier of the firewall rule.
  final pulumi.Input<String?>? ruleId,

  /// Defines an identifier.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ruleId': ?ruleId, 'zoneId': ?zoneId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ruleId: pulumi.decodeOptionalInput(map['ruleId'], pulumi.decodeString),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
