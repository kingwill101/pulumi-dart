// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'iscsi_target_info_response.dart';
import 'managed_by_info_response.dart';
import 'source_creation_data_response.dart';
import 'system_data_response.dart';

/// Result data returned by getVolume.
class const GetVolumeResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// State of the operation on the resource.
  final SourceCreationDataResponse? creationData,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// Parent resource information.
  final ManagedByInfoResponse? managedBy,

  /// The name of the resource
  final String? name,

  /// State of the operation on the resource.
  final String? provisioningState,

  /// Volume size.
  final double? sizeGiB,

  /// Storage target information
  final IscsiTargetInfoResponse? storageTarget,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// Unique Id of the volume in GUID format
  final String? volumeId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'creationData': ?creationData?.toMap(),
      'id': ?id,
      'managedBy': ?managedBy?.toMap(),
      'name': ?name,
      'provisioningState': ?provisioningState,
      'sizeGiB': ?sizeGiB,
      'storageTarget': ?storageTarget?.toMap(),
      'systemData': ?systemData?.toMap(),
      'type': ?type,
      'volumeId': ?volumeId,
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
        SourceCreationDataResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      managedBy: pulumi.decodeNullableObject(
        map['managedBy'],
        ManagedByInfoResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      sizeGiB: pulumi.decodeOptional(map['sizeGiB'], pulumi.decodeNumber),
      storageTarget: pulumi.decodeNullableObject(
        map['storageTarget'],
        IscsiTargetInfoResponse.fromMap,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      volumeId: pulumi.decodeOptional(map['volumeId'], pulumi.decodeString),
    );
  }
}
