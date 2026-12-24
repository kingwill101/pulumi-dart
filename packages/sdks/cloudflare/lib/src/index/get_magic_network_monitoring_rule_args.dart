// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_magic_network_monitoring_rule_get_magic_network_monitoring_rule_args_doc}
/// Arguments for getMagicNetworkMonitoringRule.
/// {@endtemplate}
/// {@macro pulumi_index_get_magic_network_monitoring_rule_get_magic_network_monitoring_rule_args_doc}
class const GetMagicNetworkMonitoringRuleArgs({
  final pulumi.Input<String?>? accountId,

  /// The id of the rule. Must be unique.
  required final pulumi.Input<String> ruleId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'accountId': ?accountId, 'ruleId': ruleId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      ruleId: pulumi.decodeInput(map['ruleId'], pulumi.decodeString),
    );
  }
}
