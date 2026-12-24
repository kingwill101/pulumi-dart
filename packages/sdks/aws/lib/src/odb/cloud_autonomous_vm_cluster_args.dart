// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cloud_autonomous_vm_cluster_maintenance_window.dart';
import 'cloud_autonomous_vm_cluster_timeouts.dart';

/// {@template pulumi_odb_cloud_autonomous_vm_cluster_cloud_autonomous_vm_cluster_args_doc}
/// The set of arguments for CloudAutonomousVmCluster.
/// {@endtemplate}
/// {@macro pulumi_odb_cloud_autonomous_vm_cluster_cloud_autonomous_vm_cluster_args_doc}
class const CloudAutonomousVmClusterArgs({
  /// Data storage size allocated for Autonomous Databases in the Autonomous VM cluster, in TB. Changing this will force terraform to create new resource.
  required final pulumi.Input<double> autonomousDataStorageSizeInTbs,

  /// Exadata infrastructure ARN. Changing this will force Terraform to create a new resource. Either the combination of `cloudExadataInfrastructureId` and `odbNetworkId` or `cloudExadataInfrastructureArn` and `odbNetworkArn` must be used.
  final pulumi.Input<String?>? cloudExadataInfrastructureArn,

  /// Exadata infrastructure ID. Changing this will force Terraform to create a new resource. Either the combination of `cloudExadataInfrastructureId` and `odbNetworkId` or `cloudExadataInfrastructureArn` and `odbNetworkArn` must be used.
  final pulumi.Input<String?>? cloudExadataInfrastructureId,

  /// Number of CPU cores enabled per node in the Autonomous VM cluster. Changing this will force terraform to create new resource.
  required final pulumi.Input<int> cpuCoreCountPerNode,

  /// Database servers in the Autonomous VM cluster. Changing this will force terraform to create new resource.
  required final pulumi.Input<List<String>> dbServers,

  /// Description of the Autonomous VM cluster.
  final pulumi.Input<String?>? description,

  /// Display name of the Autonomous VM cluster. Changing this will force terraform to create new resource.
  required final pulumi.Input<String> displayName,

  /// Whether mutual TLS (mTLS) authentication is enabled for the Autonomous VM cluster. Changing this will force terraform to create new resource.
  final pulumi.Input<bool?>? isMtlsEnabledVmCluster,

  /// License model for the Autonomous VM cluster. Valid values are LICENSE_INCLUDED or BRING_YOUR_OWN_LICENSE. Changing this will force terraform to create new resource.
  final pulumi.Input<String?>? licenseModel,

  /// Maintenance window of the Autonomous VM cluster. Changing this will force terraform to create new resource.
  required final pulumi.Input<CloudAutonomousVmClusterMaintenanceWindow>
  maintenanceWindow,

  /// Amount of memory allocated per Oracle Compute Unit, in GB. Changing this will force terraform to create new resource.
  required final pulumi.Input<int> memoryPerOracleComputeUnitInGbs,

  /// ARN of the ODB network associated with this Autonomous VM Cluster. Changing this will force Terraform to create a new resource. Either the combination of `cloudExadataInfrastructureId` and `odbNetworkId` or `cloudExadataInfrastructureArn` and `odbNetworkArn` must be used.
  final pulumi.Input<String?>? odbNetworkArn,

  /// Unique identifier of the ODB network associated with this Autonomous VM Cluster. Changing this will force Terraform to create a new resource. Changing this will create a new resource. Either the combination of `cloudExadataInfrastructureId` and `odbNetworkId` or `cloudExadataInfrastructureArn` and `odbNetworkArn` must be used.
  final pulumi.Input<String?>? odbNetworkId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// SCAN listener port for non-TLS (TCP) protocol. The default is 1521. Changing this will force terraform to create new resource.
  required final pulumi.Input<int> scanListenerPortNonTls,

  /// SCAN listener port for TLS (TCP) protocol. The default is 2484. Changing this will force terraform to create new resource.
  required final pulumi.Input<int> scanListenerPortTls,

  /// Map of tags to assign to the exadata infrastructure. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Time zone of the Autonomous VM cluster. Changing this will force terraform to create new resource.
  final pulumi.Input<String?>? timeZone,
  final pulumi.Input<CloudAutonomousVmClusterTimeouts?>? timeouts,

  /// Total number of Autonomous Container Databases that can be created with the allocated local storage. Changing this will force terraform to create new resource.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<int> totalContainerDatabases,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autonomousDataStorageSizeInTbs': autonomousDataStorageSizeInTbs,
      'cloudExadataInfrastructureArn': ?cloudExadataInfrastructureArn,
      'cloudExadataInfrastructureId': ?cloudExadataInfrastructureId,
      'cpuCoreCountPerNode': cpuCoreCountPerNode,
      'dbServers': dbServers,
      'description': ?description,
      'displayName': displayName,
      'isMtlsEnabledVmCluster': ?isMtlsEnabledVmCluster,
      'licenseModel': ?licenseModel,
      'maintenanceWindow':
          pulumi.Input.mapInputValue<
            CloudAutonomousVmClusterMaintenanceWindow,
            Map<String, dynamic>
          >(maintenanceWindow, (value) => value.toMap()),
      'memoryPerOracleComputeUnitInGbs': memoryPerOracleComputeUnitInGbs,
      'odbNetworkArn': ?odbNetworkArn,
      'odbNetworkId': ?odbNetworkId,
      'region': ?region,
      'scanListenerPortNonTls': scanListenerPortNonTls,
      'scanListenerPortTls': scanListenerPortTls,
      'tags': ?tags,
      'timeZone': ?timeZone,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            CloudAutonomousVmClusterTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'totalContainerDatabases': totalContainerDatabases,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autonomousDataStorageSizeInTbs: pulumi.decodeInput(
        map['autonomousDataStorageSizeInTbs'],
        pulumi.decodeNumber,
      ),
      cloudExadataInfrastructureArn: pulumi.decodeOptionalInput(
        map['cloudExadataInfrastructureArn'],
        pulumi.decodeString,
      ),
      cloudExadataInfrastructureId: pulumi.decodeOptionalInput(
        map['cloudExadataInfrastructureId'],
        pulumi.decodeString,
      ),
      cpuCoreCountPerNode: pulumi.decodeInput(
        map['cpuCoreCountPerNode'],
        pulumi.decodeInt,
      ),
      dbServers: pulumi.decodeInput(
        map['dbServers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      isMtlsEnabledVmCluster: pulumi.decodeOptionalInput(
        map['isMtlsEnabledVmCluster'],
        pulumi.decodeBool,
      ),
      licenseModel: pulumi.decodeOptionalInput(
        map['licenseModel'],
        pulumi.decodeString,
      ),
      maintenanceWindow: pulumi.decodeObjectInput(
        map['maintenanceWindow'],
        CloudAutonomousVmClusterMaintenanceWindow.fromMap,
      ),
      memoryPerOracleComputeUnitInGbs: pulumi.decodeInput(
        map['memoryPerOracleComputeUnitInGbs'],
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
      scanListenerPortNonTls: pulumi.decodeInput(
        map['scanListenerPortNonTls'],
        pulumi.decodeInt,
      ),
      scanListenerPortTls: pulumi.decodeInput(
        map['scanListenerPortTls'],
        pulumi.decodeInt,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeZone: pulumi.decodeOptionalInput(
        map['timeZone'],
        pulumi.decodeString,
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        CloudAutonomousVmClusterTimeouts.fromMap,
      ),
      totalContainerDatabases: pulumi.decodeInput(
        map['totalContainerDatabases'],
        pulumi.decodeInt,
      ),
    );
  }
}
