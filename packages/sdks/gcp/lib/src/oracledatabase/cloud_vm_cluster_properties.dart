// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cloud_vm_cluster_properties_diagnostics_data_collection_options.dart';
import 'cloud_vm_cluster_properties_time_zone.dart';

class const CloudVmClusterProperties({
  /// OCI Cluster name.
  final pulumi.Input<String?>? clusterName,

  /// (Output)
  /// Compartment ID of cluster.
  final pulumi.Input<String?>? compartmentId,

  /// Number of enabled CPU cores.
  required final pulumi.Input<int> cpuCoreCount,

  /// The data disk group size to be allocated in TBs.
  final pulumi.Input<double?>? dataStorageSizeTb,

  /// Local storage per VM
  final pulumi.Input<int?>? dbNodeStorageSizeGb,

  /// OCID of database servers.
  final pulumi.Input<List<String>?>? dbServerOcids,

  /// Data collection options for diagnostics.
  /// Structure is documented below.
  final pulumi.Input<CloudVmClusterPropertiesDiagnosticsDataCollectionOptions?>?
  diagnosticsDataCollectionOptions,

  /// The type of redundancy.
  /// Possible values:
  /// DISK_REDUNDANCY_UNSPECIFIED
  /// HIGH
  /// NORMAL
  final pulumi.Input<String?>? diskRedundancy,

  /// (Output)
  /// DNS listener IP.
  final pulumi.Input<String?>? dnsListenerIp,

  /// (Output)
  /// Parent DNS domain where SCAN DNS and hosts names are qualified.
  /// ex: ocispdelegated.ocisp10jvnet.oraclevcn.com
  final pulumi.Input<String?>? domain,

  /// Grid Infrastructure Version.
  final pulumi.Input<String?>? giVersion,

  /// (Output)
  /// host name without domain.
  /// format: "-" with some suffix.
  /// ex: sp2-yi0xq where "sp2" is the hostname_prefix.
  final pulumi.Input<String?>? hostname,

  /// Prefix for VM cluster host names.
  final pulumi.Input<String?>? hostnamePrefix,

  /// License type of VM Cluster.
  /// Possible values:
  /// LICENSE_TYPE_UNSPECIFIED
  /// LICENSE_INCLUDED
  /// BRING_YOUR_OWN_LICENSE
  required final pulumi.Input<String> licenseType,

  /// Use local backup.
  final pulumi.Input<bool?>? localBackupEnabled,

  /// Memory allocated in GBs.
  final pulumi.Input<int?>? memorySizeGb,

  /// Number of database servers.
  final pulumi.Input<int?>? nodeCount,

  /// (Output)
  /// Deep link to the OCI console to view this resource.
  final pulumi.Input<String?>? ociUrl,

  /// (Output)
  /// Oracle Cloud Infrastructure ID of VM Cluster.
  final pulumi.Input<String?>? ocid,

  /// OCPU count per VM. Minimum is 0.1.
  final pulumi.Input<double?>? ocpuCount,

  /// (Output)
  /// SCAN DNS name.
  /// ex: sp2-yi0xq-scan.ocispdelegated.ocisp10jvnet.oraclevcn.com
  final pulumi.Input<String?>? scanDns,

  /// (Output)
  /// OCID of scan DNS record.
  final pulumi.Input<String?>? scanDnsRecordId,

  /// (Output)
  /// OCIDs of scan IPs.
  final pulumi.Input<List<String>?>? scanIpIds,

  /// SCAN listener port - TCP
  final pulumi.Input<int?>? scanListenerPortTcp,

  /// SCAN listener port - TLS
  final pulumi.Input<int?>? scanListenerPortTcpSsl,

  /// (Output)
  /// Shape of VM Cluster.
  final pulumi.Input<String?>? shape,

  /// Use exadata sparse snapshots.
  final pulumi.Input<bool?>? sparseDiskgroupEnabled,

  /// SSH public keys to be stored with cluster.
  final pulumi.Input<List<String>?>? sshPublicKeys,

  /// (Output)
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
  final pulumi.Input<String?>? state,

  /// (Output)
  /// The storage management type of the VM Cluster.
  /// Possible values:
  /// STORAGE_MANAGEMENT_TYPE_UNSPECIFIED
  /// ASM
  /// EXASCALE
  final pulumi.Input<String?>? storageManagementType,

  /// (Output)
  /// The storage allocation for the disk group, in gigabytes (GB).
  final pulumi.Input<int?>? storageSizeGb,

  /// (Output)
  /// Operating system version of the image.
  final pulumi.Input<String?>? systemVersion,

  /// Represents a time zone from the
  /// [IANA Time Zone Database](https://www.iana.org/time-zones).
  /// Structure is documented below.
  final pulumi.Input<CloudVmClusterPropertiesTimeZone?>? timeZone,

  /// Specifies whether VM backups are stored on local DB server storage or Exascale storage.
  /// Possible values:
  /// VM_BACKUP_STORAGE_TYPE_UNSPECIFIED
  /// VM_BACKUP_STORAGE_TYPE_LOCAL
  /// VM_BACKUP_STORAGE_TYPE_EXASCALE
  final pulumi.Input<String?>? vmBackupStorageType,

  /// Specifies whether VM file system storage / VM images are stored on local DB server storage or Exascale storage.
  /// Possible values:
  /// VM_FILE_SYSTEM_STORAGE_TYPE_UNSPECIFIED
  /// VM_FILE_SYSTEM_STORAGE_TYPE_LOCAL
  /// VM_FILE_SYSTEM_STORAGE_TYPE_EXASCALE
  final pulumi.Input<String?>? vmFileSystemStorageType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterName': ?clusterName,
      'compartmentId': ?compartmentId,
      'cpuCoreCount': cpuCoreCount,
      'dataStorageSizeTb': ?dataStorageSizeTb,
      'dbNodeStorageSizeGb': ?dbNodeStorageSizeGb,
      'dbServerOcids': ?dbServerOcids,
      'diagnosticsDataCollectionOptions':
          ?pulumi.Input.mapOptionalInputValue<
            CloudVmClusterPropertiesDiagnosticsDataCollectionOptions,
            Map<String, dynamic>
          >(diagnosticsDataCollectionOptions, (value) => value.toMap()),
      'diskRedundancy': ?diskRedundancy,
      'dnsListenerIp': ?dnsListenerIp,
      'domain': ?domain,
      'giVersion': ?giVersion,
      'hostname': ?hostname,
      'hostnamePrefix': ?hostnamePrefix,
      'licenseType': licenseType,
      'localBackupEnabled': ?localBackupEnabled,
      'memorySizeGb': ?memorySizeGb,
      'nodeCount': ?nodeCount,
      'ociUrl': ?ociUrl,
      'ocid': ?ocid,
      'ocpuCount': ?ocpuCount,
      'scanDns': ?scanDns,
      'scanDnsRecordId': ?scanDnsRecordId,
      'scanIpIds': ?scanIpIds,
      'scanListenerPortTcp': ?scanListenerPortTcp,
      'scanListenerPortTcpSsl': ?scanListenerPortTcpSsl,
      'shape': ?shape,
      'sparseDiskgroupEnabled': ?sparseDiskgroupEnabled,
      'sshPublicKeys': ?sshPublicKeys,
      'state': ?state,
      'storageManagementType': ?storageManagementType,
      'storageSizeGb': ?storageSizeGb,
      'systemVersion': ?systemVersion,
      'timeZone':
          ?pulumi.Input.mapOptionalInputValue<
            CloudVmClusterPropertiesTimeZone,
            Map<String, dynamic>
          >(timeZone, (value) => value.toMap()),
      'vmBackupStorageType': ?vmBackupStorageType,
      'vmFileSystemStorageType': ?vmFileSystemStorageType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterName: pulumi.decodeOptionalInput(
        map['clusterName'],
        pulumi.decodeString,
      ),
      compartmentId: pulumi.decodeOptionalInput(
        map['compartmentId'],
        pulumi.decodeString,
      ),
      cpuCoreCount: pulumi.decodeInput(map['cpuCoreCount'], pulumi.decodeInt),
      dataStorageSizeTb: pulumi.decodeOptionalInput(
        map['dataStorageSizeTb'],
        pulumi.decodeNumber,
      ),
      dbNodeStorageSizeGb: pulumi.decodeOptionalInput(
        map['dbNodeStorageSizeGb'],
        pulumi.decodeInt,
      ),
      dbServerOcids: pulumi.decodeOptionalInput(
        map['dbServerOcids'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      diagnosticsDataCollectionOptions: pulumi.decodeOptionalObjectInput(
        map['diagnosticsDataCollectionOptions'],
        CloudVmClusterPropertiesDiagnosticsDataCollectionOptions.fromMap,
      ),
      diskRedundancy: pulumi.decodeOptionalInput(
        map['diskRedundancy'],
        pulumi.decodeString,
      ),
      dnsListenerIp: pulumi.decodeOptionalInput(
        map['dnsListenerIp'],
        pulumi.decodeString,
      ),
      domain: pulumi.decodeOptionalInput(map['domain'], pulumi.decodeString),
      giVersion: pulumi.decodeOptionalInput(
        map['giVersion'],
        pulumi.decodeString,
      ),
      hostname: pulumi.decodeOptionalInput(
        map['hostname'],
        pulumi.decodeString,
      ),
      hostnamePrefix: pulumi.decodeOptionalInput(
        map['hostnamePrefix'],
        pulumi.decodeString,
      ),
      licenseType: pulumi.decodeInput(map['licenseType'], pulumi.decodeString),
      localBackupEnabled: pulumi.decodeOptionalInput(
        map['localBackupEnabled'],
        pulumi.decodeBool,
      ),
      memorySizeGb: pulumi.decodeOptionalInput(
        map['memorySizeGb'],
        pulumi.decodeInt,
      ),
      nodeCount: pulumi.decodeOptionalInput(map['nodeCount'], pulumi.decodeInt),
      ociUrl: pulumi.decodeOptionalInput(map['ociUrl'], pulumi.decodeString),
      ocid: pulumi.decodeOptionalInput(map['ocid'], pulumi.decodeString),
      ocpuCount: pulumi.decodeOptionalInput(
        map['ocpuCount'],
        pulumi.decodeNumber,
      ),
      scanDns: pulumi.decodeOptionalInput(map['scanDns'], pulumi.decodeString),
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
      scanListenerPortTcpSsl: pulumi.decodeOptionalInput(
        map['scanListenerPortTcpSsl'],
        pulumi.decodeInt,
      ),
      shape: pulumi.decodeOptionalInput(map['shape'], pulumi.decodeString),
      sparseDiskgroupEnabled: pulumi.decodeOptionalInput(
        map['sparseDiskgroupEnabled'],
        pulumi.decodeBool,
      ),
      sshPublicKeys: pulumi.decodeOptionalInput(
        map['sshPublicKeys'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      storageManagementType: pulumi.decodeOptionalInput(
        map['storageManagementType'],
        pulumi.decodeString,
      ),
      storageSizeGb: pulumi.decodeOptionalInput(
        map['storageSizeGb'],
        pulumi.decodeInt,
      ),
      systemVersion: pulumi.decodeOptionalInput(
        map['systemVersion'],
        pulumi.decodeString,
      ),
      timeZone: pulumi.decodeOptionalObjectInput(
        map['timeZone'],
        CloudVmClusterPropertiesTimeZone.fromMap,
      ),
      vmBackupStorageType: pulumi.decodeOptionalInput(
        map['vmBackupStorageType'],
        pulumi.decodeString,
      ),
      vmFileSystemStorageType: pulumi.decodeOptionalInput(
        map['vmFileSystemStorageType'],
        pulumi.decodeString,
      ),
    );
  }
}
