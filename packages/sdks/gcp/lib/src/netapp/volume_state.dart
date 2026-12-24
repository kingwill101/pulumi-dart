// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'volume_backup_config.dart';
import 'volume_block_device.dart';
import 'volume_cache_parameters.dart';
import 'volume_export_policy.dart';
import 'volume_hybrid_replication_parameters.dart';
import 'volume_large_capacity_config.dart';
import 'volume_mount_option.dart';
import 'volume_restore_parameters.dart';
import 'volume_snapshot_policy.dart';
import 'volume_tiering_policy.dart';

/// Input properties used for looking up and filtering Volume resources.
class const VolumeState({
  /// Reports the resource name of the Active Directory policy being used. Inherited from storage pool.
  final pulumi.Input<String?>? activeDirectory,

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
  final pulumi.Input<String?>? capacityGib,

  /// Output only. Size of the volume cold tier data in GiB.
  final pulumi.Input<String?>? coldTierSizeGib,

  /// Create time of the volume. A timestamp in RFC3339 UTC "Zulu" format. Examples: "2023-06-22T09:13:01.617Z".
  final pulumi.Input<String?>? createTime,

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

  /// All of labels (key/value pairs) present on the resource in GCP, including the labels configured through Pulumi, other clients and services.
  final pulumi.Input<Map<String, String>?>? effectiveLabels,

  /// Reports the data-at-rest encryption type of the volume. Inherited from storage pool.
  final pulumi.Input<String?>? encryptionType,

  /// Export policy of the volume for NFSV3 and/or NFSV4.1 access.
  /// Structure is documented below.
  final pulumi.Input<VolumeExportPolicy?>? exportPolicy,

  /// Indicates whether the volume is part of a volume replication relationship.
  final pulumi.Input<bool?>? hasReplication,

  /// Total hot tier data rounded down to the nearest GiB used by the volume. This field is only used for flex Service Level
  final pulumi.Input<String?>? hotTierSizeUsedGib,

  /// [Volume migration](https://docs.cloud.google.com/netapp/volumes/docs/migrate/ontap/overview) and
  /// [external replication](https://docs.cloud.google.com/netapp/volumes/docs/protect-data/replicate-ontap/overview)
  /// are two types of Hybrid Replication. This parameter block specifies the parameters for a hybrid replication.
  /// Structure is documented below.
  final pulumi.Input<VolumeHybridReplicationParameters?>?
  hybridReplicationParameters,

  /// Flag indicating if the volume is a kerberos volume or not, export policy rules control kerberos security modes (krb5, krb5i, krb5p).
  final pulumi.Input<bool?>? kerberosEnabled,

  /// Reports the CMEK policy resurce name being used for volume encryption. Inherited from storage pool.
  final pulumi.Input<String?>? kmsConfig,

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

  /// Flag indicating if the volume is NFS LDAP enabled or not. Inherited from storage pool.
  final pulumi.Input<bool?>? ldapEnabled,

  /// Name of the pool location. Usually a region name, expect for some STANDARD service level pools which require a zone name.
  final pulumi.Input<String?>? location,

  /// Reports mount instructions for this volume.
  /// Structure is documented below.
  final pulumi.Input<List<VolumeMountOption>?>? mountOptions,

  /// Optional. Flag indicating if the volume will have an IP address per node for volumes supporting multiple IP endpoints.
  /// Only the volume with largeCapacity will be allowed to have multiple endpoints.
  final pulumi.Input<bool?>? multipleEndpoints,

  /// The name of the volume. Needs to be unique per location.
  final pulumi.Input<String?>? name,

  /// VPC network name with format: `projects/{{project}}/global/networks/{{network}}`. Inherited from storage pool.
  final pulumi.Input<String?>? network,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The protocol of the volume. Allowed combinations are `['NFSV3']`, `['NFSV4']`, `['SMB']`, `['NFSV3', 'NFSV4']`, `['SMB', 'NFSV3']` and `['SMB', 'NFSV4']`.
  /// Each value may be one of: `NFSV3`, `NFSV4`, `SMB`, `ISCSI`.
  final pulumi.Input<List<String>?>? protocols,

  /// Name of the Private Service Access allocated range. Inherited from storage pool.
  final pulumi.Input<String?>? psaRange,

  /// The combination of labels configured directly on the resource
  /// and default labels configured on the provider.
  final pulumi.Input<Map<String, String>?>? pulumiLabels,

  /// Specifies the replica zone for regional volume.
  final pulumi.Input<String?>? replicaZone,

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

  /// Service level of the volume. Inherited from storage pool. Supported values are : PREMIUM, EXTREME, STANDARD, FLEX.
  final pulumi.Input<String?>? serviceLevel,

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

  /// State of the volume.
  final pulumi.Input<String?>? state,

  /// State details of the volume.
  final pulumi.Input<String?>? stateDetails,

  /// Name of the storage pool to create the volume in. Pool needs enough spare capacity to accommodate the volume.
  final pulumi.Input<String?>? storagePool,

  /// Optional. Custom Performance Total Throughput of the pool (in MiB/s).
  final pulumi.Input<double?>? throughputMibps,

  /// Tiering policy for the volume.
  /// Structure is documented below.
  final pulumi.Input<VolumeTieringPolicy?>? tieringPolicy,

  /// Unix permission the mount point will be created with. Default is 0770. Applicable for UNIX security style volumes only.
  final pulumi.Input<String?>? unixPermissions,

  /// Used capacity of the volume (in GiB). This is computed periodically and it does not represent the realtime usage.
  final pulumi.Input<String?>? usedGib,

  /// Specifies the active zone for regional volume.
  final pulumi.Input<String?>? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeDirectory': ?activeDirectory,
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
      'capacityGib': ?capacityGib,
      'coldTierSizeGib': ?coldTierSizeGib,
      'createTime': ?createTime,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'effectiveLabels': ?effectiveLabels,
      'encryptionType': ?encryptionType,
      'exportPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            VolumeExportPolicy,
            Map<String, dynamic>
          >(exportPolicy, (value) => value.toMap()),
      'hasReplication': ?hasReplication,
      'hotTierSizeUsedGib': ?hotTierSizeUsedGib,
      'hybridReplicationParameters':
          ?pulumi.Input.mapOptionalInputValue<
            VolumeHybridReplicationParameters,
            Map<String, dynamic>
          >(hybridReplicationParameters, (value) => value.toMap()),
      'kerberosEnabled': ?kerberosEnabled,
      'kmsConfig': ?kmsConfig,
      'labels': ?labels,
      'largeCapacity': ?largeCapacity,
      'largeCapacityConfig':
          ?pulumi.Input.mapOptionalInputValue<
            VolumeLargeCapacityConfig,
            Map<String, dynamic>
          >(largeCapacityConfig, (value) => value.toMap()),
      'ldapEnabled': ?ldapEnabled,
      'location': ?location,
      'mountOptions':
          ?pulumi.Input.mapOptionalInputValue<
            List<VolumeMountOption>,
            List<Map<String, dynamic>>
          >(
            mountOptions,
            (value) =>
                pulumi.Input.encodeList<
                  VolumeMountOption,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'multipleEndpoints': ?multipleEndpoints,
      'name': ?name,
      'network': ?network,
      'project': ?project,
      'protocols': ?protocols,
      'psaRange': ?psaRange,
      'pulumiLabels': ?pulumiLabels,
      'replicaZone': ?replicaZone,
      'restoreParameters':
          ?pulumi.Input.mapOptionalInputValue<
            VolumeRestoreParameters,
            Map<String, dynamic>
          >(restoreParameters, (value) => value.toMap()),
      'restrictedActions': ?restrictedActions,
      'securityStyle': ?securityStyle,
      'serviceLevel': ?serviceLevel,
      'shareName': ?shareName,
      'smbSettings': ?smbSettings,
      'snapReserve': ?snapReserve,
      'snapshotDirectory': ?snapshotDirectory,
      'snapshotPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            VolumeSnapshotPolicy,
            Map<String, dynamic>
          >(snapshotPolicy, (value) => value.toMap()),
      'state': ?state,
      'stateDetails': ?stateDetails,
      'storagePool': ?storagePool,
      'throughputMibps': ?throughputMibps,
      'tieringPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            VolumeTieringPolicy,
            Map<String, dynamic>
          >(tieringPolicy, (value) => value.toMap()),
      'unixPermissions': ?unixPermissions,
      'usedGib': ?usedGib,
      'zone': ?zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activeDirectory: pulumi.decodeOptionalInput(
        map['activeDirectory'],
        pulumi.decodeString,
      ),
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
      capacityGib: pulumi.decodeOptionalInput(
        map['capacityGib'],
        pulumi.decodeString,
      ),
      coldTierSizeGib: pulumi.decodeOptionalInput(
        map['coldTierSizeGib'],
        pulumi.decodeString,
      ),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      effectiveLabels: pulumi.decodeOptionalInput(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      encryptionType: pulumi.decodeOptionalInput(
        map['encryptionType'],
        pulumi.decodeString,
      ),
      exportPolicy: pulumi.decodeOptionalObjectInput(
        map['exportPolicy'],
        VolumeExportPolicy.fromMap,
      ),
      hasReplication: pulumi.decodeOptionalInput(
        map['hasReplication'],
        pulumi.decodeBool,
      ),
      hotTierSizeUsedGib: pulumi.decodeOptionalInput(
        map['hotTierSizeUsedGib'],
        pulumi.decodeString,
      ),
      hybridReplicationParameters: pulumi.decodeOptionalObjectInput(
        map['hybridReplicationParameters'],
        VolumeHybridReplicationParameters.fromMap,
      ),
      kerberosEnabled: pulumi.decodeOptionalInput(
        map['kerberosEnabled'],
        pulumi.decodeBool,
      ),
      kmsConfig: pulumi.decodeOptionalInput(
        map['kmsConfig'],
        pulumi.decodeString,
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
      ldapEnabled: pulumi.decodeOptionalInput(
        map['ldapEnabled'],
        pulumi.decodeBool,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      mountOptions: pulumi.decodeOptionalInput(
        map['mountOptions'],
        (value) => pulumi.decodeObjectList(value, VolumeMountOption.fromMap),
      ),
      multipleEndpoints: pulumi.decodeOptionalInput(
        map['multipleEndpoints'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      network: pulumi.decodeOptionalInput(map['network'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      protocols: pulumi.decodeOptionalInput(
        map['protocols'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      psaRange: pulumi.decodeOptionalInput(
        map['psaRange'],
        pulumi.decodeString,
      ),
      pulumiLabels: pulumi.decodeOptionalInput(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      replicaZone: pulumi.decodeOptionalInput(
        map['replicaZone'],
        pulumi.decodeString,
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
      serviceLevel: pulumi.decodeOptionalInput(
        map['serviceLevel'],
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
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      stateDetails: pulumi.decodeOptionalInput(
        map['stateDetails'],
        pulumi.decodeString,
      ),
      storagePool: pulumi.decodeOptionalInput(
        map['storagePool'],
        pulumi.decodeString,
      ),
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
      usedGib: pulumi.decodeOptionalInput(map['usedGib'], pulumi.decodeString),
      zone: pulumi.decodeOptionalInput(map['zone'], pulumi.decodeString),
    );
  }
}
