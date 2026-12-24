// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'api_entity_reference_response.dart';
import 'restore_point_instance_view_response.dart';
import 'restore_point_source_metadata_response.dart';
import 'system_data_response.dart';

/// Result data returned by getRestorePoint.
class const GetRestorePointResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// ConsistencyMode of the RestorePoint. Can be specified in the input while creating a restore point. For now, only CrashConsistent is accepted as a valid input. Please refer to https://aka.ms/RestorePoints for more details.
  final String? consistencyMode,

  /// List of disk resource ids that the customer wishes to exclude from the restore point. If no disks are specified, all disks will be included.
  final List<ApiEntityReferenceResponse>? excludeDisks,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The restore point instance view.
  final RestorePointInstanceViewResponse? instanceView,

  /// The name of the resource
  final String? name,

  /// Gets the provisioning state of the restore point.
  final String? provisioningState,

  /// Gets the details of the VM captured at the time of the restore point creation.
  final RestorePointSourceMetadataResponse? sourceMetadata,

  /// Resource Id of the source restore point from which a copy needs to be created.
  final ApiEntityReferenceResponse? sourceRestorePoint,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Gets the creation time of the restore point.
  final String? timeCreated,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'consistencyMode': ?consistencyMode,
      'excludeDisks': ?switch (excludeDisks) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ApiEntityReferenceResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'instanceView': ?instanceView?.toMap(),
      'name': ?name,
      'provisioningState': ?provisioningState,
      'sourceMetadata': ?sourceMetadata?.toMap(),
      'sourceRestorePoint': ?sourceRestorePoint?.toMap(),
      'systemData': ?systemData?.toMap(),
      'timeCreated': ?timeCreated,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      consistencyMode: pulumi.decodeOptional(
        map['consistencyMode'],
        pulumi.decodeString,
      ),
      excludeDisks: pulumi.decodeOptional(
        map['excludeDisks'],
        (value) =>
            pulumi.decodeObjectList(value, ApiEntityReferenceResponse.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      instanceView: pulumi.decodeNullableObject(
        map['instanceView'],
        RestorePointInstanceViewResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      sourceMetadata: pulumi.decodeNullableObject(
        map['sourceMetadata'],
        RestorePointSourceMetadataResponse.fromMap,
      ),
      sourceRestorePoint: pulumi.decodeNullableObject(
        map['sourceRestorePoint'],
        ApiEntityReferenceResponse.fromMap,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      timeCreated: pulumi.decodeOptional(
        map['timeCreated'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
