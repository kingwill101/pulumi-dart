// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_available_version_response.dart';
import 'extended_location_response.dart';
import 'managed_resource_group_configuration_response.dart';
import 'managed_service_identity_response.dart';
import 'system_data_response.dart';

/// Result data returned by getClusterManager.
class const GetClusterManagerResult({
  /// The resource ID of the Log Analytics workspace that is used for the logs collection.
  final String? analyticsWorkspaceId,

  /// Field deprecated, this value will no longer influence the cluster manager allocation process and will be removed in a future version. The Azure availability zones within the region that will be used to support the cluster manager resource.
  final List<String>? availabilityZones,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The list of the cluster versions the manager supports. It is used as input in clusterVersion property of a cluster resource.
  final List<ClusterAvailableVersionResponse>? clusterVersions,

  /// The detailed status that provides additional information about the cluster manager.
  final String? detailedStatus,

  /// The descriptive message about the current detailed status.
  final String? detailedStatusMessage,

  /// Resource ETag.
  final String? etag,

  /// The resource ID of the fabric controller that has one to one mapping with the cluster manager.
  final String? fabricControllerId,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The identity of the cluster manager.
  final ManagedServiceIdentityResponse? identity,

  /// The geo-location where the resource lives
  final String? location,

  /// The configuration of the managed resource group associated with the resource.
  final ManagedResourceGroupConfigurationResponse?
  managedResourceGroupConfiguration,

  /// The extended location (custom location) that represents the cluster manager's control plane location. This extended location is used when creating cluster and rack manifest resources.
  final ExtendedLocationResponse? managerExtendedLocation,

  /// The name of the resource
  final String? name,

  /// The provisioning state of the cluster manager.
  final String? provisioningState,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// Field deprecated, this value will no longer influence the cluster manager allocation process and will be removed in a future version. The size of the Azure virtual machines to use for hosting the cluster manager resource.
  final String? vmSize,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'analyticsWorkspaceId': ?analyticsWorkspaceId,
      'availabilityZones': ?availabilityZones,
      'azureApiVersion': ?azureApiVersion,
      'clusterVersions': ?switch (clusterVersions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ClusterAvailableVersionResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'detailedStatus': ?detailedStatus,
      'detailedStatusMessage': ?detailedStatusMessage,
      'etag': ?etag,
      'fabricControllerId': ?fabricControllerId,
      'id': ?id,
      'identity': ?identity?.toMap(),
      'location': ?location,
      'managedResourceGroupConfiguration': ?managedResourceGroupConfiguration
          ?.toMap(),
      'managerExtendedLocation': ?managerExtendedLocation?.toMap(),
      'name': ?name,
      'provisioningState': ?provisioningState,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'vmSize': ?vmSize,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      analyticsWorkspaceId: pulumi.decodeOptional(
        map['analyticsWorkspaceId'],
        pulumi.decodeString,
      ),
      availabilityZones: pulumi.decodeOptional(
        map['availabilityZones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      clusterVersions: pulumi.decodeOptional(
        map['clusterVersions'],
        (value) => pulumi.decodeObjectList(
          value,
          ClusterAvailableVersionResponse.fromMap,
        ),
      ),
      detailedStatus: pulumi.decodeOptional(
        map['detailedStatus'],
        pulumi.decodeString,
      ),
      detailedStatusMessage: pulumi.decodeOptional(
        map['detailedStatusMessage'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      fabricControllerId: pulumi.decodeOptional(
        map['fabricControllerId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        ManagedServiceIdentityResponse.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      managedResourceGroupConfiguration: pulumi.decodeNullableObject(
        map['managedResourceGroupConfiguration'],
        ManagedResourceGroupConfigurationResponse.fromMap,
      ),
      managerExtendedLocation: pulumi.decodeNullableObject(
        map['managerExtendedLocation'],
        ExtendedLocationResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      vmSize: pulumi.decodeOptional(map['vmSize'], pulumi.decodeString),
    );
  }
}
