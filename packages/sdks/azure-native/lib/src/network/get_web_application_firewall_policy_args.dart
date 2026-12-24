// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_web_application_firewall_policy_args_doc}
/// Arguments for getWebApplicationFirewallPolicy.
/// {@endtemplate}
/// {@macro pulumi_network_get_web_application_firewall_policy_args_doc}
class const GetWebApplicationFirewallPolicyArgs({
  /// The name of the policy.
  required final pulumi.Input<String> policyName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'policyName': policyName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      policyName: pulumi.decodeInput(map['policyName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
