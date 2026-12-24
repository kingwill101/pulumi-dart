// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'volume_backup_config.dart';
import 'volume_block_device.dart';
import 'volume_cache_parameters.dart';
import 'volume_export_policy.dart';
import 'volume_hybrid_replication_parameters.dart';
import 'volume_large_capacity_config.dart';
import 'volume_restore_parameters.dart';
import 'volume_snapshot_policy.dart';
import 'volume_tiering_policy.dart';

/// {@template pulumi_netapp_volume_volume_args_doc}
/// The set of arguments for Volume.
/// {@endtemplate}
/// {@macro pulumi_netapp_volume_volume_args_doc}
class const VolumeArgs({
  /// Backup configuration for the volume.
  /// Structure is documented below.
  final pulumi.Input<VolumeBackupConfig?>? backupConfig,

  /// Block device represents the device(s) which are stored in the block volume.
  /// Currently, only one block device is permitted per Volume.
  /// Structure is documented below.
  final pulumi.Input<List<VolumeBlockDevice>?>? blockDevices,

  /// Cache parameters for the volume.
  /// Structure is documented below.
  final pulumi.Input<VolumeCacheParameters?>? cacheParameters,

  /// Capacity of the volume (in GiB).
  required final pulumi.Input<String> capacityGib,

  /// Policy to determine if the volume should be deleted forcefully.
  /// Volumes may have nested snapshot resources. Deleting such a volume will fail.
  /// Setting this parameter to FORCE will delete volumes including nested snapshots.
  ///
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", the command will behave as if set to "DEFAULT".
  ///
  /// Possible values: DEFAULT, FORCE, PREVENT, ABANDON, DELETE.
  final pulumi.Input<String?>? deletionPolicy,

  /// An optional description of this resource.
  final pulumi.Input<String?>? description,

  /// Export policy of the volume for NFSV3 and/or NFSV4.1 access.
  /// Structure is documented below.
  final pulumi.Input<VolumeExportPolicy?>? exportPolicy,

  /// [Volume migration](https://docs.cloud.google.com/netapp/volumes/docs/migrate/ontap/overview) and
  /// [external replication](https://docs.cloud.google.com/netapp/volumes/docs/protect-data/replicate-ontap/overview)
  /// are two types of Hybrid Replication. This parameter block specifies the parameters for a hybrid replication.
  /// Structure is documented below.
  final pulumi.Input<VolumeHybridReplicationParameters?>?
  hybridReplicationParameters,

  /// Flag indicating if the volume is a kerberos volume or not, export policy rules control kerberos security modes (krb5, krb5i, krb5p).
  final pulumi.Input<bool?>? kerberosEnabled,

  /// Labels as key value pairs. Example: `{ "owner": "Bob", "department": "finance", "purpose": "testing" }`.
  ///
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Optional. Flag indicating if the volume will be a large capacity volume or a regular volume.
  final pulumi.Input<bool?>? largeCapacity,

  /// Configuration for a Large Capacity Volume. A Large Capacity Volume
  /// supports sizes ranging from 12 TiB to 20 PiB, it is composed of multiple
  /// internal constituents, and must be created in a large capacity pool.
  /// Structure is documented below.
  final pulumi.Input<VolumeLargeCapacityConfig?>? largeCapacityConfig,

  /// Name of the pool location. Usually a region name, expect for some STANDARD service level pools which require a zone name.
  required final pulumi.Input<String> location,

  /// Optional. Flag indicating if the volume will have an IP address per node for volumes supporting multiple IP endpoints.
  /// Only the volume with largeCapacity will be allowed to have multiple endpoints.
  final pulumi.Input<bool?>? multipleEndpoints,

  /// The name of the volume. Needs to be unique per location.
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The protocol of the volume. Allowed combinations are `['NFSV3']`, `['NFSV4']`, `['SMB']`, `['NFSV3', 'NFSV4']`, `['SMB', 'NFSV3']` and `['SMB', 'NFSV4']`.
  /// Each value may be one of: `NFSV3`, `NFSV4`, `SMB`, `ISCSI`.
  required final pulumi.Input<List<String>> protocols,

  /// Used to create this volume from a snapshot (= cloning) or an backup.
  /// Structure is documented below.
  final pulumi.Input<VolumeRestoreParameters?>? restoreParameters,

  /// List of actions that are restricted on this volume.
  /// Each value may be one of: `DELETE`.
  final pulumi.Input<List<String>?>? restrictedActions,

  /// Security Style of the Volume. Use UNIX to use UNIX or NFSV4 ACLs for file permissions.
  /// Use NTFS to use NTFS ACLs for file permissions. Can only be set for volumes which use SMB together with NFS as protocol.
  /// Possible values are: `NTFS`, `UNIX`.
  final pulumi.Input<String?>? securityStyle,

  /// Share name (SMB) or export path (NFS) of the volume. Needs to be unique per location.
  final pulumi.Input<String?>? shareName,

  /// Settings for volumes with SMB access.
  /// Each value may be one of: `ENCRYPT_DATA`, `BROWSABLE`, `CHANGE_NOTIFY`, `NON_BROWSABLE`, `OPLOCKS`, `SHOW_SNAPSHOT`, `SHOW_PREVIOUS_VERSIONS`, `ACCESS_BASED_ENUMERATION`, `CONTINUOUSLY_AVAILABLE`.
  final pulumi.Input<List<String>?>? smbSettings,

  /// Optional. Snap_reserve specifies percentage of volume storage reserved for
  /// snapshot storage. Default is 0 percent.
  final pulumi.Input<double?>? snapReserve,

  /// If enabled, a NFS volume will contain a read-only .snapshot directory which provides access to each of the volume's snapshots. Will enable "Previous Versions" support for SMB.
  final pulumi.Input<bool?>? snapshotDirectory,

  /// Snapshot policy defines the schedule for automatic snapshot creation.
  /// To disable automatic snapshot creation you have to remove the whole snapshotPolicy block.
  /// Structure is documented below.
  final pulumi.Input<VolumeSnapshotPolicy?>? snapshotPolicy,

  /// Name of the storage pool to create the volume in. Pool needs enough spare capacity to accommodate the volume.
  required final pulumi.Input<String> storagePool,

  /// Optional. Custom Performance Total Throughput of the pool (in MiB/s).
  final pulumi.Input<double?>? throughputMibps,

  /// Tiering policy for the volume.
  /// Structure is documented below.
  final pulumi.Input<VolumeTieringPolicy?>? tieringPolicy,

  /// Unix permission the mount point will be created with. Default is 0770. Applicable for UNIX security style volumes only.
  final pulumi.Input<String?>? unixPermissions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupConfig':
          ?pulumi.Input.mapOptionalInputValue<
            VolumeBackupConfig,
            Map<String, dynamic>
          >(backupConfig, (value) => value.toMap()),
      'blockDevices':
          ?pulumi.Input.mapOptionalInputValue<
            List<VolumeBlockDevice>,
            List<Map<String, dynamic>>
          >(
            blockDevices,
            (value) =>
                pulumi.Input.encodeList<
                  VolumeBlockDevice,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'cacheParameters':
          ?pulumi.Input.mapOptionalInputValue<
            VolumeCacheParameters,
            Map<String, dynamic>
          >(cacheParameters, (value) => value.toMap()),
      'capacityGib': capacityGib,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'exportPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            VolumeExportPolicy,
            Map<String, dynamic>
          >(exportPolicy, (value) => value.toMap()),
      'hybridReplicationParameters':
          ?pulumi.Input.mapOptionalInputValue<
            VolumeHybridReplicationParameters,
            Map<String, dynamic>
          >(hybridReplicationParameters, (value) => value.toMap()),
      'kerberosEnabled': ?kerberosEnabled,
      'labels': ?labels,
      'largeCapacity': ?largeCapacity,
      'largeCapacityConfig':
          ?pulumi.Input.mapOptionalInputValue<
            VolumeLargeCapacityConfig,
            Map<String, dynamic>
          >(largeCapacityConfig, (value) => value.toMap()),
      'location': location,
      'multipleEndpoints': ?multipleEndpoints,
      'name': ?name,
      'project': ?project,
      'protocols': protocols,
      'restoreParameters':
          ?pulumi.Input.mapOptionalInputValue<
            VolumeRestoreParameters,
            Map<String, dynamic>
          >(restoreParameters, (value) => value.toMap()),
      'restrictedActions': ?restrictedActions,
      'securityStyle': ?securityStyle,
      'shareName': ?shareName,
      'smbSettings': ?smbSettings,
      'snapReserve': ?snapReserve,
      'snapshotDirectory': ?snapshotDirectory,
      'snapshotPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            VolumeSnapshotPolicy,
            Map<String, dynamic>
          >(snapshotPolicy, (value) => value.toMap()),
      'storagePool': storagePool,
      'throughputMibps': ?throughputMibps,
      'tieringPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            VolumeTieringPolicy,
            Map<String, dynamic>
          >(tieringPolicy, (value) => value.toMap()),
      'unixPermissions': ?unixPermissions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupConfig: pulumi.decodeOptionalObjectInput(
        map['backupConfig'],
        VolumeBackupConfig.fromMap,
      ),
      blockDevices: pulumi.decodeOptionalInput(
        map['blockDevices'],
        (value) => pulumi.decodeObjectList(value, VolumeBlockDevice.fromMap),
      ),
      cacheParameters: pulumi.decodeOptionalObjectInput(
        map['cacheParameters'],
        VolumeCacheParameters.fromMap,
      ),
      capacityGib: pulumi.decodeInput(map['capacityGib'], pulumi.decodeString),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      exportPolicy: pulumi.decodeOptionalObjectInput(
        map['exportPolicy'],
        VolumeExportPolicy.fromMap,
      ),
      hybridReplicationParameters: pulumi.decodeOptionalObjectInput(
        map['hybridReplicationParameters'],
        VolumeHybridReplicationParameters.fromMap,
      ),
      kerberosEnabled: pulumi.decodeOptionalInput(
        map['kerberosEnabled'],
        pulumi.decodeBool,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      largeCapacity: pulumi.decodeOptionalInput(
        map['largeCapacity'],
        pulumi.decodeBool,
      ),
      largeCapacityConfig: pulumi.decodeOptionalObjectInput(
        map['largeCapacityConfig'],
        VolumeLargeCapacityConfig.fromMap,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      multipleEndpoints: pulumi.decodeOptionalInput(
        map['multipleEndpoints'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      protocols: pulumi.decodeInput(
        map['protocols'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      restoreParameters: pulumi.decodeOptionalObjectInput(
        map['restoreParameters'],
        VolumeRestoreParameters.fromMap,
      ),
      restrictedActions: pulumi.decodeOptionalInput(
        map['restrictedActions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      securityStyle: pulumi.decodeOptionalInput(
        map['securityStyle'],
        pulumi.decodeString,
      ),
      shareName: pulumi.decodeOptionalInput(
        map['shareName'],
        pulumi.decodeString,
      ),
      smbSettings: pulumi.decodeOptionalInput(
        map['smbSettings'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      snapReserve: pulumi.decodeOptionalInput(
        map['snapReserve'],
        pulumi.decodeNumber,
      ),
      snapshotDirectory: pulumi.decodeOptionalInput(
        map['snapshotDirectory'],
        pulumi.decodeBool,
      ),
      snapshotPolicy: pulumi.decodeOptionalObjectInput(
        map['snapshotPolicy'],
        VolumeSnapshotPolicy.fromMap,
      ),
      storagePool: pulumi.decodeInput(map['storagePool'], pulumi.decodeString),
      throughputMibps: pulumi.decodeOptionalInput(
        map['throughputMibps'],
        pulumi.decodeNumber,
      ),
      tieringPolicy: pulumi.decodeOptionalObjectInput(
        map['tieringPolicy'],
        VolumeTieringPolicy.fromMap,
      ),
      unixPermissions: pulumi.decodeOptionalInput(
        map['unixPermissions'],
        pulumi.decodeString,
      ),
    );
  }
}
