// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cdn_get_frontdoor_firewall_policy_get_frontdoor_firewall_policy_args_doc}
/// Arguments for getFrontdoorFirewallPolicy.
/// {@endtemplate}
/// {@macro pulumi_cdn_get_frontdoor_firewall_policy_get_frontdoor_firewall_policy_args_doc}
class const GetFrontdoorFirewallPolicyArgs({
  /// The name of the Front Door Firewall Policy.
  required final pulumi.Input<String> name,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
