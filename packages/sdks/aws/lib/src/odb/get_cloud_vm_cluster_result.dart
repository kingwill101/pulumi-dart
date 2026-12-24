// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cloud_vm_cluster_data_collection_option.dart';
import 'get_cloud_vm_cluster_iorm_config_cache.dart';

/// Result data returned by getCloudVmCluster.
class const GetCloudVmClusterResult({
  /// ARN for the cloud vm cluster.
  final String? arn,

  /// ARN of the Cloud Exadata Infrastructure.
  final String? cloudExadataInfrastructureArn,

  /// ID of the Cloud Exadata Infrastructure.
  final String? cloudExadataInfrastructureId,

  /// Name of the Grid Infrastructure (GI) cluster.
  final String? clusterName,

  /// OCI model compute model used when you create or clone an instance: ECPU or OCPU. An ECPU is an abstracted measure of compute resources. ECPUs are based on the number of cores elastically allocated from a pool of compute and storage servers. An OCPU is a legacy physical measure of compute resources. OCPUs are based on the physical core of a processor with hyper-threading enabled.
  final String? computeModel,

  /// Number of CPU cores enabled on the VM cluster.
  final int? cpuCoreCount,

  /// Time when the VM cluster was created.
  final String? createdAt,

  /// Set of diagnostic collection options enabled for the VM cluster.
  final List<GetCloudVmClusterDataCollectionOption>? dataCollectionOptions,

  /// Size of the data disk group, in terabytes (TB), that's allocated for the VM cluster.
  final double? dataStorageSizeInTbs,

  /// Amount of local node storage, in gigabytes (GB), that's allocated for the VM cluster.
  final int? dbNodeStorageSizeInGbs,

  /// List of database servers for the VM cluster.
  final List<String>? dbServers,

  /// Type of redundancy configured for the VM cluster. NORMAL is 2-way redundancy. HIGH is 3-way redundancy.
  final String? diskRedundancy,

  /// Display name of the VM cluster.
  final String? displayName,

  /// Domain name of the VM cluster.
  final String? domain,

  /// Software version of the Oracle Grid Infrastructure (GI) for the VM cluster.
  final String? giVersion,

  /// Computed hostname prefix for the VM cluster.
  final String? hostnamePrefixComputed,
  final String? id,

  /// ExadataIormConfig cache details for the VM cluster.
  final List<GetCloudVmClusterIormConfigCache>? iormConfigCaches,

  /// Whether database backups to local Exadata storage is enabled for the VM cluster.
  final bool? isLocalBackupEnabled,

  /// Whether the VM cluster is configured with a sparse disk group.
  final bool? isSparseDiskGroupEnabled,

  /// Oracle Cloud ID (OCID) of the last maintenance update history entry.
  final String? lastUpdateHistoryEntryId,

  /// Oracle license model applied to the VM cluster.
  final String? licenseModel,

  /// Port number configured for the listener on the VM cluster.
  final int? listenerPort,

  /// Amount of memory, in gigabytes (GB), that's allocated for the VM cluster.
  final int? memorySizeInGbs,

  /// Number of nodes in the VM cluster.
  final int? nodeCount,

  /// Name of the OCI Resource Anchor.
  final String? ociResourceAnchorName,

  /// HTTPS link to the VM cluster in OCI.
  final String? ociUrl,

  /// OCID of the VM cluster.
  final String? ocid,

  /// ARN of the ODB network.
  final String? odbNetworkArn,

  /// ID of the ODB network.
  final String? odbNetworkId,

  /// Amount of progress made on the current operation on the VM cluster, expressed as a percentage.
  final double? percentProgress,
  final String? region,

  /// FQDN of the DNS record for the Single Client Access Name (SCAN) IP addresses that are associated with the VM cluster.
  final String? scanDnsName,

  /// OCID of the DNS record for the SCAN IP addresses that are associated with the VM cluster.
  final String? scanDnsRecordId,

  /// OCID of the SCAN IP addresses that are associated with the VM cluster.
  final List<String>? scanIpIds,

  /// Hardware model name of the Exadata infrastructure that's running the VM cluster.
  final String? shape,

  /// Public key portion of one or more key pairs used for SSH access to the VM cluster.
  final List<String>? sshPublicKeys,

  /// Status of the VM cluster.
  final String? status,

  /// Additional information about the status of the VM cluster.
  final String? statusReason,

  /// Amount of local node storage, in gigabytes (GB), that's allocated to the VM cluster.
  final int? storageSizeInGbs,

  /// Operating system version of the image chosen for the VM cluster.
  final String? systemVersion,

  /// Map of tags assigned to the resource.
  final Map<String, String>? tags,

  /// Time zone of the VM cluster.
  final String? timezone,

  /// Virtual IP (VIP) addresses that are associated with the VM cluster. Oracle's Cluster Ready Services (CRS) creates and maintains one VIP address for each node in the VM cluster to enable failover. If one node fails, the VIP is reassigned to another active node in the cluster.
  final List<String>? vipIds,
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
      'dataCollectionOptions': ?switch (dataCollectionOptions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetCloudVmClusterDataCollectionOption,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'dataStorageSizeInTbs': ?dataStorageSizeInTbs,
      'dbNodeStorageSizeInGbs': ?dbNodeStorageSizeInGbs,
      'dbServers': ?dbServers,
      'diskRedundancy': ?diskRedundancy,
      'displayName': ?displayName,
      'domain': ?domain,
      'giVersion': ?giVersion,
      'hostnamePrefixComputed': ?hostnamePrefixComputed,
      'id': ?id,
      'iormConfigCaches': ?switch (iormConfigCaches) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetCloudVmClusterIormConfigCache,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'isLocalBackupEnabled': ?isLocalBackupEnabled,
      'isSparseDiskGroupEnabled': ?isSparseDiskGroupEnabled,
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
      'shape': ?shape,
      'sshPublicKeys': ?sshPublicKeys,
      'status': ?status,
      'statusReason': ?statusReason,
      'storageSizeInGbs': ?storageSizeInGbs,
      'systemVersion': ?systemVersion,
      'tags': ?tags,
      'timezone': ?timezone,
      'vipIds': ?vipIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      cloudExadataInfrastructureArn: pulumi.decodeOptional(
        map['cloudExadataInfrastructureArn'],
        pulumi.decodeString,
      ),
      cloudExadataInfrastructureId: pulumi.decodeOptional(
        map['cloudExadataInfrastructureId'],
        pulumi.decodeString,
      ),
      clusterName: pulumi.decodeOptional(
        map['clusterName'],
        pulumi.decodeString,
      ),
      computeModel: pulumi.decodeOptional(
        map['computeModel'],
        pulumi.decodeString,
      ),
      cpuCoreCount: pulumi.decodeOptional(
        map['cpuCoreCount'],
        pulumi.decodeInt,
      ),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      dataCollectionOptions: pulumi.decodeOptional(
        map['dataCollectionOptions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCloudVmClusterDataCollectionOption.fromMap,
        ),
      ),
      dataStorageSizeInTbs: pulumi.decodeOptional(
        map['dataStorageSizeInTbs'],
        pulumi.decodeNumber,
      ),
      dbNodeStorageSizeInGbs: pulumi.decodeOptional(
        map['dbNodeStorageSizeInGbs'],
        pulumi.decodeInt,
      ),
      dbServers: pulumi.decodeOptional(
        map['dbServers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      diskRedundancy: pulumi.decodeOptional(
        map['diskRedundancy'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      domain: pulumi.decodeOptional(map['domain'], pulumi.decodeString),
      giVersion: pulumi.decodeOptional(map['giVersion'], pulumi.decodeString),
      hostnamePrefixComputed: pulumi.decodeOptional(
        map['hostnamePrefixComputed'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      iormConfigCaches: pulumi.decodeOptional(
        map['iormConfigCaches'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCloudVmClusterIormConfigCache.fromMap,
        ),
      ),
      isLocalBackupEnabled: pulumi.decodeOptional(
        map['isLocalBackupEnabled'],
        pulumi.decodeBool,
      ),
      isSparseDiskGroupEnabled: pulumi.decodeOptional(
        map['isSparseDiskGroupEnabled'],
        pulumi.decodeBool,
      ),
      lastUpdateHistoryEntryId: pulumi.decodeOptional(
        map['lastUpdateHistoryEntryId'],
        pulumi.decodeString,
      ),
      licenseModel: pulumi.decodeOptional(
        map['licenseModel'],
        pulumi.decodeString,
      ),
      listenerPort: pulumi.decodeOptional(
        map['listenerPort'],
        pulumi.decodeInt,
      ),
      memorySizeInGbs: pulumi.decodeOptional(
        map['memorySizeInGbs'],
        pulumi.decodeInt,
      ),
      nodeCount: pulumi.decodeOptional(map['nodeCount'], pulumi.decodeInt),
      ociResourceAnchorName: pulumi.decodeOptional(
        map['ociResourceAnchorName'],
        pulumi.decodeString,
      ),
      ociUrl: pulumi.decodeOptional(map['ociUrl'], pulumi.decodeString),
      ocid: pulumi.decodeOptional(map['ocid'], pulumi.decodeString),
      odbNetworkArn: pulumi.decodeOptional(
        map['odbNetworkArn'],
        pulumi.decodeString,
      ),
      odbNetworkId: pulumi.decodeOptional(
        map['odbNetworkId'],
        pulumi.decodeString,
      ),
      percentProgress: pulumi.decodeOptional(
        map['percentProgress'],
        pulumi.decodeNumber,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      scanDnsName: pulumi.decodeOptional(
        map['scanDnsName'],
        pulumi.decodeString,
      ),
      scanDnsRecordId: pulumi.decodeOptional(
        map['scanDnsRecordId'],
        pulumi.decodeString,
      ),
      scanIpIds: pulumi.decodeOptional(
        map['scanIpIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      shape: pulumi.decodeOptional(map['shape'], pulumi.decodeString),
      sshPublicKeys: pulumi.decodeOptional(
        map['sshPublicKeys'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      statusReason: pulumi.decodeOptional(
        map['statusReason'],
        pulumi.decodeString,
      ),
      storageSizeInGbs: pulumi.decodeOptional(
        map['storageSizeInGbs'],
        pulumi.decodeInt,
      ),
      systemVersion: pulumi.decodeOptional(
        map['systemVersion'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timezone: pulumi.decodeOptional(map['timezone'], pulumi.decodeString),
      vipIds: pulumi.decodeOptional(
        map['vipIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
