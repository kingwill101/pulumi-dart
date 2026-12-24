// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cloud_vm_cluster_data_collection_options.dart';
import 'cloud_vm_cluster_file_system_configuration.dart';

/// Input properties used for looking up and filtering CloudVmCluster resources.
class const CloudVmClusterState({
  /// The backup subnet CIDR of the Virtual Network associated with the Cloud VM Cluster. Changing this forces a new Cloud VM Cluster to be created.
  final pulumi.Input<String?>? backupSubnetCidr,

  /// The [OCID](https://docs.cloud.oracle.com/iaas/Content/General/Concepts/identifiers.htm) of the Cloud Exadata infrastructure. Changing this forces a new Cloud VM Cluster to be created.
  final pulumi.Input<String?>? cloudExadataInfrastructureId,

  /// The cluster name for Cloud VM Cluster. Changing this forces a new Cloud VM Cluster to be created.
  final pulumi.Input<String?>? clusterName,

  /// The number of CPU cores enabled on the Cloud VM Cluster. Changing this forces a new Cloud VM Cluster to be created.
  final pulumi.Input<int?>? cpuCoreCount,

  /// A `dataCollectionOptions` block as defined below. Changing this forces a new Cloud VM Cluster to be created.
  final pulumi.Input<CloudVmClusterDataCollectionOptions?>?
  dataCollectionOptions,

  /// The percentage assigned to DATA storage (user data and database files). Changing this forces a new Cloud VM Cluster to be created. The remaining percentage is assigned to RECO storage (database redo logs, archive logs, and recovery manager backups). Accepted values are `35`, `40`, `60` and `80`.
  final pulumi.Input<int?>? dataStoragePercentage,

  /// The data disk group size to be allocated in TBs. Changing this forces a new Cloud VM Cluster to be created.
  final pulumi.Input<double?>? dataStorageSizeInTbs,

  /// The local node storage to be allocated in GBs. Changing this forces a new Cloud VM Cluster to be created.
  final pulumi.Input<int?>? dbNodeStorageSizeInGbs,

  /// The list of DB servers. Changing this forces a new Cloud VM Cluster to be created.
  final pulumi.Input<List<String>?>? dbServers,

  /// The user-friendly name for the Cloud VM Cluster. Changing this forces a new Cloud VM Cluster to be created. The name does not need to be unique.
  final pulumi.Input<String?>? displayName,

  /// The name of the OCI Private DNS Zone to be associated with the Cloud VM Cluster. This is required for specifying your own private domain name. Changing this forces a new Cloud VM Cluster to be created.
  final pulumi.Input<String?>? domain,

  /// A `fileSystemConfiguration` block as defined below.
  final pulumi.Input<List<CloudVmClusterFileSystemConfiguration>?>?
  fileSystemConfigurations,

  /// A valid Oracle Grid Infrastructure (GI) software version. Changing this forces a new Cloud VM Cluster to be created.
  final pulumi.Input<String?>? giVersion,

  /// The hostname for the Cloud VM Cluster without suffix. Changing this forces a new Cloud VM Cluster to be created.
  final pulumi.Input<String?>? hostname,

  /// The hostname for the Cloud VM Cluster with suffix.
  final pulumi.Input<String?>? hostnameActual,

  /// The Oracle license model that applies to the Cloud VM Cluster, either `BringYourOwnLicense` or `LicenseIncluded`. Changing this forces a new Cloud VM Cluster to be created.
  final pulumi.Input<String?>? licenseModel,

  /// If true, database backup on local Exadata storage is configured for the Cloud VM Cluster. If `false`, database backup on local Exadata storage is not available in the Cloud VM Cluster. Changing this forces a new Cloud VM Cluster to be created.
  final pulumi.Input<bool?>? localBackupEnabled,

  /// The Azure Region where the Cloud VM Cluster should exist. Changing this forces a new Cloud VM Cluster to be created.
  final pulumi.Input<String?>? location,

  /// The memory to be allocated in GBs. Changing this forces a new Cloud VM Cluster to be created.
  final pulumi.Input<int?>? memorySizeInGbs,

  /// The name which should be used for this Cloud VM Cluster. Changing this forces a new Cloud VM Cluster to be created.
  final pulumi.Input<String?>? name,

  /// The [OCID](https://docs.cloud.oracle.com/iaas/Content/General/Concepts/identifiers.htm) of the Cloud VM Cluster.
  final pulumi.Input<String?>? ocid,

  /// The name of the Resource Group where the Cloud VM Cluster should exist. Changing this forces a new Cloud VM Cluster to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// The TCP Single Client Access Name (SCAN) port. The default port to 1521. Changing this forces a new Cloud VM Cluster to be created.
  final pulumi.Input<int?>? scanListenerPortTcp,

  /// The TCPS Single Client Access Name (SCAN) port. The default port to 2484. Changing this forces a new Cloud VM Cluster to be created.
  final pulumi.Input<int?>? scanListenerPortTcpSsl,

  /// If true, the sparse disk group is configured for the Cloud VM Cluster. If `false`, the sparse disk group is not created. Changing this forces a new Cloud VM Cluster to be created.
  final pulumi.Input<bool?>? sparseDiskgroupEnabled,

  /// The public key portion of one or more key pairs used for SSH access to the Cloud VM Cluster. Changing this forces a new Cloud VM Cluster to be created.
  final pulumi.Input<List<String>?>? sshPublicKeys,

  /// The ID of the subnet associated with the Cloud VM Cluster. Changing this forces a new Cloud VM Cluster to be created.
  final pulumi.Input<String?>? subnetId,

  /// Operating system version of the Exadata image. System version must be &lt;= Db server major version (the first two parts of the DB server version eg 23.1.X.X.XXXX). Accepted Values for Grid Infrastructure (GI) version 19.0.0.0 are 22.1.30.0.0.241204, 22.1.32.0.0.250205, 22.1.31.0.0.250110, 23.1.20.0.0.241112, 23.1.21.0.0.241204, 23.1.22.0.0.250119, 23.1.23.0.0.250207. For Grid Infrastructure (GI) version 23.0.0.0 allowed system versions are 23.1.19.0.0.241015, 23.1.20.0.0.241112, 23.1.22.0.0.250119, 23.1.21.0.0.241204, 23.1.23.0.0.250207. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? systemVersion,

  /// A mapping of tags which should be assigned to the Cloud VM Cluster.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The time zone of the Cloud VM Cluster. For details, see [Exadata Infrastructure Time Zones](https://docs.cloud.oracle.com/iaas/Content/Database/References/timezones.htm). Changing this forces a new Cloud VM Cluster to be created.
  final pulumi.Input<String?>? timeZone,

  /// The ID of the Virtual Network associated with the Cloud VM Cluster. Changing this forces a new Cloud VM Cluster to be created.
  final pulumi.Input<String?>? virtualNetworkId,

  /// The OCID of the OCI Private DNS Zone to be associated with the Cloud VM Cluster. This is required for specifying your own private domain name. Changing this forces a new Cloud VM Cluster to be created.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupSubnetCidr': ?backupSubnetCidr,
      'cloudExadataInfrastructureId': ?cloudExadataInfrastructureId,
      'clusterName': ?clusterName,
      'cpuCoreCount': ?cpuCoreCount,
      'dataCollectionOptions':
          ?pulumi.Input.mapOptionalInputValue<
            CloudVmClusterDataCollectionOptions,
            Map<String, dynamic>
          >(dataCollectionOptions, (value) => value.toMap()),
      'dataStoragePercentage': ?dataStoragePercentage,
      'dataStorageSizeInTbs': ?dataStorageSizeInTbs,
      'dbNodeStorageSizeInGbs': ?dbNodeStorageSizeInGbs,
      'dbServers': ?dbServers,
      'displayName': ?displayName,
      'domain': ?domain,
      'fileSystemConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<CloudVmClusterFileSystemConfiguration>,
            List<Map<String, dynamic>>
          >(
            fileSystemConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  CloudVmClusterFileSystemConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'giVersion': ?giVersion,
      'hostname': ?hostname,
      'hostnameActual': ?hostnameActual,
      'licenseModel': ?licenseModel,
      'localBackupEnabled': ?localBackupEnabled,
      'location': ?location,
      'memorySizeInGbs': ?memorySizeInGbs,
      'name': ?name,
      'ocid': ?ocid,
      'resourceGroupName': ?resourceGroupName,
      'scanListenerPortTcp': ?scanListenerPortTcp,
      'scanListenerPortTcpSsl': ?scanListenerPortTcpSsl,
      'sparseDiskgroupEnabled': ?sparseDiskgroupEnabled,
      'sshPublicKeys': ?sshPublicKeys,
      'subnetId': ?subnetId,
      'systemVersion': ?systemVersion,
      'tags': ?tags,
      'timeZone': ?timeZone,
      'virtualNetworkId': ?virtualNetworkId,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupSubnetCidr: pulumi.decodeOptionalInput(
        map['backupSubnetCidr'],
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
      cpuCoreCount: pulumi.decodeOptionalInput(
        map['cpuCoreCount'],
        pulumi.decodeInt,
      ),
      dataCollectionOptions: pulumi.decodeOptionalObjectInput(
        map['dataCollectionOptions'],
        CloudVmClusterDataCollectionOptions.fromMap,
      ),
      dataStoragePercentage: pulumi.decodeOptionalInput(
        map['dataStoragePercentage'],
        pulumi.decodeInt,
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
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      domain: pulumi.decodeOptionalInput(map['domain'], pulumi.decodeString),
      fileSystemConfigurations: pulumi.decodeOptionalInput(
        map['fileSystemConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          CloudVmClusterFileSystemConfiguration.fromMap,
        ),
      ),
      giVersion: pulumi.decodeOptionalInput(
        map['giVersion'],
        pulumi.decodeString,
      ),
      hostname: pulumi.decodeOptionalInput(
        map['hostname'],
        pulumi.decodeString,
      ),
      hostnameActual: pulumi.decodeOptionalInput(
        map['hostnameActual'],
        pulumi.decodeString,
      ),
      licenseModel: pulumi.decodeOptionalInput(
        map['licenseModel'],
        pulumi.decodeString,
      ),
      localBackupEnabled: pulumi.decodeOptionalInput(
        map['localBackupEnabled'],
        pulumi.decodeBool,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      memorySizeInGbs: pulumi.decodeOptionalInput(
        map['memorySizeInGbs'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      ocid: pulumi.decodeOptionalInput(map['ocid'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      scanListenerPortTcp: pulumi.decodeOptionalInput(
        map['scanListenerPortTcp'],
        pulumi.decodeInt,
      ),
      scanListenerPortTcpSsl: pulumi.decodeOptionalInput(
        map['scanListenerPortTcpSsl'],
        pulumi.decodeInt,
      ),
      sparseDiskgroupEnabled: pulumi.decodeOptionalInput(
        map['sparseDiskgroupEnabled'],
        pulumi.decodeBool,
      ),
      sshPublicKeys: pulumi.decodeOptionalInput(
        map['sshPublicKeys'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      subnetId: pulumi.decodeOptionalInput(
        map['subnetId'],
        pulumi.decodeString,
      ),
      systemVersion: pulumi.decodeOptionalInput(
        map['systemVersion'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeZone: pulumi.decodeOptionalInput(
        map['timeZone'],
        pulumi.decodeString,
      ),
      virtualNetworkId: pulumi.decodeOptionalInput(
        map['virtualNetworkId'],
        pulumi.decodeString,
      ),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
