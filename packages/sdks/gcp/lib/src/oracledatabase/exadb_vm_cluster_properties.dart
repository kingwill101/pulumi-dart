// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'exadb_vm_cluster_properties_data_collection_options.dart';
import 'exadb_vm_cluster_properties_time_zone.dart';
import 'exadb_vm_cluster_properties_vm_file_system_storage.dart';

class const ExadbVmClusterProperties({
  /// The number of additional ECPUs per node for an Exadata VM cluster on
  /// exascale infrastructure.
  final pulumi.Input<int?>? additionalEcpuCountPerNode,

  /// The cluster name for Exascale vm cluster. The cluster name must begin with
  /// an alphabetic character and may contain hyphens(-) but can not contain
  /// underscores(_). It should be not more than 11 characters and is not case
  /// sensitive.
  /// OCI Cluster name.
  final pulumi.Input<String?>? clusterName,

  /// Data collection options for diagnostics.
  /// https://docs.oracle.com/en-us/iaas/api/#/en/database/20160918/datatypes/DataCollectionOptions
  /// Structure is documented below.
  final pulumi.Input<ExadbVmClusterPropertiesDataCollectionOptions?>?
  dataCollectionOptions,

  /// The number of ECPUs enabled per node for an exadata vm cluster on
  /// exascale infrastructure.
  required final pulumi.Input<int> enabledEcpuCountPerNode,

  /// The name of ExascaleDbStorageVault associated with the ExadbVmCluster.
  /// It can refer to an existing ExascaleDbStorageVault. Or a new one can be
  /// created during the ExadbVmCluster creation (requires
  /// storageVaultProperties to be set).
  /// Format:
  /// projects/{project}/locations/{location}/exascaleDbStorageVaults/{exascale_db_storage_vault}
  required final pulumi.Input<String> exascaleDbStorageVault,

  /// (Output)
  /// The Oracle Grid Infrastructure (GI) software version.
  final pulumi.Input<String?>? giVersion,

  /// Grid Infrastructure Version.
  required final pulumi.Input<String> gridImageId,

  /// (Output)
  /// The hostname of the ExadbVmCluster.
  final pulumi.Input<String?>? hostname,

  /// Prefix for VM cluster host names.
  required final pulumi.Input<String> hostnamePrefix,

  /// The license type of the ExadbVmCluster.
  /// Possible values:
  /// LICENSE_INCLUDED
  /// BRING_YOUR_OWN_LICENSE
  final pulumi.Input<String?>? licenseModel,

  /// (Output)
  /// State of the cluster.
  /// Possible values:
  /// PROVISIONING
  /// AVAILABLE
  /// UPDATING
  /// TERMINATING
  /// TERMINATED
  /// FAILED
  /// MAINTENANCE_IN_PROGRESS
  final pulumi.Input<String?>? lifecycleState,

  /// (Output)
  /// Memory per VM (GB) (Read-only): Shows the amount of memory allocated to
  /// each VM. Memory is calculated based on 2.75 GB per Total ECPUs.
  final pulumi.Input<int?>? memorySizeGb,

  /// The number of nodes/VMs in the ExadbVmCluster.
  required final pulumi.Input<int> nodeCount,

  /// (Output)
  /// Deep link to the OCI console to view this resource.
  final pulumi.Input<String?>? ociUri,

  /// SCAN listener port - TCP
  final pulumi.Input<int?>? scanListenerPortTcp,

  /// The shape attribute of the VM cluster. The type of Exascale storage used
  /// for Exadata VM cluster. The default is SMART_STORAGE which supports Oracle
  /// Database 23ai and later
  /// Possible values:
  /// SMART_STORAGE
  /// BLOCK_STORAGE
  required final pulumi.Input<String> shapeAttribute,

  /// The SSH public keys for the ExadbVmCluster.
  required final pulumi.Input<List<String>> sshPublicKeys,

  /// Represents a time zone from the
  /// [IANA Time Zone Database](https://www.iana.org/time-zones).
  /// Structure is documented below.
  final pulumi.Input<ExadbVmClusterPropertiesTimeZone?>? timeZone,

  /// The storage allocation for the exadbvmcluster, in gigabytes (GB).
  /// Structure is documented below.
  required final pulumi.Input<ExadbVmClusterPropertiesVmFileSystemStorage>
  vmFileSystemStorage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalEcpuCountPerNode': ?additionalEcpuCountPerNode,
      'clusterName': ?clusterName,
      'dataCollectionOptions':
          ?pulumi.Input.mapOptionalInputValue<
            ExadbVmClusterPropertiesDataCollectionOptions,
            Map<String, dynamic>
          >(dataCollectionOptions, (value) => value.toMap()),
      'enabledEcpuCountPerNode': enabledEcpuCountPerNode,
      'exascaleDbStorageVault': exascaleDbStorageVault,
      'giVersion': ?giVersion,
      'gridImageId': gridImageId,
      'hostname': ?hostname,
      'hostnamePrefix': hostnamePrefix,
      'licenseModel': ?licenseModel,
      'lifecycleState': ?lifecycleState,
      'memorySizeGb': ?memorySizeGb,
      'nodeCount': nodeCount,
      'ociUri': ?ociUri,
      'scanListenerPortTcp': ?scanListenerPortTcp,
      'shapeAttribute': shapeAttribute,
      'sshPublicKeys': sshPublicKeys,
      'timeZone':
          ?pulumi.Input.mapOptionalInputValue<
            ExadbVmClusterPropertiesTimeZone,
            Map<String, dynamic>
          >(timeZone, (value) => value.toMap()),
      'vmFileSystemStorage':
          pulumi.Input.mapInputValue<
            ExadbVmClusterPropertiesVmFileSystemStorage,
            Map<String, dynamic>
          >(vmFileSystemStorage, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalEcpuCountPerNode: pulumi.decodeOptionalInput(
        map['additionalEcpuCountPerNode'],
        pulumi.decodeInt,
      ),
      clusterName: pulumi.decodeOptionalInput(
        map['clusterName'],
        pulumi.decodeString,
      ),
      dataCollectionOptions: pulumi.decodeOptionalObjectInput(
        map['dataCollectionOptions'],
        ExadbVmClusterPropertiesDataCollectionOptions.fromMap,
      ),
      enabledEcpuCountPerNode: pulumi.decodeInput(
        map['enabledEcpuCountPerNode'],
        pulumi.decodeInt,
      ),
      exascaleDbStorageVault: pulumi.decodeInput(
        map['exascaleDbStorageVault'],
        pulumi.decodeString,
      ),
      giVersion: pulumi.decodeOptionalInput(
        map['giVersion'],
        pulumi.decodeString,
      ),
      gridImageId: pulumi.decodeInput(map['gridImageId'], pulumi.decodeString),
      hostname: pulumi.decodeOptionalInput(
        map['hostname'],
        pulumi.decodeString,
      ),
      hostnamePrefix: pulumi.decodeInput(
        map['hostnamePrefix'],
        pulumi.decodeString,
      ),
      licenseModel: pulumi.decodeOptionalInput(
        map['licenseModel'],
        pulumi.decodeString,
      ),
      lifecycleState: pulumi.decodeOptionalInput(
        map['lifecycleState'],
        pulumi.decodeString,
      ),
      memorySizeGb: pulumi.decodeOptionalInput(
        map['memorySizeGb'],
        pulumi.decodeInt,
      ),
      nodeCount: pulumi.decodeInput(map['nodeCount'], pulumi.decodeInt),
      ociUri: pulumi.decodeOptionalInput(map['ociUri'], pulumi.decodeString),
      scanListenerPortTcp: pulumi.decodeOptionalInput(
        map['scanListenerPortTcp'],
        pulumi.decodeInt,
      ),
      shapeAttribute: pulumi.decodeInput(
        map['shapeAttribute'],
        pulumi.decodeString,
      ),
      sshPublicKeys: pulumi.decodeInput(
        map['sshPublicKeys'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      timeZone: pulumi.decodeOptionalObjectInput(
        map['timeZone'],
        ExadbVmClusterPropertiesTimeZone.fromMap,
      ),
      vmFileSystemStorage: pulumi.decodeObjectInput(
        map['vmFileSystemStorage'],
        ExadbVmClusterPropertiesVmFileSystemStorage.fromMap,
      ),
    );
  }
}
