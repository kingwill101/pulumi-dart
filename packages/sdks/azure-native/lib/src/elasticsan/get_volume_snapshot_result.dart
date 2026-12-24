// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'snapshot_creation_data_response.dart';
import 'system_data_response.dart';

/// Result data returned by getVolumeSnapshot.
class const GetVolumeSnapshotResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Data used when creating a volume snapshot.
  final SnapshotCreationDataResponse? creationData,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The name of the resource
  final String? name,

  /// State of the operation on the resource.
  final String? provisioningState,

  /// Size of Source Volume
  final double? sourceVolumeSizeGiB,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// Source Volume Name of a snapshot
  final String? volumeName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'creationData': ?creationData?.toMap(),
      'id': ?id,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'sourceVolumeSizeGiB': ?sourceVolumeSizeGiB,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
      'volumeName': ?volumeName,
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
        SnapshotCreationDataResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      sourceVolumeSizeGiB: pulumi.decodeOptional(
        map['sourceVolumeSizeGiB'],
        pulumi.decodeNumber,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      volumeName: pulumi.decodeOptional(map['volumeName'], pulumi.decodeString),
    );
  }
}
