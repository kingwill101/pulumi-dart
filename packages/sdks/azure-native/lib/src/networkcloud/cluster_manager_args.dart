// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_resource_group_configuration.dart';
import 'managed_service_identity.dart';

/// {@template pulumi_networkcloud_cluster_manager_args_doc}
/// The set of arguments for ClusterManager.
/// {@endtemplate}
/// {@macro pulumi_networkcloud_cluster_manager_args_doc}
class const ClusterManagerArgs({
  /// The resource ID of the Log Analytics workspace that is used for the logs collection.
  final pulumi.Input<String?>? analyticsWorkspaceId,

  /// Field deprecated, this value will no longer influence the cluster manager allocation process and will be removed in a future version. The Azure availability zones within the region that will be used to support the cluster manager resource.
  final pulumi.Input<List<String>?>? availabilityZones,

  /// The name of the cluster manager.
  final pulumi.Input<String?>? clusterManagerName,

  /// The resource ID of the fabric controller that has one to one mapping with the cluster manager.
  required final pulumi.Input<String> fabricControllerId,

  /// The identity of the cluster manager.
  final pulumi.Input<ManagedServiceIdentity?>? identity,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The configuration of the managed resource group associated with the resource.
  final pulumi.Input<ManagedResourceGroupConfiguration?>?
  managedResourceGroupConfiguration,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Field deprecated, this value will no longer influence the cluster manager allocation process and will be removed in a future version. The size of the Azure virtual machines to use for hosting the cluster manager resource.
  final pulumi.Input<String?>? vmSize,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'analyticsWorkspaceId': ?analyticsWorkspaceId,
      'availabilityZones': ?availabilityZones,
      'clusterManagerName': ?clusterManagerName,
      'fabricControllerId': fabricControllerId,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedServiceIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'managedResourceGroupConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedResourceGroupConfiguration,
            Map<String, dynamic>
          >(managedResourceGroupConfiguration, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'vmSize': ?vmSize,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      analyticsWorkspaceId: pulumi.decodeOptionalInput(
        map['analyticsWorkspaceId'],
        pulumi.decodeString,
      ),
      availabilityZones: pulumi.decodeOptionalInput(
        map['availabilityZones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      clusterManagerName: pulumi.decodeOptionalInput(
        map['clusterManagerName'],
        pulumi.decodeString,
      ),
      fabricControllerId: pulumi.decodeInput(
        map['fabricControllerId'],
        pulumi.decodeString,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ManagedServiceIdentity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      managedResourceGroupConfiguration: pulumi.decodeOptionalObjectInput(
        map['managedResourceGroupConfiguration'],
        ManagedResourceGroupConfiguration.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vmSize: pulumi.decodeOptionalInput(map['vmSize'], pulumi.decodeString),
    );
  }
}
