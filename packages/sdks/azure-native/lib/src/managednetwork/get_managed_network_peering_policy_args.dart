// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_managednetwork_get_managed_network_peering_policy_args_doc}
/// Arguments for getManagedNetworkPeeringPolicy.
/// {@endtemplate}
/// {@macro pulumi_managednetwork_get_managed_network_peering_policy_args_doc}
class const GetManagedNetworkPeeringPolicyArgs({
  /// The name of the Managed Network.
  required final pulumi.Input<String> managedNetworkName,

  /// The name of the Managed Network Peering Policy.
  required final pulumi.Input<String> managedNetworkPeeringPolicyName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'managedNetworkName': managedNetworkName,
      'managedNetworkPeeringPolicyName': managedNetworkPeeringPolicyName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      managedNetworkName: pulumi.decodeInput(
        map['managedNetworkName'],
        pulumi.decodeString,
      ),
      managedNetworkPeeringPolicyName: pulumi.decodeInput(
        map['managedNetworkPeeringPolicyName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
