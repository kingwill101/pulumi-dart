// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloudngfw_get_local_rule_counters_args_doc}
/// Arguments for getLocalRuleCounters.
/// {@endtemplate}
/// {@macro pulumi_cloudngfw_get_local_rule_counters_args_doc}
class const GetLocalRuleCountersArgs({
  final pulumi.Input<String?>? firewallName,

  /// LocalRulestack resource name
  required final pulumi.Input<String> localRulestackName,

  /// Local Rule priority
  required final pulumi.Input<String> priority,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'firewallName': ?firewallName,
      'localRulestackName': localRulestackName,
      'priority': priority,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      firewallName: pulumi.decodeOptionalInput(
        map['firewallName'],
        pulumi.decodeString,
      ),
      localRulestackName: pulumi.decodeInput(
        map['localRulestackName'],
        pulumi.decodeString,
      ),
      priority: pulumi.decodeInput(map['priority'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
