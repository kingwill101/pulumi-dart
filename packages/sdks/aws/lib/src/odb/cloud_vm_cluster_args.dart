// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cloud_vm_cluster_data_collection_options.dart';
import 'cloud_vm_cluster_timeouts.dart';

/// {@template pulumi_odb_cloud_vm_cluster_cloud_vm_cluster_args_doc}
/// The set of arguments for CloudVmCluster.
/// {@endtemplate}
/// {@macro pulumi_odb_cloud_vm_cluster_cloud_vm_cluster_args_doc}
class const CloudVmClusterArgs({
  /// ARN of the Exadata infrastructure for this VM cluster. Changing this will create a new resource. Either the combination of cloudExadataInfrastructureId and odbNetworkId or cloudExadataInfrastructureArn and odbNetworkArn must be used.
  final pulumi.Input<String?>? cloudExadataInfrastructureArn,

  /// Unique identifier of the Exadata infrastructure for this VM cluster. Changing this will create a new resource. Either the combination of cloudExadataInfrastructureId and odbNetworkId or cloudExadataInfrastructureArn and odbNetworkArn must be used.
  final pulumi.Input<String?>? cloudExadataInfrastructureId,

  /// Name of the Grid Infrastructure (GI) cluster. Changing this will create a new resource.
  final pulumi.Input<String?>? clusterName,

  /// Number of CPU cores to enable on the VM cluster. Changing this will create a new resource.
  required final pulumi.Input<int> cpuCoreCount,

  /// Set of preferences for the various diagnostic collection options for the VM cluster. See `dataCollectionOptions` Block below. Changing this will create a new resource.
  required final pulumi.Input<CloudVmClusterDataCollectionOptions>
  dataCollectionOptions,

  /// Size of the data disk group, in terabytes (TBs), to allocate for the VM cluster. Changing this will create a new resource.
  required final pulumi.Input<double> dataStorageSizeInTbs,

  /// Amount of local node storage, in gigabytes (GBs), to allocate for the VM cluster. Changing this will create a new resource.
  final pulumi.Input<int?>? dbNodeStorageSizeInGbs,

  /// List of database servers for the VM cluster. Changing this will create a new resource.
  required final pulumi.Input<List<String>> dbServers,

  /// User-friendly name for the VM cluster. Changing this will create a new resource.
  required final pulumi.Input<String> displayName,

  /// Valid Oracle Grid Infrastructure (GI) software version. To get valid values, use the ListGiVersions operation for the Exadata infrastructure shape. Example: `19.0.0.0`. Changing this creates a new resource. Prefer to provide `odb:input_gi_version` tag. If `odb:input_gi_version` tag is provided, its value must exactly match `giVersion`, otherwise Terraform returns an error. See the `With GI Version Tag` example above.
  required final pulumi.Input<String> giVersion,

  /// Host name prefix for the VM cluster. Constraints: - Can't be "localhost" or "hostname". - Can't contain "-version". - Maximum length of the combined hostname and domain is 63 characters. - Hostname must be unique within the subnet. Changing this will create a new resource.
  required final pulumi.Input<String> hostnamePrefix,

  /// Whether to enable database backups to local Exadata storage for the VM cluster. Changing this will create a new resource.
  final pulumi.Input<bool?>? isLocalBackupEnabled,

  /// Whether to create a sparse disk group for the VM cluster. Changing this will create a new resource.
  final pulumi.Input<bool?>? isSparseDiskgroupEnabled,

  /// Oracle license model to apply to the VM cluster. Default: LICENSE_INCLUDED. Changing this will create a new resource.
  final pulumi.Input<String?>? licenseModel,

  /// Amount of memory, in gigabytes (GBs), to allocate for the VM cluster. Changing this will create a new resource.
  final pulumi.Input<int?>? memorySizeInGbs,

  /// ARN of the ODB network for the VM cluster. Changing this will create a new resource. Either the combination of cloudExadataInfrastructureId and odbNetworkId or cloudExadataInfrastructureArn and odbNetworkArn must be used.
  final pulumi.Input<String?>? odbNetworkArn,

  /// Unique identifier of the ODB network for the VM cluster. Changing this will create a new resource. Either the combination of cloudExadataInfrastructureId and odbNetworkId or cloudExadataInfrastructureArn and odbNetworkArn must be used.
  final pulumi.Input<String?>? odbNetworkId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Port number for TCP connections to the single client access name (SCAN) listener. Valid values: 1024–8999, except 2484, 6100, 6200, 7060, 7070, 7085, and 7879. Default: 1521. Changing this will create a new resource.
  final pulumi.Input<int?>? scanListenerPortTcp,

  /// Public key portion of one or more key pairs used for SSH access to the VM cluster. Changing this will create a new resource.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<List<String>> sshPublicKeys,

  /// Map of tags to assign to the exadata infrastructure. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<CloudVmClusterTimeouts?>? timeouts,

  /// Configured time zone of the VM cluster. Changing this will create a new resource.
  final pulumi.Input<String?>? timezone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudExadataInfrastructureArn': ?cloudExadataInfrastructureArn,
      'cloudExadataInfrastructureId': ?cloudExadataInfrastructureId,
      'clusterName': ?clusterName,
      'cpuCoreCount': cpuCoreCount,
      'dataCollectionOptions':
          pulumi.Input.mapInputValue<
            CloudVmClusterDataCollectionOptions,
            Map<String, dynamic>
          >(dataCollectionOptions, (value) => value.toMap()),
      'dataStorageSizeInTbs': dataStorageSizeInTbs,
      'dbNodeStorageSizeInGbs': ?dbNodeStorageSizeInGbs,
      'dbServers': dbServers,
      'displayName': displayName,
      'giVersion': giVersion,
      'hostnamePrefix': hostnamePrefix,
      'isLocalBackupEnabled': ?isLocalBackupEnabled,
      'isSparseDiskgroupEnabled': ?isSparseDiskgroupEnabled,
      'licenseModel': ?licenseModel,
      'memorySizeInGbs': ?memorySizeInGbs,
      'odbNetworkArn': ?odbNetworkArn,
      'odbNetworkId': ?odbNetworkId,
      'region': ?region,
      'scanListenerPortTcp': ?scanListenerPortTcp,
      'sshPublicKeys': sshPublicKeys,
      'tags': ?tags,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            CloudVmClusterTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'timezone': ?timezone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudExadataInfrastructureArn: pulumi.decodeOptionalInput(
        map['cloudExadataInfrastructureArn'],
        pulumi.decodeString,
      ),
      cloudExadataInfrastructureId: pulumi.decodeOptionalInput(
        map['cloudExadataInfrastructureId'],
        pulumi.decodeString,
      ),
      clusterName: pulumi.decodeOptionalInput(
        map['clusterName'],
        pulumi.decodeString,
      ),
      cpuCoreCount: pulumi.decodeInput(map['cpuCoreCount'], pulumi.decodeInt),
      dataCollectionOptions: pulumi.decodeObjectInput(
        map['dataCollectionOptions'],
        CloudVmClusterDataCollectionOptions.fromMap,
      ),
      dataStorageSizeInTbs: pulumi.decodeInput(
        map['dataStorageSizeInTbs'],
        pulumi.decodeNumber,
      ),
      dbNodeStorageSizeInGbs: pulumi.decodeOptionalInput(
        map['dbNodeStorageSizeInGbs'],
        pulumi.decodeInt,
      ),
      dbServers: pulumi.decodeInput(
        map['dbServers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      giVersion: pulumi.decodeInput(map['giVersion'], pulumi.decodeString),
      hostnamePrefix: pulumi.decodeInput(
        map['hostnamePrefix'],
        pulumi.decodeString,
      ),
      isLocalBackupEnabled: pulumi.decodeOptionalInput(
        map['isLocalBackupEnabled'],
        pulumi.decodeBool,
      ),
      isSparseDiskgroupEnabled: pulumi.decodeOptionalInput(
        map['isSparseDiskgroupEnabled'],
        pulumi.decodeBool,
      ),
      licenseModel: pulumi.decodeOptionalInput(
        map['licenseModel'],
        pulumi.decodeString,
      ),
      memorySizeInGbs: pulumi.decodeOptionalInput(
        map['memorySizeInGbs'],
        pulumi.decodeInt,
      ),
      odbNetworkArn: pulumi.decodeOptionalInput(
        map['odbNetworkArn'],
        pulumi.decodeString,
      ),
      odbNetworkId: pulumi.decodeOptionalInput(
        map['odbNetworkId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      scanListenerPortTcp: pulumi.decodeOptionalInput(
        map['scanListenerPortTcp'],
        pulumi.decodeInt,
      ),
      sshPublicKeys: pulumi.decodeInput(
        map['sshPublicKeys'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        CloudVmClusterTimeouts.fromMap,
      ),
      timezone: pulumi.decodeOptionalInput(
        map['timezone'],
        pulumi.decodeString,
      ),
    );
  }
}
