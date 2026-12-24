// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'creation_data_response.dart';
import 'managed_cluster_properties_for_snapshot_response.dart';
import 'system_data_response.dart';

/// Result data returned by getManagedClusterSnapshot.
class const GetManagedClusterSnapshotResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// CreationData to be used to specify the source resource ID to create this snapshot.
  final CreationDataResponse? creationData,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The geo-location where the resource lives
  final String? location,

  /// What the properties will be showed when getting managed cluster snapshot. Those properties are read-only.
  final ManagedClusterPropertiesForSnapshotResponse?
  managedClusterPropertiesReadOnly,

  /// The name of the resource
  final String? name,

  /// The type of a snapshot. The default is NodePool.
  final String? snapshotType,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'creationData': ?creationData?.toMap(),
      'id': ?id,
      'location': ?location,
      'managedClusterPropertiesReadOnly': ?managedClusterPropertiesReadOnly
          ?.toMap(),
      'name': ?name,
      'snapshotType': ?snapshotType,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      creationData: pulumi.decodeNullableObject(
        map['creationData'],
        CreationDataResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      managedClusterPropertiesReadOnly: pulumi.decodeNullableObject(
        map['managedClusterPropertiesReadOnly'],
        ManagedClusterPropertiesForSnapshotResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      snapshotType: pulumi.decodeOptional(
        map['snapshotType'],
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
    );
  }
}
