// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cdn_get_tunnel_policy_args_doc}
/// Arguments for getTunnelPolicy.
/// {@endtemplate}
/// {@macro pulumi_cdn_get_tunnel_policy_args_doc}
class const GetTunnelPolicyArgs({
  /// Name of the Azure Front Door Standard or Azure Front Door Premium which is unique within the resource group.
  required final pulumi.Input<String> profileName,

  /// Name of the Resource group within the Azure subscription.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of the Tunnel Policy under the profile.
  required final pulumi.Input<String> tunnelPolicyName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'profileName': profileName,
      'resourceGroupName': resourceGroupName,
      'tunnelPolicyName': tunnelPolicyName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      profileName: pulumi.decodeInput(map['profileName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tunnelPolicyName: pulumi.decodeInput(
        map['tunnelPolicyName'],
        pulumi.decodeString,
      ),
    );
  }
}
