// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_network_peering_policy_properties.dart';

/// {@template pulumi_managednetwork_managed_network_peering_policy_args_doc}
/// The set of arguments for ManagedNetworkPeeringPolicy.
/// {@endtemplate}
/// {@macro pulumi_managednetwork_managed_network_peering_policy_args_doc}
class const ManagedNetworkPeeringPolicyArgs({
  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the Managed Network.
  required final pulumi.Input<String> managedNetworkName,

  /// The name of the Managed Network Peering Policy.
  final pulumi.Input<String?>? managedNetworkPeeringPolicyName,

  /// Gets or sets the properties of a Managed Network Policy
  final pulumi.Input<ManagedNetworkPeeringPolicyProperties?>? properties,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': ?location,
      'managedNetworkName': managedNetworkName,
      'managedNetworkPeeringPolicyName': ?managedNetworkPeeringPolicyName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedNetworkPeeringPolicyProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      managedNetworkName: pulumi.decodeInput(
        map['managedNetworkName'],
        pulumi.decodeString,
      ),
      managedNetworkPeeringPolicyName: pulumi.decodeOptionalInput(
        map['managedNetworkPeeringPolicyName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        ManagedNetworkPeeringPolicyProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
