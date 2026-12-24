// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloudngfw_get_firewall_global_rulestack_args_doc}
/// Arguments for getFirewallGlobalRulestack.
/// {@endtemplate}
/// {@macro pulumi_cloudngfw_get_firewall_global_rulestack_args_doc}
class const GetFirewallGlobalRulestackArgs({
  /// Firewall resource name
  required final pulumi.Input<String> firewallName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'firewallName': firewallName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      firewallName: pulumi.decodeInput(
        map['firewallName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
