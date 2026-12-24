// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'api_entity_reference_response.dart';
import 'restore_point_instance_view_response.dart';
import 'restore_point_source_metadata_response.dart';
import 'system_data_response.dart';

/// Restore Point details.
class const RestorePointResponse({
  /// ConsistencyMode of the RestorePoint. Can be specified in the input while creating a restore point. For now, only CrashConsistent is accepted as a valid input. Please refer to https://aka.ms/RestorePoints for more details.
  final pulumi.Input<String?>? consistencyMode,

  /// List of disk resource ids that the customer wishes to exclude from the restore point. If no disks are specified, all disks will be included.
  final pulumi.Input<List<ApiEntityReferenceResponse>?>? excludeDisks,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  required final pulumi.Input<String> id,

  /// The restore point instance view.
  required final pulumi.Input<RestorePointInstanceViewResponse> instanceView,

  /// The name of the resource
  required final pulumi.Input<String> name,

  /// Gets the provisioning state of the restore point.
  required final pulumi.Input<String> provisioningState,

  /// Gets the details of the VM captured at the time of the restore point creation.
  final pulumi.Input<RestorePointSourceMetadataResponse?>? sourceMetadata,

  /// Resource Id of the source restore point from which a copy needs to be created.
  final pulumi.Input<ApiEntityReferenceResponse?>? sourceRestorePoint,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  required final pulumi.Input<SystemDataResponse> systemData,

  /// Gets the creation time of the restore point.
  final pulumi.Input<String?>? timeCreated,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'consistencyMode': ?consistencyMode,
      'excludeDisks':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApiEntityReferenceResponse>,
            List<Map<String, dynamic>>
          >(
            excludeDisks,
            (value) =>
                pulumi.Input.encodeList<
                  ApiEntityReferenceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'id': id,
      'instanceView':
          pulumi.Input.mapInputValue<
            RestorePointInstanceViewResponse,
            Map<String, dynamic>
          >(instanceView, (value) => value.toMap()),
      'name': name,
      'provisioningState': provisioningState,
      'sourceMetadata':
          ?pulumi.Input.mapOptionalInputValue<
            RestorePointSourceMetadataResponse,
            Map<String, dynamic>
          >(sourceMetadata, (value) => value.toMap()),
      'sourceRestorePoint':
          ?pulumi.Input.mapOptionalInputValue<
            ApiEntityReferenceResponse,
            Map<String, dynamic>
          >(sourceRestorePoint, (value) => value.toMap()),
      'systemData':
          pulumi.Input.mapInputValue<SystemDataResponse, Map<String, dynamic>>(
            systemData,
            (value) => value.toMap(),
          ),
      'timeCreated': ?timeCreated,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      consistencyMode: pulumi.decodeOptionalInput(
        map['consistencyMode'],
        pulumi.decodeString,
      ),
      excludeDisks: pulumi.decodeOptionalInput(
        map['excludeDisks'],
        (value) =>
            pulumi.decodeObjectList(value, ApiEntityReferenceResponse.fromMap),
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      instanceView: pulumi.decodeObjectInput(
        map['instanceView'],
        RestorePointInstanceViewResponse.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      sourceMetadata: pulumi.decodeOptionalObjectInput(
        map['sourceMetadata'],
        RestorePointSourceMetadataResponse.fromMap,
      ),
      sourceRestorePoint: pulumi.decodeOptionalObjectInput(
        map['sourceRestorePoint'],
        ApiEntityReferenceResponse.fromMap,
      ),
      systemData: pulumi.decodeObjectInput(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      timeCreated: pulumi.decodeOptionalInput(
        map['timeCreated'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
