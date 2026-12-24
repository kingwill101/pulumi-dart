// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'api_entity_reference.dart';
import 'restore_point_source_metadata.dart';

/// {@template pulumi_compute_restore_point_args_doc}
/// The set of arguments for RestorePoint.
/// {@endtemplate}
/// {@macro pulumi_compute_restore_point_args_doc}
class const RestorePointArgs({
  /// ConsistencyMode of the RestorePoint. Can be specified in the input while creating a restore point. For now, only CrashConsistent is accepted as a valid input. Please refer to https://aka.ms/RestorePoints for more details.
  final pulumi.Input<dynamic>? consistencyMode,

  /// List of disk resource ids that the customer wishes to exclude from the restore point. If no disks are specified, all disks will be included.
  final pulumi.Input<List<ApiEntityReference>?>? excludeDisks,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the restore point collection.
  required final pulumi.Input<String> restorePointCollectionName,

  /// The name of the restore point.
  final pulumi.Input<String?>? restorePointName,

  /// Gets the details of the VM captured at the time of the restore point creation.
  final pulumi.Input<RestorePointSourceMetadata?>? sourceMetadata,

  /// Resource Id of the source restore point from which a copy needs to be created.
  final pulumi.Input<ApiEntityReference?>? sourceRestorePoint,

  /// Gets the creation time of the restore point.
  final pulumi.Input<String?>? timeCreated,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'consistencyMode': ?consistencyMode,
      'excludeDisks':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApiEntityReference>,
            List<Map<String, dynamic>>
          >(
            excludeDisks,
            (value) =>
                pulumi.Input.encodeList<
                  ApiEntityReference,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceGroupName': resourceGroupName,
      'restorePointCollectionName': restorePointCollectionName,
      'restorePointName': ?restorePointName,
      'sourceMetadata':
          ?pulumi.Input.mapOptionalInputValue<
            RestorePointSourceMetadata,
            Map<String, dynamic>
          >(sourceMetadata, (value) => value.toMap()),
      'sourceRestorePoint':
          ?pulumi.Input.mapOptionalInputValue<
            ApiEntityReference,
            Map<String, dynamic>
          >(sourceRestorePoint, (value) => value.toMap()),
      'timeCreated': ?timeCreated,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      consistencyMode: pulumi.decodeOptionalInput(
        map['consistencyMode'],
        (value) => value,
      ),
      excludeDisks: pulumi.decodeOptionalInput(
        map['excludeDisks'],
        (value) => pulumi.decodeObjectList(value, ApiEntityReference.fromMap),
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      restorePointCollectionName: pulumi.decodeInput(
        map['restorePointCollectionName'],
        pulumi.decodeString,
      ),
      restorePointName: pulumi.decodeOptionalInput(
        map['restorePointName'],
        pulumi.decodeString,
      ),
      sourceMetadata: pulumi.decodeOptionalObjectInput(
        map['sourceMetadata'],
        RestorePointSourceMetadata.fromMap,
      ),
      sourceRestorePoint: pulumi.decodeOptionalObjectInput(
        map['sourceRestorePoint'],
        ApiEntityReference.fromMap,
      ),
      timeCreated: pulumi.decodeOptionalInput(
        map['timeCreated'],
        pulumi.decodeString,
      ),
    );
  }
}
