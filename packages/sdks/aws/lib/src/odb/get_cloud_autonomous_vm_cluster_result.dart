// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cloud_autonomous_vm_cluster_maintenance_window.dart';

/// Result data returned by getCloudAutonomousVmCluster.
class const GetCloudAutonomousVmClusterResult({
  /// ARN for the Exadata infrastructure.
  final String? arn,

  /// Percentage of data storage currently in use for Autonomous Databases in the Autonomous VM cluster.
  final double? autonomousDataStoragePercentage,

  /// Data storage size allocated for Autonomous Databases in the Autonomous VM cluster, in TB.
  final double? autonomousDataStorageSizeInTbs,

  /// Available data storage space for Autonomous Databases in the Autonomous VM cluster, in TB.
  final double? availableAutonomousDataStorageSizeInTbs,

  /// Number of Autonomous CDBs that you can create with the currently available storage.
  final int? availableContainerDatabases,

  /// Number of CPU cores available for allocation to Autonomous Databases.
  final double? availableCpus,

  /// Cloud exadata infrastructure ARN associated with this cloud autonomous VM cluster.
  final String? cloudExadataInfrastructureArn,

  /// Cloud exadata infrastructure ID associated with this cloud autonomous VM cluster.
  final String? cloudExadataInfrastructureId,

  /// Compute model of the Autonomous VM cluster: ECPU or OCPU.
  final String? computeModel,

  /// Total number of CPU cores in the Autonomous VM cluster.
  final int? cpuCoreCount,

  /// Number of CPU cores enabled per node in the Autonomous VM cluster.
  final int? cpuCoreCountPerNode,

  /// Percentage of total CPU cores currently in use in the Autonomous VM cluster.
  final double? cpuPercentage,

  /// Date and time when the Autonomous VM cluster was created.
  final String? createdAt,

  /// Total data storage allocated to the Autonomous VM cluster, in GB.
  final double? dataStorageSizeInGbs,

  /// Total data storage allocated to the Autonomous VM cluster, in TB.
  final double? dataStorageSizeInTbs,

  /// List of database servers associated with the Autonomous VM cluster.
  final List<String>? dbServers,

  /// User-provided description of the Autonomous VM cluster.
  final String? description,

  /// Display name of the Autonomous VM cluster.
  final String? displayName,

  /// Domain name of the Autonomous VM cluster.
  final String? domain,

  /// Minimum value to which you can scale down the Exadata storage, in TB.
  final double? exadataStorageInTbsLowestScaledValue,

  /// Hostname of the Autonomous VM cluster.
  final String? hostname,
  final String? id,

  /// Whether mutual TLS (mTLS) authentication is enabled for the Autonomous VM cluster.
  final bool? isMtlsEnabledVmCluster,

  /// Oracle license model that applies to the Autonomous VM cluster. Valid values are LICENSE_INCLUDED or BRING_YOUR_OWN_LICENSE.
  final String? licenseModel,

  /// Maintenance window for the Autonomous VM cluster.
  final List<GetCloudAutonomousVmClusterMaintenanceWindow>? maintenanceWindows,

  /// Minimum value to which you can scale down the maximum number of Autonomous CDBs.
  final int? maxAcdsLowestScaledValue,

  /// Amount of memory allocated per Oracle Compute Unit, in GB.
  final int? memoryPerOracleComputeUnitInGbs,

  /// Total amount of memory allocated to the Autonomous VM cluster, in gigabytes (GB).
  final int? memorySizeInGbs,

  /// Number of database server nodes in the Autonomous VM cluster.
  final int? nodeCount,

  /// Number of Autonomous CDBs that can't be provisioned because of resource constraints.
  final int? nonProvisionableAutonomousContainerDatabases,

  /// Name of the OCI resource anchor associated with this Autonomous VM cluster.
  final String? ociResourceAnchorName,

  /// URL for accessing the OCI console page for this Autonomous VM cluster.
  final String? ociUrl,

  /// Oracle Cloud Identifier (OCID) of the Autonomous VM cluster.
  final String? ocid,

  /// ARN of the ODB network associated with this Autonomous VM cluster.
  final String? odbNetworkArn,

  /// Unique identifier of the ODB network associated with this Autonomous VM cluster.
  final String? odbNetworkId,

  /// Local node storage allocated to the Autonomous VM cluster, in gigabytes (GB).
  final int? odbNodeStorageSizeInGbs,

  /// Progress of the current operation on the Autonomous VM cluster, as a percentage.
  final double? percentProgress,

  /// Number of Autonomous CDBs that can be provisioned in the Autonomous VM cluster.
  final int? provisionableAutonomousContainerDatabases,

  /// Number of Autonomous CDBs currently provisioned in the Autonomous VM cluster.
  final int? provisionedAutonomousContainerDatabases,

  /// Number of CPU cores currently provisioned in the Autonomous VM cluster.
  final double? provisionedCpus,

  /// Number of CPU cores that can be reclaimed from terminated or scaled-down Autonomous Databases.
  final double? reclaimableCpus,
  final String? region,

  /// Number of CPU cores reserved for system operations and redundancy.
  final double? reservedCpus,

  /// SCAN listener port for non-TLS (TCP) protocol. The default is 1521.
  final int? scanListenerPortNonTls,

  /// SCAN listener port for TLS (TCP) protocol. The default is 2484.
  final int? scanListenerPortTls,

  /// Shape of the Exadata infrastructure for the Autonomous VM cluster.
  final String? shape,

  /// Status of the Autonomous VM cluster.
  final String? status,

  /// Additional information about the current status of the Autonomous VM cluster.
  final String? statusReason,

  /// Map of tags to assign to the exadata infrastructure. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final Map<String, String>? tags,

  /// Expiration date and time of the database SSL certificate.
  final String? timeDatabaseSslCertificateExpires,

  /// Expiration date and time of the Oracle REST Data Services (ORDS) certificate.
  final String? timeOrdsCertificateExpires,

  /// Time zone of the Autonomous VM cluster.
  final String? timeZone,

  /// Total number of Autonomous Container Databases that can be created with the allocated local storage.
  final int? totalContainerDatabases,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'autonomousDataStoragePercentage': ?autonomousDataStoragePercentage,
      'autonomousDataStorageSizeInTbs': ?autonomousDataStorageSizeInTbs,
      'availableAutonomousDataStorageSizeInTbs':
          ?availableAutonomousDataStorageSizeInTbs,
      'availableContainerDatabases': ?availableContainerDatabases,
      'availableCpus': ?availableCpus,
      'cloudExadataInfrastructureArn': ?cloudExadataInfrastructureArn,
      'cloudExadataInfrastructureId': ?cloudExadataInfrastructureId,
      'computeModel': ?computeModel,
      'cpuCoreCount': ?cpuCoreCount,
      'cpuCoreCountPerNode': ?cpuCoreCountPerNode,
      'cpuPercentage': ?cpuPercentage,
      'createdAt': ?createdAt,
      'dataStorageSizeInGbs': ?dataStorageSizeInGbs,
      'dataStorageSizeInTbs': ?dataStorageSizeInTbs,
      'dbServers': ?dbServers,
      'description': ?description,
      'displayName': ?displayName,
      'domain': ?domain,
      'exadataStorageInTbsLowestScaledValue':
          ?exadataStorageInTbsLowestScaledValue,
      'hostname': ?hostname,
      'id': ?id,
      'isMtlsEnabledVmCluster': ?isMtlsEnabledVmCluster,
      'licenseModel': ?licenseModel,
      'maintenanceWindows': ?switch (maintenanceWindows) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetCloudAutonomousVmClusterMaintenanceWindow,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'maxAcdsLowestScaledValue': ?maxAcdsLowestScaledValue,
      'memoryPerOracleComputeUnitInGbs': ?memoryPerOracleComputeUnitInGbs,
      'memorySizeInGbs': ?memorySizeInGbs,
      'nodeCount': ?nodeCount,
      'nonProvisionableAutonomousContainerDatabases':
          ?nonProvisionableAutonomousContainerDatabases,
      'ociResourceAnchorName': ?ociResourceAnchorName,
      'ociUrl': ?ociUrl,
      'ocid': ?ocid,
      'odbNetworkArn': ?odbNetworkArn,
      'odbNetworkId': ?odbNetworkId,
      'odbNodeStorageSizeInGbs': ?odbNodeStorageSizeInGbs,
      'percentProgress': ?percentProgress,
      'provisionableAutonomousContainerDatabases':
          ?provisionableAutonomousContainerDatabases,
      'provisionedAutonomousContainerDatabases':
          ?provisionedAutonomousContainerDatabases,
      'provisionedCpus': ?provisionedCpus,
      'reclaimableCpus': ?reclaimableCpus,
      'region': ?region,
      'reservedCpus': ?reservedCpus,
      'scanListenerPortNonTls': ?scanListenerPortNonTls,
      'scanListenerPortTls': ?scanListenerPortTls,
      'shape': ?shape,
      'status': ?status,
      'statusReason': ?statusReason,
      'tags': ?tags,
      'timeDatabaseSslCertificateExpires': ?timeDatabaseSslCertificateExpires,
      'timeOrdsCertificateExpires': ?timeOrdsCertificateExpires,
      'timeZone': ?timeZone,
      'totalContainerDatabases': ?totalContainerDatabases,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      autonomousDataStoragePercentage: pulumi.decodeOptional(
        map['autonomousDataStoragePercentage'],
        pulumi.decodeNumber,
      ),
      autonomousDataStorageSizeInTbs: pulumi.decodeOptional(
        map['autonomousDataStorageSizeInTbs'],
        pulumi.decodeNumber,
      ),
      availableAutonomousDataStorageSizeInTbs: pulumi.decodeOptional(
        map['availableAutonomousDataStorageSizeInTbs'],
        pulumi.decodeNumber,
      ),
      availableContainerDatabases: pulumi.decodeOptional(
        map['availableContainerDatabases'],
        pulumi.decodeInt,
      ),
      availableCpus: pulumi.decodeOptional(
        map['availableCpus'],
        pulumi.decodeNumber,
      ),
      cloudExadataInfrastructureArn: pulumi.decodeOptional(
        map['cloudExadataInfrastructureArn'],
        pulumi.decodeString,
      ),
      cloudExadataInfrastructureId: pulumi.decodeOptional(
        map['cloudExadataInfrastructureId'],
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
      cpuCoreCountPerNode: pulumi.decodeOptional(
        map['cpuCoreCountPerNode'],
        pulumi.decodeInt,
      ),
      cpuPercentage: pulumi.decodeOptional(
        map['cpuPercentage'],
        pulumi.decodeNumber,
      ),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      dataStorageSizeInGbs: pulumi.decodeOptional(
        map['dataStorageSizeInGbs'],
        pulumi.decodeNumber,
      ),
      dataStorageSizeInTbs: pulumi.decodeOptional(
        map['dataStorageSizeInTbs'],
        pulumi.decodeNumber,
      ),
      dbServers: pulumi.decodeOptional(
        map['dbServers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      domain: pulumi.decodeOptional(map['domain'], pulumi.decodeString),
      exadataStorageInTbsLowestScaledValue: pulumi.decodeOptional(
        map['exadataStorageInTbsLowestScaledValue'],
        pulumi.decodeNumber,
      ),
      hostname: pulumi.decodeOptional(map['hostname'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      isMtlsEnabledVmCluster: pulumi.decodeOptional(
        map['isMtlsEnabledVmCluster'],
        pulumi.decodeBool,
      ),
      licenseModel: pulumi.decodeOptional(
        map['licenseModel'],
        pulumi.decodeString,
      ),
      maintenanceWindows: pulumi.decodeOptional(
        map['maintenanceWindows'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCloudAutonomousVmClusterMaintenanceWindow.fromMap,
        ),
      ),
      maxAcdsLowestScaledValue: pulumi.decodeOptional(
        map['maxAcdsLowestScaledValue'],
        pulumi.decodeInt,
      ),
      memoryPerOracleComputeUnitInGbs: pulumi.decodeOptional(
        map['memoryPerOracleComputeUnitInGbs'],
        pulumi.decodeInt,
      ),
      memorySizeInGbs: pulumi.decodeOptional(
        map['memorySizeInGbs'],
        pulumi.decodeInt,
      ),
      nodeCount: pulumi.decodeOptional(map['nodeCount'], pulumi.decodeInt),
      nonProvisionableAutonomousContainerDatabases: pulumi.decodeOptional(
        map['nonProvisionableAutonomousContainerDatabases'],
        pulumi.decodeInt,
      ),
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
      odbNodeStorageSizeInGbs: pulumi.decodeOptional(
        map['odbNodeStorageSizeInGbs'],
        pulumi.decodeInt,
      ),
      percentProgress: pulumi.decodeOptional(
        map['percentProgress'],
        pulumi.decodeNumber,
      ),
      provisionableAutonomousContainerDatabases: pulumi.decodeOptional(
        map['provisionableAutonomousContainerDatabases'],
        pulumi.decodeInt,
      ),
      provisionedAutonomousContainerDatabases: pulumi.decodeOptional(
        map['provisionedAutonomousContainerDatabases'],
        pulumi.decodeInt,
      ),
      provisionedCpus: pulumi.decodeOptional(
        map['provisionedCpus'],
        pulumi.decodeNumber,
      ),
      reclaimableCpus: pulumi.decodeOptional(
        map['reclaimableCpus'],
        pulumi.decodeNumber,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      reservedCpus: pulumi.decodeOptional(
        map['reservedCpus'],
        pulumi.decodeNumber,
      ),
      scanListenerPortNonTls: pulumi.decodeOptional(
        map['scanListenerPortNonTls'],
        pulumi.decodeInt,
      ),
      scanListenerPortTls: pulumi.decodeOptional(
        map['scanListenerPortTls'],
        pulumi.decodeInt,
      ),
      shape: pulumi.decodeOptional(map['shape'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      statusReason: pulumi.decodeOptional(
        map['statusReason'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeDatabaseSslCertificateExpires: pulumi.decodeOptional(
        map['timeDatabaseSslCertificateExpires'],
        pulumi.decodeString,
      ),
      timeOrdsCertificateExpires: pulumi.decodeOptional(
        map['timeOrdsCertificateExpires'],
        pulumi.decodeString,
      ),
      timeZone: pulumi.decodeOptional(map['timeZone'], pulumi.decodeString),
      totalContainerDatabases: pulumi.decodeOptional(
        map['totalContainerDatabases'],
        pulumi.decodeInt,
      ),
    );
  }
}
