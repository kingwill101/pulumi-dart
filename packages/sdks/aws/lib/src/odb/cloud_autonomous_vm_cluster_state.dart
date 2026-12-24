// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cloud_autonomous_vm_cluster_maintenance_window.dart';
import 'cloud_autonomous_vm_cluster_timeouts.dart';

/// Input properties used for looking up and filtering CloudAutonomousVmCluster resources.
class const CloudAutonomousVmClusterState({
  /// ARN for the Exadata infrastructure.
  final pulumi.Input<String?>? arn,

  /// Progress of the current operation on the Autonomous VM cluster, as a percentage.
  final pulumi.Input<double?>? autonomousDataStoragePercentage,

  /// Data storage size allocated for Autonomous Databases in the Autonomous VM cluster, in TB. Changing this will force terraform to create new resource.
  final pulumi.Input<double?>? autonomousDataStorageSizeInTbs,

  /// Available data storage space for Autonomous Databases in the Autonomous VM cluster, in TB.
  final pulumi.Input<double?>? availableAutonomousDataStorageSizeInTbs,

  /// Number of Autonomous CDBs that you can create with the currently available storage.
  final pulumi.Input<int?>? availableContainerDatabases,

  /// Number of CPU cores available for allocation to Autonomous Databases.
  final pulumi.Input<double?>? availableCpus,

  /// Exadata infrastructure ARN. Changing this will force Terraform to create a new resource. Either the combination of `cloudExadataInfrastructureId` and `odbNetworkId` or `cloudExadataInfrastructureArn` and `odbNetworkArn` must be used.
  final pulumi.Input<String?>? cloudExadataInfrastructureArn,

  /// Exadata infrastructure ID. Changing this will force Terraform to create a new resource. Either the combination of `cloudExadataInfrastructureId` and `odbNetworkId` or `cloudExadataInfrastructureArn` and `odbNetworkArn` must be used.
  final pulumi.Input<String?>? cloudExadataInfrastructureId,

  /// Compute model of the Autonomous VM cluster: ECPU or OCPU.
  final pulumi.Input<String?>? computeModel,

  /// Total number of CPU cores in the Autonomous VM cluster.
  final pulumi.Input<int?>? cpuCoreCount,

  /// Number of CPU cores enabled per node in the Autonomous VM cluster. Changing this will force terraform to create new resource.
  final pulumi.Input<int?>? cpuCoreCountPerNode,

  /// Percentage of total CPU cores currently in use in the Autonomous VM cluster.
  final pulumi.Input<double?>? cpuPercentage,

  /// Date and time when the Autonomous VM cluster was created.
  final pulumi.Input<String?>? createdAt,

  /// Total data storage allocated to the Autonomous VM cluster, in GB.
  final pulumi.Input<double?>? dataStorageSizeInGbs,

  /// Total data storage allocated to the Autonomous VM cluster, in TB.
  final pulumi.Input<double?>? dataStorageSizeInTbs,

  /// Database servers in the Autonomous VM cluster. Changing this will force terraform to create new resource.
  final pulumi.Input<List<String>?>? dbServers,

  /// Description of the Autonomous VM cluster.
  final pulumi.Input<String?>? description,

  /// Display name of the Autonomous VM cluster. Changing this will force terraform to create new resource.
  final pulumi.Input<String?>? displayName,

  /// Domain name of the Autonomous VM cluster.
  final pulumi.Input<String?>? domain,

  /// Minimum value to which you can scale down the Exadata storage, in TB.
  final pulumi.Input<double?>? exadataStorageInTbsLowestScaledValue,

  /// Hostname of the Autonomous VM cluster.
  final pulumi.Input<String?>? hostname,

  /// Whether mutual TLS (mTLS) authentication is enabled for the Autonomous VM cluster. Changing this will force terraform to create new resource.
  final pulumi.Input<bool?>? isMtlsEnabledVmCluster,

  /// License model for the Autonomous VM cluster. Valid values are LICENSE_INCLUDED or BRING_YOUR_OWN_LICENSE. Changing this will force terraform to create new resource.
  final pulumi.Input<String?>? licenseModel,

  /// Maintenance window of the Autonomous VM cluster. Changing this will force terraform to create new resource.
  final pulumi.Input<CloudAutonomousVmClusterMaintenanceWindow?>?
  maintenanceWindow,

  /// Minimum value to which you can scale down the maximum number of Autonomous CDBs.
  final pulumi.Input<int?>? maxAcdsLowestScaledValue,

  /// Amount of memory allocated per Oracle Compute Unit, in GB. Changing this will force terraform to create new resource.
  final pulumi.Input<int?>? memoryPerOracleComputeUnitInGbs,

  /// Total amount of memory allocated to the Autonomous VM cluster, in gigabytes(GB).
  final pulumi.Input<int?>? memorySizeInGbs,

  /// Number of database server nodes in the Autonomous VM cluster.
  final pulumi.Input<int?>? nodeCount,

  /// Number of Autonomous CDBs that can't be provisioned because of resource constraints.
  final pulumi.Input<int?>? nonProvisionableAutonomousContainerDatabases,

  /// Name of the OCI resource anchor associated with this Autonomous VM cluster.
  final pulumi.Input<String?>? ociResourceAnchorName,

  /// URL for accessing the OCI console page for this Autonomous VM cluster.
  final pulumi.Input<String?>? ociUrl,

  /// Oracle Cloud Identifier (OCID) of the Autonomous VM cluster.
  final pulumi.Input<String?>? ocid,

  /// ARN of the ODB network associated with this Autonomous VM Cluster. Changing this will force Terraform to create a new resource. Either the combination of `cloudExadataInfrastructureId` and `odbNetworkId` or `cloudExadataInfrastructureArn` and `odbNetworkArn` must be used.
  final pulumi.Input<String?>? odbNetworkArn,

  /// Unique identifier of the ODB network associated with this Autonomous VM Cluster. Changing this will force Terraform to create a new resource. Changing this will create a new resource. Either the combination of `cloudExadataInfrastructureId` and `odbNetworkId` or `cloudExadataInfrastructureArn` and `odbNetworkArn` must be used.
  final pulumi.Input<String?>? odbNetworkId,

  /// Local node storage allocated to the Autonomous VM cluster, in gigabytes (GB).
  final pulumi.Input<int?>? odbNodeStorageSizeInGbs,

  /// Progress of the current operation on the Autonomous VM cluster, as a percentage.
  final pulumi.Input<double?>? percentProgress,

  /// Number of Autonomous CDBs that can be provisioned in the Autonomous VM cluster.
  final pulumi.Input<int?>? provisionableAutonomousContainerDatabases,

  /// Number of Autonomous CDBs currently provisioned in the Autonomous VM cluster.
  final pulumi.Input<int?>? provisionedAutonomousContainerDatabases,

  /// Number of CPUs provisioned in the Autonomous VM cluster.
  final pulumi.Input<double?>? provisionedCpus,

  /// Number of CPU cores that can be reclaimed from terminated or scaled-down Autonomous Databases.
  final pulumi.Input<double?>? reclaimableCpus,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Number of CPU cores reserved for system operations and redundancy.
  final pulumi.Input<double?>? reservedCpus,

  /// SCAN listener port for non-TLS (TCP) protocol. The default is 1521. Changing this will force terraform to create new resource.
  final pulumi.Input<int?>? scanListenerPortNonTls,

  /// SCAN listener port for TLS (TCP) protocol. The default is 2484. Changing this will force terraform to create new resource.
  final pulumi.Input<int?>? scanListenerPortTls,

  /// Shape of the Exadata infrastructure for the Autonomous VM cluster.
  final pulumi.Input<String?>? shape,

  /// Status of the Autonomous VM cluster. Possible values include CREATING, AVAILABLE, UPDATING, DELETING, DELETED, FAILED.
  final pulumi.Input<String?>? status,

  /// Additional information about the current status of the Autonomous VM cluster.
  final pulumi.Input<String?>? statusReason,

  /// Map of tags to assign to the exadata infrastructure. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Combined set of user-defined and provider-defined tags.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Expiration date and time of the database SSL certificate.
  final pulumi.Input<String?>? timeDatabaseSslCertificateExpires,

  /// Expiration date and time of the ORDS certificate.
  final pulumi.Input<String?>? timeOrdsCertificateExpires,

  /// Time zone of the Autonomous VM cluster. Changing this will force terraform to create new resource.
  final pulumi.Input<String?>? timeZone,
  final pulumi.Input<CloudAutonomousVmClusterTimeouts?>? timeouts,

  /// Total number of Autonomous Container Databases that can be created with the allocated local storage. Changing this will force terraform to create new resource.
  ///
  /// The following arguments are optional:
  final pulumi.Input<int?>? totalContainerDatabases,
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
      'isMtlsEnabledVmCluster': ?isMtlsEnabledVmCluster,
      'licenseModel': ?licenseModel,
      'maintenanceWindow':
          ?pulumi.Input.mapOptionalInputValue<
            CloudAutonomousVmClusterMaintenanceWindow,
            Map<String, dynamic>
          >(maintenanceWindow, (value) => value.toMap()),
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
      'tagsAll': ?tagsAll,
      'timeDatabaseSslCertificateExpires': ?timeDatabaseSslCertificateExpires,
      'timeOrdsCertificateExpires': ?timeOrdsCertificateExpires,
      'timeZone': ?timeZone,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            CloudAutonomousVmClusterTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'totalContainerDatabases': ?totalContainerDatabases,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      autonomousDataStoragePercentage: pulumi.decodeOptionalInput(
        map['autonomousDataStoragePercentage'],
        pulumi.decodeNumber,
      ),
      autonomousDataStorageSizeInTbs: pulumi.decodeOptionalInput(
        map['autonomousDataStorageSizeInTbs'],
        pulumi.decodeNumber,
      ),
      availableAutonomousDataStorageSizeInTbs: pulumi.decodeOptionalInput(
        map['availableAutonomousDataStorageSizeInTbs'],
        pulumi.decodeNumber,
      ),
      availableContainerDatabases: pulumi.decodeOptionalInput(
        map['availableContainerDatabases'],
        pulumi.decodeInt,
      ),
      availableCpus: pulumi.decodeOptionalInput(
        map['availableCpus'],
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
      computeModel: pulumi.decodeOptionalInput(
        map['computeModel'],
        pulumi.decodeString,
      ),
      cpuCoreCount: pulumi.decodeOptionalInput(
        map['cpuCoreCount'],
        pulumi.decodeInt,
      ),
      cpuCoreCountPerNode: pulumi.decodeOptionalInput(
        map['cpuCoreCountPerNode'],
        pulumi.decodeInt,
      ),
      cpuPercentage: pulumi.decodeOptionalInput(
        map['cpuPercentage'],
        pulumi.decodeNumber,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      dataStorageSizeInGbs: pulumi.decodeOptionalInput(
        map['dataStorageSizeInGbs'],
        pulumi.decodeNumber,
      ),
      dataStorageSizeInTbs: pulumi.decodeOptionalInput(
        map['dataStorageSizeInTbs'],
        pulumi.decodeNumber,
      ),
      dbServers: pulumi.decodeOptionalInput(
        map['dbServers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      domain: pulumi.decodeOptionalInput(map['domain'], pulumi.decodeString),
      exadataStorageInTbsLowestScaledValue: pulumi.decodeOptionalInput(
        map['exadataStorageInTbsLowestScaledValue'],
        pulumi.decodeNumber,
      ),
      hostname: pulumi.decodeOptionalInput(
        map['hostname'],
        pulumi.decodeString,
      ),
      isMtlsEnabledVmCluster: pulumi.decodeOptionalInput(
        map['isMtlsEnabledVmCluster'],
        pulumi.decodeBool,
      ),
      licenseModel: pulumi.decodeOptionalInput(
        map['licenseModel'],
        pulumi.decodeString,
      ),
      maintenanceWindow: pulumi.decodeOptionalObjectInput(
        map['maintenanceWindow'],
        CloudAutonomousVmClusterMaintenanceWindow.fromMap,
      ),
      maxAcdsLowestScaledValue: pulumi.decodeOptionalInput(
        map['maxAcdsLowestScaledValue'],
        pulumi.decodeInt,
      ),
      memoryPerOracleComputeUnitInGbs: pulumi.decodeOptionalInput(
        map['memoryPerOracleComputeUnitInGbs'],
        pulumi.decodeInt,
      ),
      memorySizeInGbs: pulumi.decodeOptionalInput(
        map['memorySizeInGbs'],
        pulumi.decodeInt,
      ),
      nodeCount: pulumi.decodeOptionalInput(map['nodeCount'], pulumi.decodeInt),
      nonProvisionableAutonomousContainerDatabases: pulumi.decodeOptionalInput(
        map['nonProvisionableAutonomousContainerDatabases'],
        pulumi.decodeInt,
      ),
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
      odbNodeStorageSizeInGbs: pulumi.decodeOptionalInput(
        map['odbNodeStorageSizeInGbs'],
        pulumi.decodeInt,
      ),
      percentProgress: pulumi.decodeOptionalInput(
        map['percentProgress'],
        pulumi.decodeNumber,
      ),
      provisionableAutonomousContainerDatabases: pulumi.decodeOptionalInput(
        map['provisionableAutonomousContainerDatabases'],
        pulumi.decodeInt,
      ),
      provisionedAutonomousContainerDatabases: pulumi.decodeOptionalInput(
        map['provisionedAutonomousContainerDatabases'],
        pulumi.decodeInt,
      ),
      provisionedCpus: pulumi.decodeOptionalInput(
        map['provisionedCpus'],
        pulumi.decodeNumber,
      ),
      reclaimableCpus: pulumi.decodeOptionalInput(
        map['reclaimableCpus'],
        pulumi.decodeNumber,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      reservedCpus: pulumi.decodeOptionalInput(
        map['reservedCpus'],
        pulumi.decodeNumber,
      ),
      scanListenerPortNonTls: pulumi.decodeOptionalInput(
        map['scanListenerPortNonTls'],
        pulumi.decodeInt,
      ),
      scanListenerPortTls: pulumi.decodeOptionalInput(
        map['scanListenerPortTls'],
        pulumi.decodeInt,
      ),
      shape: pulumi.decodeOptionalInput(map['shape'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      statusReason: pulumi.decodeOptionalInput(
        map['statusReason'],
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
      timeDatabaseSslCertificateExpires: pulumi.decodeOptionalInput(
        map['timeDatabaseSslCertificateExpires'],
        pulumi.decodeString,
      ),
      timeOrdsCertificateExpires: pulumi.decodeOptionalInput(
        map['timeOrdsCertificateExpires'],
        pulumi.decodeString,
      ),
      timeZone: pulumi.decodeOptionalInput(
        map['timeZone'],
        pulumi.decodeString,
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        CloudAutonomousVmClusterTimeouts.fromMap,
      ),
      totalContainerDatabases: pulumi.decodeOptionalInput(
        map['totalContainerDatabases'],
        pulumi.decodeInt,
      ),
    );
  }
}
