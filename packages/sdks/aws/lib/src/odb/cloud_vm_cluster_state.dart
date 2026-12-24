// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cloud_vm_cluster_data_collection_options.dart';
import 'cloud_vm_cluster_iorm_config_cache.dart';
import 'cloud_vm_cluster_timeouts.dart';

/// Input properties used for looking up and filtering CloudVmCluster resources.
class const CloudVmClusterState({
  /// ARN for the cloud vm cluster.
  final pulumi.Input<String?>? arn,

  /// ARN of the Exadata infrastructure for this VM cluster. Changing this will create a new resource. Either the combination of cloudExadataInfrastructureId and odbNetworkId or cloudExadataInfrastructureArn and odbNetworkArn must be used.
  final pulumi.Input<String?>? cloudExadataInfrastructureArn,

  /// Unique identifier of the Exadata infrastructure for this VM cluster. Changing this will create a new resource. Either the combination of cloudExadataInfrastructureId and odbNetworkId or cloudExadataInfrastructureArn and odbNetworkArn must be used.
  final pulumi.Input<String?>? cloudExadataInfrastructureId,

  /// Name of the Grid Infrastructure (GI) cluster. Changing this will create a new resource.
  final pulumi.Input<String?>? clusterName,

  /// Compute model used when the instance is created or cloned — either ECPU or OCPU. ECPU is a virtualized compute unit; OCPU is a physical processor core with hyper-threading.
  final pulumi.Input<String?>? computeModel,

  /// Number of CPU cores to enable on the VM cluster. Changing this will create a new resource.
  final pulumi.Input<int?>? cpuCoreCount,

  /// Timestamp when the VM cluster was created.
  final pulumi.Input<String?>? createdAt,

  /// Set of preferences for the various diagnostic collection options for the VM cluster. See `dataCollectionOptions` Block below. Changing this will create a new resource.
  final pulumi.Input<CloudVmClusterDataCollectionOptions?>?
  dataCollectionOptions,

  /// Size of the data disk group, in terabytes (TBs), to allocate for the VM cluster. Changing this will create a new resource.
  final pulumi.Input<double?>? dataStorageSizeInTbs,

  /// Amount of local node storage, in gigabytes (GBs), to allocate for the VM cluster. Changing this will create a new resource.
  final pulumi.Input<int?>? dbNodeStorageSizeInGbs,

  /// List of database servers for the VM cluster. Changing this will create a new resource.
  final pulumi.Input<List<String>?>? dbServers,

  /// Type of redundancy for the VM cluster: NORMAL (2-way) or HIGH (3-way).
  final pulumi.Input<String?>? diskRedundancy,

  /// User-friendly name for the VM cluster. Changing this will create a new resource.
  final pulumi.Input<String?>? displayName,

  /// Domain name associated with the VM cluster.
  final pulumi.Input<String?>? domain,

  /// Valid Oracle Grid Infrastructure (GI) software version. To get valid values, use the ListGiVersions operation for the Exadata infrastructure shape. Example: `19.0.0.0`. Changing this creates a new resource. Prefer to provide `odb:input_gi_version` tag. If `odb:input_gi_version` tag is provided, its value must exactly match `giVersion`, otherwise Terraform returns an error. See the `With GI Version Tag` example above.
  final pulumi.Input<String?>? giVersion,

  /// Complete software version of Oracle Grid Infrastructure (GI).
  final pulumi.Input<String?>? giVersionComputed,

  /// Host name prefix for the VM cluster. Constraints: - Can't be "localhost" or "hostname". - Can't contain "-version". - Maximum length of the combined hostname and domain is 63 characters. - Hostname must be unique within the subnet. Changing this will create a new resource.
  final pulumi.Input<String?>? hostnamePrefix,

  /// Host name for the VM cluster. Constraints: - Can't be "localhost" or "hostname". - Can't contain "-version". - Maximum length of the combined hostname and domain is 63 characters. - Hostname must be unique within the subnet.
  final pulumi.Input<String?>? hostnamePrefixComputed,

  /// Exadata IORM (I/O Resource Manager) configuration cache details for the VM cluster. See `iormConfigCache` Block below.
  final pulumi.Input<List<CloudVmClusterIormConfigCache>?>? iormConfigCaches,

  /// Whether to enable database backups to local Exadata storage for the VM cluster. Changing this will create a new resource.
  final pulumi.Input<bool?>? isLocalBackupEnabled,

  /// Whether to create a sparse disk group for the VM cluster. Changing this will create a new resource.
  final pulumi.Input<bool?>? isSparseDiskgroupEnabled,

  /// OCID of the most recent maintenance update history entry.
  final pulumi.Input<String?>? lastUpdateHistoryEntryId,

  /// Oracle license model to apply to the VM cluster. Default: LICENSE_INCLUDED. Changing this will create a new resource.
  final pulumi.Input<String?>? licenseModel,

  /// Listener port number configured on the VM cluster.
  final pulumi.Input<int?>? listenerPort,

  /// Amount of memory, in gigabytes (GBs), to allocate for the VM cluster. Changing this will create a new resource.
  final pulumi.Input<int?>? memorySizeInGbs,

  /// Total number of nodes in the VM cluster.
  final pulumi.Input<int?>? nodeCount,

  /// Name of the OCI resource anchor associated with the VM cluster.
  final pulumi.Input<String?>? ociResourceAnchorName,

  /// HTTPS link to the VM cluster resource in OCI.
  final pulumi.Input<String?>? ociUrl,

  /// OCID (Oracle Cloud Identifier) of the VM cluster.
  final pulumi.Input<String?>? ocid,

  /// ARN of the ODB network for the VM cluster. Changing this will create a new resource. Either the combination of cloudExadataInfrastructureId and odbNetworkId or cloudExadataInfrastructureArn and odbNetworkArn must be used.
  final pulumi.Input<String?>? odbNetworkArn,

  /// Unique identifier of the ODB network for the VM cluster. Changing this will create a new resource. Either the combination of cloudExadataInfrastructureId and odbNetworkId or cloudExadataInfrastructureArn and odbNetworkArn must be used.
  final pulumi.Input<String?>? odbNetworkId,

  /// Percentage of progress made on the current operation for the VM cluster.
  final pulumi.Input<double?>? percentProgress,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Fully qualified domain name (FQDN) for the SCAN IP addresses associated with the VM cluster.
  final pulumi.Input<String?>? scanDnsName,

  /// OCID of the DNS record for the SCAN IPs linked to the VM cluster.
  final pulumi.Input<String?>? scanDnsRecordId,

  /// List of OCIDs for SCAN IP addresses associated with the VM cluster.
  final pulumi.Input<List<String>?>? scanIpIds,

  /// Port number for TCP connections to the single client access name (SCAN) listener. Valid values: 1024–8999, except 2484, 6100, 6200, 7060, 7070, 7085, and 7879. Default: 1521. Changing this will create a new resource.
  final pulumi.Input<int?>? scanListenerPortTcp,

  /// Hardware model name of the Exadata infrastructure running the VM cluster.
  final pulumi.Input<String?>? shape,

  /// Public key portion of one or more key pairs used for SSH access to the VM cluster. Changing this will create a new resource.
  ///
  /// The following arguments are optional:
  final pulumi.Input<List<String>?>? sshPublicKeys,

  /// Current lifecycle status of the VM cluster.
  final pulumi.Input<String?>? status,

  /// Additional information regarding the current status of the VM cluster.
  final pulumi.Input<String?>? statusReason,

  /// Local node storage allocated to the VM cluster, in gigabytes (GB).
  final pulumi.Input<int?>? storageSizeInGbs,

  /// Operating system version of the image chosen for the VM cluster.
  final pulumi.Input<String?>? systemVersion,

  /// Map of tags to assign to the exadata infrastructure. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Combined set of user-defined and provider-defined tags.
  final pulumi.Input<Map<String, String>?>? tagsAll,
  final pulumi.Input<CloudVmClusterTimeouts?>? timeouts,

  /// Configured time zone of the VM cluster. Changing this will create a new resource.
  final pulumi.Input<String?>? timezone,

  /// Virtual IP (VIP) addresses assigned to the VM cluster. CRS assigns one VIP per node for failover support.
  final pulumi.Input<List<String>?>? vipIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'cloudExadataInfrastructureArn': ?cloudExadataInfrastructureArn,
      'cloudExadataInfrastructureId': ?cloudExadataInfrastructureId,
      'clusterName': ?clusterName,
      'computeModel': ?computeModel,
      'cpuCoreCount': ?cpuCoreCount,
      'createdAt': ?createdAt,
      'dataCollectionOptions':
          ?pulumi.Input.mapOptionalInputValue<
            CloudVmClusterDataCollectionOptions,
            Map<String, dynamic>
          >(dataCollectionOptions, (value) => value.toMap()),
      'dataStorageSizeInTbs': ?dataStorageSizeInTbs,
      'dbNodeStorageSizeInGbs': ?dbNodeStorageSizeInGbs,
      'dbServers': ?dbServers,
      'diskRedundancy': ?diskRedundancy,
      'displayName': ?displayName,
      'domain': ?domain,
      'giVersion': ?giVersion,
      'giVersionComputed': ?giVersionComputed,
      'hostnamePrefix': ?hostnamePrefix,
      'hostnamePrefixComputed': ?hostnamePrefixComputed,
      'iormConfigCaches':
          ?pulumi.Input.mapOptionalInputValue<
            List<CloudVmClusterIormConfigCache>,
            List<Map<String, dynamic>>
          >(
            iormConfigCaches,
            (value) =>
                pulumi.Input.encodeList<
                  CloudVmClusterIormConfigCache,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'isLocalBackupEnabled': ?isLocalBackupEnabled,
      'isSparseDiskgroupEnabled': ?isSparseDiskgroupEnabled,
      'lastUpdateHistoryEntryId': ?lastUpdateHistoryEntryId,
      'licenseModel': ?licenseModel,
      'listenerPort': ?listenerPort,
      'memorySizeInGbs': ?memorySizeInGbs,
      'nodeCount': ?nodeCount,
      'ociResourceAnchorName': ?ociResourceAnchorName,
      'ociUrl': ?ociUrl,
      'ocid': ?ocid,
      'odbNetworkArn': ?odbNetworkArn,
      'odbNetworkId': ?odbNetworkId,
      'percentProgress': ?percentProgress,
      'region': ?region,
      'scanDnsName': ?scanDnsName,
      'scanDnsRecordId': ?scanDnsRecordId,
      'scanIpIds': ?scanIpIds,
      'scanListenerPortTcp': ?scanListenerPortTcp,
      'shape': ?shape,
      'sshPublicKeys': ?sshPublicKeys,
      'status': ?status,
      'statusReason': ?statusReason,
      'storageSizeInGbs': ?storageSizeInGbs,
      'systemVersion': ?systemVersion,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            CloudVmClusterTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'timezone': ?timezone,
      'vipIds': ?vipIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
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
      computeModel: pulumi.decodeOptionalInput(
        map['computeModel'],
        pulumi.decodeString,
      ),
      cpuCoreCount: pulumi.decodeOptionalInput(
        map['cpuCoreCount'],
        pulumi.decodeInt,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      dataCollectionOptions: pulumi.decodeOptionalObjectInput(
        map['dataCollectionOptions'],
        CloudVmClusterDataCollectionOptions.fromMap,
      ),
      dataStorageSizeInTbs: pulumi.decodeOptionalInput(
        map['dataStorageSizeInTbs'],
        pulumi.decodeNumber,
      ),
      dbNodeStorageSizeInGbs: pulumi.decodeOptionalInput(
        map['dbNodeStorageSizeInGbs'],
        pulumi.decodeInt,
      ),
      dbServers: pulumi.decodeOptionalInput(
        map['dbServers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      diskRedundancy: pulumi.decodeOptionalInput(
        map['diskRedundancy'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      domain: pulumi.decodeOptionalInput(map['domain'], pulumi.decodeString),
      giVersion: pulumi.decodeOptionalInput(
        map['giVersion'],
        pulumi.decodeString,
      ),
      giVersionComputed: pulumi.decodeOptionalInput(
        map['giVersionComputed'],
        pulumi.decodeString,
      ),
      hostnamePrefix: pulumi.decodeOptionalInput(
        map['hostnamePrefix'],
        pulumi.decodeString,
      ),
      hostnamePrefixComputed: pulumi.decodeOptionalInput(
        map['hostnamePrefixComputed'],
        pulumi.decodeString,
      ),
      iormConfigCaches: pulumi.decodeOptionalInput(
        map['iormConfigCaches'],
        (value) => pulumi.decodeObjectList(
          value,
          CloudVmClusterIormConfigCache.fromMap,
        ),
      ),
      isLocalBackupEnabled: pulumi.decodeOptionalInput(
        map['isLocalBackupEnabled'],
        pulumi.decodeBool,
      ),
      isSparseDiskgroupEnabled: pulumi.decodeOptionalInput(
        map['isSparseDiskgroupEnabled'],
        pulumi.decodeBool,
      ),
      lastUpdateHistoryEntryId: pulumi.decodeOptionalInput(
        map['lastUpdateHistoryEntryId'],
        pulumi.decodeString,
      ),
      licenseModel: pulumi.decodeOptionalInput(
        map['licenseModel'],
        pulumi.decodeString,
      ),
      listenerPort: pulumi.decodeOptionalInput(
        map['listenerPort'],
        pulumi.decodeInt,
      ),
      memorySizeInGbs: pulumi.decodeOptionalInput(
        map['memorySizeInGbs'],
        pulumi.decodeInt,
      ),
      nodeCount: pulumi.decodeOptionalInput(map['nodeCount'], pulumi.decodeInt),
      ociResourceAnchorName: pulumi.decodeOptionalInput(
        map['ociResourceAnchorName'],
        pulumi.decodeString,
      ),
      ociUrl: pulumi.decodeOptionalInput(map['ociUrl'], pulumi.decodeString),
      ocid: pulumi.decodeOptionalInput(map['ocid'], pulumi.decodeString),
      odbNetworkArn: pulumi.decodeOptionalInput(
        map['odbNetworkArn'],
        pulumi.decodeString,
      ),
      odbNetworkId: pulumi.decodeOptionalInput(
        map['odbNetworkId'],
        pulumi.decodeString,
      ),
      percentProgress: pulumi.decodeOptionalInput(
        map['percentProgress'],
        pulumi.decodeNumber,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      scanDnsName: pulumi.decodeOptionalInput(
        map['scanDnsName'],
        pulumi.decodeString,
      ),
      scanDnsRecordId: pulumi.decodeOptionalInput(
        map['scanDnsRecordId'],
        pulumi.decodeString,
      ),
      scanIpIds: pulumi.decodeOptionalInput(
        map['scanIpIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      scanListenerPortTcp: pulumi.decodeOptionalInput(
        map['scanListenerPortTcp'],
        pulumi.decodeInt,
      ),
      shape: pulumi.decodeOptionalInput(map['shape'], pulumi.decodeString),
      sshPublicKeys: pulumi.decodeOptionalInput(
        map['sshPublicKeys'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      statusReason: pulumi.decodeOptionalInput(
        map['statusReason'],
        pulumi.decodeString,
      ),
      storageSizeInGbs: pulumi.decodeOptionalInput(
        map['storageSizeInGbs'],
        pulumi.decodeInt,
      ),
      systemVersion: pulumi.decodeOptionalInput(
        map['systemVersion'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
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
      vipIds: pulumi.decodeOptionalInput(
        map['vipIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
