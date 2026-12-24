// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'restore_workload_compute_instance_restore_properties.dart';
import 'restore_workload_compute_instance_target_environment.dart';
import 'restore_workload_disk_restore_properties.dart';
import 'restore_workload_disk_target_environment.dart';
import 'restore_workload_region_disk_target_environment.dart';
import 'restore_workload_target_resource.dart';

/// Input properties used for looking up and filtering RestoreWorkload resources.
class const RestoreWorkloadState({
  /// Required. The ID of the backup to restore from.
  final pulumi.Input<String?>? backupId,

  /// Required. The ID of the backup vault.
  final pulumi.Input<String?>? backupVaultId,

  /// Optional. A field mask used to clear server-side default values during restore.
  final pulumi.Input<String?>? clearOverridesFieldMask,

  /// Optional. Compute Engine instance properties to be overridden during restore.
  /// Structure is documented below.
  final pulumi.Input<RestoreWorkloadComputeInstanceRestoreProperties?>?
  computeInstanceRestoreProperties,

  /// The destination environment for GCE VM restoration.
  /// Structure is documented below.
  final pulumi.Input<RestoreWorkloadComputeInstanceTargetEnvironment?>?
  computeInstanceTargetEnvironment,

  /// Required. The ID of the data source.
  final pulumi.Input<String?>? dataSourceId,

  /// Optional. If true (default), running terraform destroy will delete the live resource in GCP.
  /// If false, only the restore record is removed from the state, leaving the resource active.
  final pulumi.Input<bool?>? deleteRestoredInstance,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Optional. Disk properties to be overridden during restore.
  /// Structure is documented below.
  final pulumi.Input<RestoreWorkloadDiskRestoreProperties?>?
  diskRestoreProperties,

  /// The destination environment for zonal disk restoration.
  /// Structure is documented below.
  final pulumi.Input<RestoreWorkloadDiskTargetEnvironment?>?
  diskTargetEnvironment,

  /// Required. The location for the backup vault.
  final pulumi.Input<String?>? location,

  /// (Optional, Deprecated)
  /// The resource name of the backup instance.
  ///
  /// &gt; **Warning:** `name` is deprecated and will be removed in a future major release. The backup is identified by the parameters (location, backup_vault_id, data_source_id, backup_id).
  final pulumi.Input<String?>? name,

  /// The destination environment for regional disk restoration.
  /// Structure is documented below.
  final pulumi.Input<RestoreWorkloadRegionDiskTargetEnvironment?>?
  regionDiskTargetEnvironment,

  /// Optional. An optional request ID to identify requests. Specify a unique request ID
  /// so that if you must retry your request, the server will know to ignore
  /// the request if it has already been completed.
  final pulumi.Input<String?>? requestId,

  /// Output only. Details of the target resource created/modified as part of restore.
  /// Structure is documented below.
  final pulumi.Input<List<RestoreWorkloadTargetResource>?>? targetResources,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupId': ?backupId,
      'backupVaultId': ?backupVaultId,
      'clearOverridesFieldMask': ?clearOverridesFieldMask,
      'computeInstanceRestoreProperties':
          ?pulumi.Input.mapOptionalInputValue<
            RestoreWorkloadComputeInstanceRestoreProperties,
            Map<String, dynamic>
          >(computeInstanceRestoreProperties, (value) => value.toMap()),
      'computeInstanceTargetEnvironment':
          ?pulumi.Input.mapOptionalInputValue<
            RestoreWorkloadComputeInstanceTargetEnvironment,
            Map<String, dynamic>
          >(computeInstanceTargetEnvironment, (value) => value.toMap()),
      'dataSourceId': ?dataSourceId,
      'deleteRestoredInstance': ?deleteRestoredInstance,
      'deletionPolicy': ?deletionPolicy,
      'diskRestoreProperties':
          ?pulumi.Input.mapOptionalInputValue<
            RestoreWorkloadDiskRestoreProperties,
            Map<String, dynamic>
          >(diskRestoreProperties, (value) => value.toMap()),
      'diskTargetEnvironment':
          ?pulumi.Input.mapOptionalInputValue<
            RestoreWorkloadDiskTargetEnvironment,
            Map<String, dynamic>
          >(diskTargetEnvironment, (value) => value.toMap()),
      'location': ?location,
      'name': ?name,
      'regionDiskTargetEnvironment':
          ?pulumi.Input.mapOptionalInputValue<
            RestoreWorkloadRegionDiskTargetEnvironment,
            Map<String, dynamic>
          >(regionDiskTargetEnvironment, (value) => value.toMap()),
      'requestId': ?requestId,
      'targetResources':
          ?pulumi.Input.mapOptionalInputValue<
            List<RestoreWorkloadTargetResource>,
            List<Map<String, dynamic>>
          >(
            targetResources,
            (value) =>
                pulumi.Input.encodeList<
                  RestoreWorkloadTargetResource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupId: pulumi.decodeOptionalInput(
        map['backupId'],
        pulumi.decodeString,
      ),
      backupVaultId: pulumi.decodeOptionalInput(
        map['backupVaultId'],
        pulumi.decodeString,
      ),
      clearOverridesFieldMask: pulumi.decodeOptionalInput(
        map['clearOverridesFieldMask'],
        pulumi.decodeString,
      ),
      computeInstanceRestoreProperties: pulumi.decodeOptionalObjectInput(
        map['computeInstanceRestoreProperties'],
        RestoreWorkloadComputeInstanceRestoreProperties.fromMap,
      ),
      computeInstanceTargetEnvironment: pulumi.decodeOptionalObjectInput(
        map['computeInstanceTargetEnvironment'],
        RestoreWorkloadComputeInstanceTargetEnvironment.fromMap,
      ),
      dataSourceId: pulumi.decodeOptionalInput(
        map['dataSourceId'],
        pulumi.decodeString,
      ),
      deleteRestoredInstance: pulumi.decodeOptionalInput(
        map['deleteRestoredInstance'],
        pulumi.decodeBool,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      diskRestoreProperties: pulumi.decodeOptionalObjectInput(
        map['diskRestoreProperties'],
        RestoreWorkloadDiskRestoreProperties.fromMap,
      ),
      diskTargetEnvironment: pulumi.decodeOptionalObjectInput(
        map['diskTargetEnvironment'],
        RestoreWorkloadDiskTargetEnvironment.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      regionDiskTargetEnvironment: pulumi.decodeOptionalObjectInput(
        map['regionDiskTargetEnvironment'],
        RestoreWorkloadRegionDiskTargetEnvironment.fromMap,
      ),
      requestId: pulumi.decodeOptionalInput(
        map['requestId'],
        pulumi.decodeString,
      ),
      targetResources: pulumi.decodeOptionalInput(
        map['targetResources'],
        (value) => pulumi.decodeObjectList(
          value,
          RestoreWorkloadTargetResource.fromMap,
        ),
      ),
    );
  }
}
