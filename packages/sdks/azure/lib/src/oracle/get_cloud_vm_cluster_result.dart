// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cloud_vm_cluster_data_collection_option.dart';
import 'get_cloud_vm_cluster_file_system_configuration.dart';
import 'get_cloud_vm_cluster_iorm_config_cache.dart';

/// Result data returned by getCloudVmCluster.
class const GetCloudVmClusterResult({
  /// Client OCI backup subnet CIDR, default is `192.168.252.0/22`.
  final String? backupSubnetCidr,

  /// The Cloud Exadata Infrastructure ID.
  final String? cloudExadataInfrastructureId,

  /// The cluster name for Cloud VM Cluster.
  final String? clusterName,

  /// The OCID of the compartment.
  final String? compartmentId,

  /// The compute model of the Exadata Infrastructure.
  final String? computeModel,

  /// A `computeNodes` block as defined below.
  final List<String>? computeNodes,

  /// The number of CPU cores enabled on the Cloud VM Cluster.
  final int? cpuCoreCount,

  /// A `dataCollectionOptions` block as defined below.
  final List<GetCloudVmClusterDataCollectionOption>? dataCollectionOptions,

  /// The percentage assigned to DATA storage (user data and database files). The remaining percentage is assigned to RECO storage (database redo logs, archive logs, and recovery manager backups). Accepted values are `35`, `40`, `60`, and 80. The default is `80` percent assigned to DATA storage. See [Storage Configuration](https://docs.oracle.com/en-us/iaas/exadatacloud/index.html#Exadata) in the Exadata documentation for details on the impact of the configuration settings on storage.
  final int? dataStoragePercentage,

  /// The data disk group size to be allocated in TBs.
  final double? dataStorageSizeInTbs,

  /// The local node storage to be allocated in GBs.
  final int? dbNodeStorageSizeInGbs,

  /// A `dbServers` block as defined below.
  final List<String>? dbServers,

  /// The type of redundancy configured for the Cloud Vm Cluster. `NORMAL` is 2-way redundancy. `HIGH` is 3-way redundancy.
  final String? diskRedundancy,

  /// The user-friendly name for the Cloud VM Cluster. The name does not need to be unique.
  final String? displayName,

  /// The domain name for the Cloud VM Cluster.
  final String? domain,

  /// A `fileSystemConfiguration` block as defined below.
  final List<GetCloudVmClusterFileSystemConfiguration>?
  fileSystemConfigurations,

  /// A valid Oracle Grid Infrastructure (GI) software version.
  final String? giVersion,

  /// The hostname for the Cloud VM Cluster without suffix.
  final String? hostname,

  /// The hostname for the Cloud VM Cluster with suffix.
  final String? hostnameActual,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// A `iormConfigCache` block as defined below.
  final List<GetCloudVmClusterIormConfigCache>? iormConfigCaches,

  /// The [OCID](https://docs.oracle.com/en-us/iaas/Content/General/Concepts/identifiers.htm) of the last maintenance update history entry. This value is updated when a maintenance update starts.
  final String? lastUpdateHistoryEntryId,

  /// The Oracle license model that applies to the Cloud VM Cluster.
  final String? licenseModel,

  /// Additional information about the current `lifecycleState`.
  final String? lifecycleDetails,

  /// The current state of IORM configuration for the Exadata DB system.
  final String? lifecycleState,

  /// The port number configured for the listener on the Cloud VM Cluster.
  final int? listenerPort,

  /// If true, database backup on local Exadata storage is configured for the Cloud VM Cluster. If false, database backup on local Exadata storage is not available in the Cloud VM Cluster.
  final bool? localBackupEnabled,

  /// The Azure Region where the Cloud VM Cluster exists.
  final String? location,

  /// The memory to be allocated in GBs.
  final int? memorySizeInGbs,
  final String? name,

  /// The number of nodes in the Cloud VM Cluster.
  final int? nodeCount,

  /// The list of [OCIDs](https://docs.oracle.com/en-us/iaas/Content/General/Concepts/identifiers.htm) for the network security groups (NSGs) to which this resource belongs. Setting this to an empty list removes all resources from all NSGs. For more information about NSGs, see [Security Rules](https://docs.oracle.com/en-us/iaas/Content/Network/Concepts/securityrules.htm). NsgIds restrictions:
  /// * A network security group (NSG) is optional for Autonomous Databases with private access. The nsgIds list can be empty.
  final String? nsgUrl,

  /// The URL of the resource in the OCI console.
  final String? ociUrl,

  /// The [OCID](https://docs.oracle.com/en-us/iaas/Content/General/Concepts/identifiers.htm) of the Cloud VM Cluster.
  final String? ocid,

  /// The number of OCPU cores to enable on the Cloud VM Cluster. Only 1 decimal place is allowed for the fractional part.
  final double? ocpuCount,
  final String? resourceGroupName,

  /// The FQDN of the DNS record for the SCAN IP addresses that are associated with the Cloud VM Cluster.
  final String? scanDnsName,

  /// The [OCID](https://docs.oracle.com/en-us/iaas/Content/General/Concepts/identifiers.htm) of the DNS record for the SCAN IP addresses that are associated with the Cloud VM Cluster.
  final String? scanDnsRecordId,

  /// A `scanIpIds` block as defined below.
  final List<String>? scanIpIds,

  /// The TCP Single Client Access Name (SCAN) port. The default port is 1521.
  final int? scanListenerPortTcp,

  /// The TCPS Single Client Access Name (SCAN) port. The default port is 2484.
  final int? scanListenerPortTcpSsl,

  /// The model name of the Exadata hardware running the Cloud VM Cluster.
  final String? shape,

  /// If true, sparse disk group is configured for the Cloud VM Cluster. If false, sparse disk group is not created.
  final bool? sparseDiskgroupEnabled,

  /// The public key portion of one or more key pairs used for SSH access to the Cloud VM Cluster.
  final List<String>? sshPublicKeys,

  /// The storage allocation for the disk group, in gigabytes (GB).
  final int? storageSizeInGbs,

  /// The ID of the Azure Resource Manager subnet resource.
  final String? subnetId,

  /// The [OCID](https://docs.oracle.com/en-us/iaas/Content/General/Concepts/identifiers.htm) of the subnet associated with the Cloud VM Cluster.
  final String? subnetOcid,

  /// Operating system version of the image.
  final String? systemVersion,

  /// A mapping of tags assigned to the Cloud VM Cluster.
  final Map<String, String>? tags,

  /// The date and time that the Cloud VM Cluster was created.
  final String? timeCreated,

  /// The time zone of the Cloud VM Cluster. For details, see [Exadata Infrastructure Time Zones](https://docs.oracle.com/en-us/iaas/base-database/doc/manage-time-zone.html).
  final String? timeZone,

  /// The [OCID](https://docs.oracle.com/en-us/iaas/Content/General/Concepts/identifiers.htm) of the virtual IP (VIP) addresses associated with the Cloud VM Cluster. The Cluster Ready Services (CRS) creates and maintains one VIP address for each node in the Exadata Cloud Service instance to enable failover. If one node fails, the VIP is reassigned to another active node in the Cluster.
  final List<String>? vipOds,

  /// The ID to an Azure Resource Manager Virtual Network resource.
  final String? virtualNetworkId,

  /// The [OCID](https://docs.oracle.com/en-us/iaas/Content/General/Concepts/identifiers.htm) of the zone the Cloud VM Cluster is associated with.
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupSubnetCidr': ?backupSubnetCidr,
      'cloudExadataInfrastructureId': ?cloudExadataInfrastructureId,
      'clusterName': ?clusterName,
      'compartmentId': ?compartmentId,
      'computeModel': ?computeModel,
      'computeNodes': ?computeNodes,
      'cpuCoreCount': ?cpuCoreCount,
      'dataCollectionOptions': ?switch (dataCollectionOptions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetCloudVmClusterDataCollectionOption,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'dataStoragePercentage': ?dataStoragePercentage,
      'dataStorageSizeInTbs': ?dataStorageSizeInTbs,
      'dbNodeStorageSizeInGbs': ?dbNodeStorageSizeInGbs,
      'dbServers': ?dbServers,
      'diskRedundancy': ?diskRedundancy,
      'displayName': ?displayName,
      'domain': ?domain,
      'fileSystemConfigurations': ?switch (fileSystemConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetCloudVmClusterFileSystemConfiguration,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'giVersion': ?giVersion,
      'hostname': ?hostname,
      'hostnameActual': ?hostnameActual,
      'id': ?id,
      'iormConfigCaches': ?switch (iormConfigCaches) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetCloudVmClusterIormConfigCache,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'lastUpdateHistoryEntryId': ?lastUpdateHistoryEntryId,
      'licenseModel': ?licenseModel,
      'lifecycleDetails': ?lifecycleDetails,
      'lifecycleState': ?lifecycleState,
      'listenerPort': ?listenerPort,
      'localBackupEnabled': ?localBackupEnabled,
      'location': ?location,
      'memorySizeInGbs': ?memorySizeInGbs,
      'name': ?name,
      'nodeCount': ?nodeCount,
      'nsgUrl': ?nsgUrl,
      'ociUrl': ?ociUrl,
      'ocid': ?ocid,
      'ocpuCount': ?ocpuCount,
      'resourceGroupName': ?resourceGroupName,
      'scanDnsName': ?scanDnsName,
      'scanDnsRecordId': ?scanDnsRecordId,
      'scanIpIds': ?scanIpIds,
      'scanListenerPortTcp': ?scanListenerPortTcp,
      'scanListenerPortTcpSsl': ?scanListenerPortTcpSsl,
      'shape': ?shape,
      'sparseDiskgroupEnabled': ?sparseDiskgroupEnabled,
      'sshPublicKeys': ?sshPublicKeys,
      'storageSizeInGbs': ?storageSizeInGbs,
      'subnetId': ?subnetId,
      'subnetOcid': ?subnetOcid,
      'systemVersion': ?systemVersion,
      'tags': ?tags,
      'timeCreated': ?timeCreated,
      'timeZone': ?timeZone,
      'vipOds': ?vipOds,
      'virtualNetworkId': ?virtualNetworkId,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupSubnetCidr: pulumi.decodeOptional(
        map['backupSubnetCidr'],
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
      compartmentId: pulumi.decodeOptional(
        map['compartmentId'],
        pulumi.decodeString,
      ),
      computeModel: pulumi.decodeOptional(
        map['computeModel'],
        pulumi.decodeString,
      ),
      computeNodes: pulumi.decodeOptional(
        map['computeNodes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      cpuCoreCount: pulumi.decodeOptional(
        map['cpuCoreCount'],
        pulumi.decodeInt,
      ),
      dataCollectionOptions: pulumi.decodeOptional(
        map['dataCollectionOptions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCloudVmClusterDataCollectionOption.fromMap,
        ),
      ),
      dataStoragePercentage: pulumi.decodeOptional(
        map['dataStoragePercentage'],
        pulumi.decodeInt,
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
      fileSystemConfigurations: pulumi.decodeOptional(
        map['fileSystemConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCloudVmClusterFileSystemConfiguration.fromMap,
        ),
      ),
      giVersion: pulumi.decodeOptional(map['giVersion'], pulumi.decodeString),
      hostname: pulumi.decodeOptional(map['hostname'], pulumi.decodeString),
      hostnameActual: pulumi.decodeOptional(
        map['hostnameActual'],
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
      lastUpdateHistoryEntryId: pulumi.decodeOptional(
        map['lastUpdateHistoryEntryId'],
        pulumi.decodeString,
      ),
      licenseModel: pulumi.decodeOptional(
        map['licenseModel'],
        pulumi.decodeString,
      ),
      lifecycleDetails: pulumi.decodeOptional(
        map['lifecycleDetails'],
        pulumi.decodeString,
      ),
      lifecycleState: pulumi.decodeOptional(
        map['lifecycleState'],
        pulumi.decodeString,
      ),
      listenerPort: pulumi.decodeOptional(
        map['listenerPort'],
        pulumi.decodeInt,
      ),
      localBackupEnabled: pulumi.decodeOptional(
        map['localBackupEnabled'],
        pulumi.decodeBool,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      memorySizeInGbs: pulumi.decodeOptional(
        map['memorySizeInGbs'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      nodeCount: pulumi.decodeOptional(map['nodeCount'], pulumi.decodeInt),
      nsgUrl: pulumi.decodeOptional(map['nsgUrl'], pulumi.decodeString),
      ociUrl: pulumi.decodeOptional(map['ociUrl'], pulumi.decodeString),
      ocid: pulumi.decodeOptional(map['ocid'], pulumi.decodeString),
      ocpuCount: pulumi.decodeOptional(map['ocpuCount'], pulumi.decodeNumber),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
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
      scanListenerPortTcp: pulumi.decodeOptional(
        map['scanListenerPortTcp'],
        pulumi.decodeInt,
      ),
      scanListenerPortTcpSsl: pulumi.decodeOptional(
        map['scanListenerPortTcpSsl'],
        pulumi.decodeInt,
      ),
      shape: pulumi.decodeOptional(map['shape'], pulumi.decodeString),
      sparseDiskgroupEnabled: pulumi.decodeOptional(
        map['sparseDiskgroupEnabled'],
        pulumi.decodeBool,
      ),
      sshPublicKeys: pulumi.decodeOptional(
        map['sshPublicKeys'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      storageSizeInGbs: pulumi.decodeOptional(
        map['storageSizeInGbs'],
        pulumi.decodeInt,
      ),
      subnetId: pulumi.decodeOptional(map['subnetId'], pulumi.decodeString),
      subnetOcid: pulumi.decodeOptional(map['subnetOcid'], pulumi.decodeString),
      systemVersion: pulumi.decodeOptional(
        map['systemVersion'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeCreated: pulumi.decodeOptional(
        map['timeCreated'],
        pulumi.decodeString,
      ),
      timeZone: pulumi.decodeOptional(map['timeZone'], pulumi.decodeString),
      vipOds: pulumi.decodeOptional(
        map['vipOds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      virtualNetworkId: pulumi.decodeOptional(
        map['virtualNetworkId'],
        pulumi.decodeString,
      ),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
