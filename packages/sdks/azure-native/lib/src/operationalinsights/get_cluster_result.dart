// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'associated_workspace_response.dart';
import 'capacity_reservation_properties_response.dart';
import 'cluster_sku_response.dart';
import 'key_vault_properties_response.dart';
import 'managed_service_identity_response.dart';

/// Result data returned by getCluster.
class const GetClusterResult({
  /// The list of Log Analytics workspaces associated with the cluster
  final List<AssociatedWorkspaceResponse>? associatedWorkspaces,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The cluster's billing type.
  final String? billingType,

  /// Additional properties for capacity reservation
  final CapacityReservationPropertiesResponse? capacityReservationProperties,

  /// The ID associated with the cluster.
  final String? clusterId,

  /// The cluster creation time
  final String? createdDate,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// Resource's identity.
  final ManagedServiceIdentityResponse? identity,

  /// Sets whether the cluster will support availability zones. This can be set as true only in regions where Azure Data Explorer support Availability Zones. This Property can not be modified after cluster creation. Default value is 'true' if region supports Availability Zones.
  final bool? isAvailabilityZonesEnabled,

  /// Configures whether cluster will use double encryption. This Property can not be modified after cluster creation. Default value is 'true'
  final bool? isDoubleEncryptionEnabled,

  /// The associated key properties.
  final KeyVaultPropertiesResponse? keyVaultProperties,

  /// The last time the cluster was updated.
  final String? lastModifiedDate,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// The provisioning state of the cluster.
  final String? provisioningState,

  /// The sku properties.
  final ClusterSkuResponse? sku,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'associatedWorkspaces': ?switch (associatedWorkspaces) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            AssociatedWorkspaceResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'azureApiVersion': ?azureApiVersion,
      'billingType': ?billingType,
      'capacityReservationProperties': ?capacityReservationProperties?.toMap(),
      'clusterId': ?clusterId,
      'createdDate': ?createdDate,
      'id': ?id,
      'identity': ?identity?.toMap(),
      'isAvailabilityZonesEnabled': ?isAvailabilityZonesEnabled,
      'isDoubleEncryptionEnabled': ?isDoubleEncryptionEnabled,
      'keyVaultProperties': ?keyVaultProperties?.toMap(),
      'lastModifiedDate': ?lastModifiedDate,
      'location': ?location,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'sku': ?sku?.toMap(),
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      associatedWorkspaces: pulumi.decodeOptional(
        map['associatedWorkspaces'],
        (value) =>
            pulumi.decodeObjectList(value, AssociatedWorkspaceResponse.fromMap),
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      billingType: pulumi.decodeOptional(
        map['billingType'],
        pulumi.decodeString,
      ),
      capacityReservationProperties: pulumi.decodeNullableObject(
        map['capacityReservationProperties'],
        CapacityReservationPropertiesResponse.fromMap,
      ),
      clusterId: pulumi.decodeOptional(map['clusterId'], pulumi.decodeString),
      createdDate: pulumi.decodeOptional(
        map['createdDate'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        ManagedServiceIdentityResponse.fromMap,
      ),
      isAvailabilityZonesEnabled: pulumi.decodeOptional(
        map['isAvailabilityZonesEnabled'],
        pulumi.decodeBool,
      ),
      isDoubleEncryptionEnabled: pulumi.decodeOptional(
        map['isDoubleEncryptionEnabled'],
        pulumi.decodeBool,
      ),
      keyVaultProperties: pulumi.decodeNullableObject(
        map['keyVaultProperties'],
        KeyVaultPropertiesResponse.fromMap,
      ),
      lastModifiedDate: pulumi.decodeOptional(
        map['lastModifiedDate'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeNullableObject(map['sku'], ClusterSkuResponse.fromMap),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
