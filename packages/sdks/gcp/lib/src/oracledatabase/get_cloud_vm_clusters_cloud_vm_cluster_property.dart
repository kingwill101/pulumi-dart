// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cloud_vm_clusters_cloud_vm_cluster_property_diagnostics_data_collection_option.dart';
import 'get_cloud_vm_clusters_cloud_vm_cluster_property_time_zone.dart';

class const GetCloudVmClustersCloudVmClusterProperty({
  /// OCI Cluster name.
  required final pulumi.Input<String> clusterName,

  /// Compartment ID of cluster.
  required final pulumi.Input<String> compartmentId,

  /// Number of enabled CPU cores.
  required final pulumi.Input<int> cpuCoreCount,

  /// The data disk group size to be allocated in TBs.
  required final pulumi.Input<double> dataStorageSizeTb,

  /// Local storage per VM
  required final pulumi.Input<int> dbNodeStorageSizeGb,

  /// OCID of database servers.
  required final pulumi.Input<List<String>> dbServerOcids,

  /// Data collection options for diagnostics.
  required final pulumi.Input<
    List<
      GetCloudVmClustersCloudVmClusterPropertyDiagnosticsDataCollectionOption
    >
  >
  diagnosticsDataCollectionOptions,

  /// The type of redundancy.
  /// Possible values:
  /// DISK_REDUNDANCY_UNSPECIFIED
  /// HIGH
  /// NORMAL
  required final pulumi.Input<String> diskRedundancy,

  /// DNS listener IP.
  required final pulumi.Input<String> dnsListenerIp,

  /// Parent DNS domain where SCAN DNS and hosts names are qualified.
  /// ex: ocispdelegated.ocisp10jvnet.oraclevcn.com
  required final pulumi.Input<String> domain,

  /// Grid Infrastructure Version.
  required final pulumi.Input<String> giVersion,

  /// host name without domain.
  /// format: "-" with some suffix.
  /// ex: sp2-yi0xq where "sp2" is the hostname_prefix.
  required final pulumi.Input<String> hostname,

  /// Prefix for VM cluster host names.
  required final pulumi.Input<String> hostnamePrefix,

  /// License type of VM Cluster.
  /// Possible values:
  /// LICENSE_TYPE_UNSPECIFIED
  /// LICENSE_INCLUDED
  /// BRING_YOUR_OWN_LICENSE
  required final pulumi.Input<String> licenseType,

  /// Use local backup.
  required final pulumi.Input<bool> localBackupEnabled,

  /// Memory allocated in GBs.
  required final pulumi.Input<int> memorySizeGb,

  /// Number of database servers.
  required final pulumi.Input<int> nodeCount,

  /// Deep link to the OCI console to view this resource.
  required final pulumi.Input<String> ociUrl,

  /// Oracle Cloud Infrastructure ID of VM Cluster.
  required final pulumi.Input<String> ocid,

  /// OCPU count per VM. Minimum is 0.1.
  required final pulumi.Input<double> ocpuCount,

  /// SCAN DNS name.
  /// ex: sp2-yi0xq-scan.ocispdelegated.ocisp10jvnet.oraclevcn.com
  required final pulumi.Input<String> scanDns,

  /// OCID of scan DNS record.
  required final pulumi.Input<String> scanDnsRecordId,

  /// OCIDs of scan IPs.
  required final pulumi.Input<List<String>> scanIpIds,

  /// SCAN listener port - TCP
  required final pulumi.Input<int> scanListenerPortTcp,

  /// SCAN listener port - TLS
  required final pulumi.Input<int> scanListenerPortTcpSsl,

  /// Shape of VM Cluster.
  required final pulumi.Input<String> shape,

  /// Use exadata sparse snapshots.
  required final pulumi.Input<bool> sparseDiskgroupEnabled,

  /// SSH public keys to be stored with cluster.
  required final pulumi.Input<List<String>> sshPublicKeys,

  /// State of the cluster.
  /// Possible values:
  /// STATE_UNSPECIFIED
  /// PROVISIONING
  /// AVAILABLE
  /// UPDATING
  /// TERMINATING
  /// TERMINATED
  /// FAILED
  /// MAINTENANCE_IN_PROGRESS
  required final pulumi.Input<String> state,

  /// The storage management type of the VM Cluster.
  /// Possible values:
  /// STORAGE_MANAGEMENT_TYPE_UNSPECIFIED
  /// ASM
  /// EXASCALE
  required final pulumi.Input<String> storageManagementType,

  /// The storage allocation for the disk group, in gigabytes (GB).
  required final pulumi.Input<int> storageSizeGb,

  /// Operating system version of the image.
  required final pulumi.Input<String> systemVersion,

  /// Represents a time zone from the
  /// [IANA Time Zone Database](https://www.iana.org/time-zones).
  required final pulumi.Input<
    List<GetCloudVmClustersCloudVmClusterPropertyTimeZone>
  >
  timeZones,

  /// Specifies whether VM backups are stored on local DB server storage or Exascale storage.
  /// Possible values:
  /// VM_BACKUP_STORAGE_TYPE_UNSPECIFIED
  /// VM_BACKUP_STORAGE_TYPE_LOCAL
  /// VM_BACKUP_STORAGE_TYPE_EXASCALE
  required final pulumi.Input<String> vmBackupStorageType,

  /// Specifies whether VM file system storage / VM images are stored on local DB server storage or Exascale storage.
  /// Possible values:
  /// VM_FILE_SYSTEM_STORAGE_TYPE_UNSPECIFIED
  /// VM_FILE_SYSTEM_STORAGE_TYPE_LOCAL
  /// VM_FILE_SYSTEM_STORAGE_TYPE_EXASCALE
  required final pulumi.Input<String> vmFileSystemStorageType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterName': clusterName,
      'compartmentId': compartmentId,
      'cpuCoreCount': cpuCoreCount,
      'dataStorageSizeTb': dataStorageSizeTb,
      'dbNodeStorageSizeGb': dbNodeStorageSizeGb,
      'dbServerOcids': dbServerOcids,
      'diagnosticsDataCollectionOptions':
          pulumi.Input.mapInputValue<
            List<
              GetCloudVmClustersCloudVmClusterPropertyDiagnosticsDataCollectionOption
            >,
            List<Map<String, dynamic>>
          >(
            diagnosticsDataCollectionOptions,
            (value) =>
                pulumi.Input.encodeList<
                  GetCloudVmClustersCloudVmClusterPropertyDiagnosticsDataCollectionOption,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'diskRedundancy': diskRedundancy,
      'dnsListenerIp': dnsListenerIp,
      'domain': domain,
      'giVersion': giVersion,
      'hostname': hostname,
      'hostnamePrefix': hostnamePrefix,
      'licenseType': licenseType,
      'localBackupEnabled': localBackupEnabled,
      'memorySizeGb': memorySizeGb,
      'nodeCount': nodeCount,
      'ociUrl': ociUrl,
      'ocid': ocid,
      'ocpuCount': ocpuCount,
      'scanDns': scanDns,
      'scanDnsRecordId': scanDnsRecordId,
      'scanIpIds': scanIpIds,
      'scanListenerPortTcp': scanListenerPortTcp,
      'scanListenerPortTcpSsl': scanListenerPortTcpSsl,
      'shape': shape,
      'sparseDiskgroupEnabled': sparseDiskgroupEnabled,
      'sshPublicKeys': sshPublicKeys,
      'state': state,
      'storageManagementType': storageManagementType,
      'storageSizeGb': storageSizeGb,
      'systemVersion': systemVersion,
      'timeZones':
          pulumi.Input.mapInputValue<
            List<GetCloudVmClustersCloudVmClusterPropertyTimeZone>,
            List<Map<String, dynamic>>
          >(
            timeZones,
            (value) =>
                pulumi.Input.encodeList<
                  GetCloudVmClustersCloudVmClusterPropertyTimeZone,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vmBackupStorageType': vmBackupStorageType,
      'vmFileSystemStorageType': vmFileSystemStorageType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterName: pulumi.decodeInput(map['clusterName'], pulumi.decodeString),
      compartmentId: pulumi.decodeInput(
        map['compartmentId'],
        pulumi.decodeString,
      ),
      cpuCoreCount: pulumi.decodeInput(map['cpuCoreCount'], pulumi.decodeInt),
      dataStorageSizeTb: pulumi.decodeInput(
        map['dataStorageSizeTb'],
        pulumi.decodeNumber,
      ),
      dbNodeStorageSizeGb: pulumi.decodeInput(
        map['dbNodeStorageSizeGb'],
        pulumi.decodeInt,
      ),
      dbServerOcids: pulumi.decodeInput(
        map['dbServerOcids'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      diagnosticsDataCollectionOptions: pulumi.decodeInput(
        map['diagnosticsDataCollectionOptions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCloudVmClustersCloudVmClusterPropertyDiagnosticsDataCollectionOption
              .fromMap,
        ),
      ),
      diskRedundancy: pulumi.decodeInput(
        map['diskRedundancy'],
        pulumi.decodeString,
      ),
      dnsListenerIp: pulumi.decodeInput(
        map['dnsListenerIp'],
        pulumi.decodeString,
      ),
      domain: pulumi.decodeInput(map['domain'], pulumi.decodeString),
      giVersion: pulumi.decodeInput(map['giVersion'], pulumi.decodeString),
      hostname: pulumi.decodeInput(map['hostname'], pulumi.decodeString),
      hostnamePrefix: pulumi.decodeInput(
        map['hostnamePrefix'],
        pulumi.decodeString,
      ),
      licenseType: pulumi.decodeInput(map['licenseType'], pulumi.decodeString),
      localBackupEnabled: pulumi.decodeInput(
        map['localBackupEnabled'],
        pulumi.decodeBool,
      ),
      memorySizeGb: pulumi.decodeInput(map['memorySizeGb'], pulumi.decodeInt),
      nodeCount: pulumi.decodeInput(map['nodeCount'], pulumi.decodeInt),
      ociUrl: pulumi.decodeInput(map['ociUrl'], pulumi.decodeString),
      ocid: pulumi.decodeInput(map['ocid'], pulumi.decodeString),
      ocpuCount: pulumi.decodeInput(map['ocpuCount'], pulumi.decodeNumber),
      scanDns: pulumi.decodeInput(map['scanDns'], pulumi.decodeString),
      scanDnsRecordId: pulumi.decodeInput(
        map['scanDnsRecordId'],
        pulumi.decodeString,
      ),
      scanIpIds: pulumi.decodeInput(
        map['scanIpIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      scanListenerPortTcp: pulumi.decodeInput(
        map['scanListenerPortTcp'],
        pulumi.decodeInt,
      ),
      scanListenerPortTcpSsl: pulumi.decodeInput(
        map['scanListenerPortTcpSsl'],
        pulumi.decodeInt,
      ),
      shape: pulumi.decodeInput(map['shape'], pulumi.decodeString),
      sparseDiskgroupEnabled: pulumi.decodeInput(
        map['sparseDiskgroupEnabled'],
        pulumi.decodeBool,
      ),
      sshPublicKeys: pulumi.decodeInput(
        map['sshPublicKeys'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      storageManagementType: pulumi.decodeInput(
        map['storageManagementType'],
        pulumi.decodeString,
      ),
      storageSizeGb: pulumi.decodeInput(map['storageSizeGb'], pulumi.decodeInt),
      systemVersion: pulumi.decodeInput(
        map['systemVersion'],
        pulumi.decodeString,
      ),
      timeZones: pulumi.decodeInput(
        map['timeZones'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCloudVmClustersCloudVmClusterPropertyTimeZone.fromMap,
        ),
      ),
      vmBackupStorageType: pulumi.decodeInput(
        map['vmBackupStorageType'],
        pulumi.decodeString,
      ),
      vmFileSystemStorageType: pulumi.decodeInput(
        map['vmFileSystemStorageType'],
        pulumi.decodeString,
      ),
    );
  }
}
