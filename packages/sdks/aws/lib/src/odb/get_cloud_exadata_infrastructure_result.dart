// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cloud_exadata_infrastructure_customer_contacts_to_send_to_oci.dart';
import 'get_cloud_exadata_infrastructure_maintenance_window.dart';

/// Result data returned by getCloudExadataInfrastructure.
class const GetCloudExadataInfrastructureResult({
  /// Number of storage servers requested for the Exadata infrastructure.
  final int? activatedStorageCount,

  /// Number of storage servers requested for the Exadata infrastructure.
  final int? additionalStorageCount,

  /// ARN for the Exadata infrastructure.
  final String? arn,

  /// Name of the Availability Zone (AZ) where the Exadata infrastructure is located.
  final String? availabilityZone,

  /// AZ ID of the AZ where the Exadata infrastructure is located.
  final String? availabilityZoneId,

  /// Amount of available storage, in gigabytes (GB), for the Exadata infrastructure.
  final int? availableStorageSizeInGbs,

  /// Number of database servers for the Exadata infrastructure.
  final int? computeCount,

  /// OCI compute model used when you create or clone an instance: ECPU or OCPU. An ECPU is an abstracted measure of compute resources. ECPUs are based on the number of cores elastically allocated from a pool of compute and storage servers. An OCPU is a legacy physical measure of compute resources. OCPUs are based on the physical core of a processor with hyper-threading enabled.
  final String? computeModel,

  /// Total number of CPU cores that are allocated to the Exadata infrastructure.
  final int? cpuCount,

  /// Time when the Exadata infrastructure was created.
  final String? createdAt,

  /// Email addresses of contacts to receive notification from Oracle about maintenance updates for the Exadata infrastructure.
  final List<GetCloudExadataInfrastructureCustomerContactsToSendToOci>?
  customerContactsToSendToOcis,

  /// Size of the Exadata infrastructure's data disk group, in terabytes (TB).
  final double? dataStorageSizeInTbs,

  /// Database server model type of the Exadata infrastructure. For the list of valid model names, use the ListDbSystemShapes operation.
  final String? databaseServerType,

  /// Size of the storage available on each database node, in gigabytes (GB).
  final int? dbNodeStorageSizeInGbs,

  /// Version of the Exadata infrastructure.
  final String? dbServerVersion,

  /// Display name of the Exadata infrastructure.
  final String? displayName,
  final String? id,

  /// Oracle Cloud Identifier (OCID) of the last maintenance run for the Exadata infrastructure.
  final String? lastMaintenanceRunId,

  /// Scheduling details of the maintenance window. Patching and system updates take place during the maintenance window.
  final List<GetCloudExadataInfrastructureMaintenanceWindow>?
  maintenanceWindows,

  /// Total number of CPU cores available on the Exadata infrastructure.
  final int? maxCpuCount,

  /// Total amount of data disk group storage, in terabytes (TB), that's available on the Exadata infrastructure.
  final double? maxDataStorageInTbs,

  /// Total amount of local node storage, in gigabytes (GB), that's available on the Exadata infrastructure.
  final int? maxDbNodeStorageSizeInGbs,

  /// Total amount of memory, in gigabytes (GB), that's available on the Exadata infrastructure.
  final int? maxMemoryInGbs,

  /// Amount of memory, in gigabytes (GB), that's allocated on the Exadata infrastructure.
  final int? memorySizeInGbs,

  /// Monthly software version of the database servers installed on the Exadata infrastructure.
  final String? monthlyDbServerVersion,

  /// Monthly software version of the storage servers installed on the Exadata infrastructure.
  final String? monthlyStorageServerVersion,

  /// OCID of the next maintenance run for the Exadata infrastructure.
  final String? nextMaintenanceRunId,

  /// Name of the OCI resource anchor for the Exadata infrastructure.
  final String? ociResourceAnchorName,

  /// HTTPS link to the Exadata infrastructure in OCI.
  final String? ociUrl,

  /// OCID of the Exadata infrastructure in OCI.
  final String? ocid,

  /// Amount of progress made on the current operation on the Exadata infrastructure expressed as a percentage.
  final double? percentProgress,
  final String? region,

  /// Model name of the Exadata infrastructure.
  final String? shape,

  /// Status of the Exadata infrastructure.
  final String? status,

  /// Additional information about the status of the Exadata infrastructure.
  final String? statusReason,

  /// Number of storage servers that are activated for the Exadata infrastructure.
  final int? storageCount,

  /// Storage server model type of the Exadata infrastructure. For the list of valid model names, use the ListDbSystemShapes operation.
  final String? storageServerType,

  /// Software version of the storage servers on the Exadata infrastructure.
  final String? storageServerVersion,

  /// Map of tags assigned to the Exadata infrastructure.
  final Map<String, String>? tags,

  /// Total amount of storage, in gigabytes (GB), on the Exadata infrastructure.
  final int? totalStorageSizeInGbs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activatedStorageCount': ?activatedStorageCount,
      'additionalStorageCount': ?additionalStorageCount,
      'arn': ?arn,
      'availabilityZone': ?availabilityZone,
      'availabilityZoneId': ?availabilityZoneId,
      'availableStorageSizeInGbs': ?availableStorageSizeInGbs,
      'computeCount': ?computeCount,
      'computeModel': ?computeModel,
      'cpuCount': ?cpuCount,
      'createdAt': ?createdAt,
      'customerContactsToSendToOcis': ?switch (customerContactsToSendToOcis) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetCloudExadataInfrastructureCustomerContactsToSendToOci,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'dataStorageSizeInTbs': ?dataStorageSizeInTbs,
      'databaseServerType': ?databaseServerType,
      'dbNodeStorageSizeInGbs': ?dbNodeStorageSizeInGbs,
      'dbServerVersion': ?dbServerVersion,
      'displayName': ?displayName,
      'id': ?id,
      'lastMaintenanceRunId': ?lastMaintenanceRunId,
      'maintenanceWindows': ?switch (maintenanceWindows) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetCloudExadataInfrastructureMaintenanceWindow,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'maxCpuCount': ?maxCpuCount,
      'maxDataStorageInTbs': ?maxDataStorageInTbs,
      'maxDbNodeStorageSizeInGbs': ?maxDbNodeStorageSizeInGbs,
      'maxMemoryInGbs': ?maxMemoryInGbs,
      'memorySizeInGbs': ?memorySizeInGbs,
      'monthlyDbServerVersion': ?monthlyDbServerVersion,
      'monthlyStorageServerVersion': ?monthlyStorageServerVersion,
      'nextMaintenanceRunId': ?nextMaintenanceRunId,
      'ociResourceAnchorName': ?ociResourceAnchorName,
      'ociUrl': ?ociUrl,
      'ocid': ?ocid,
      'percentProgress': ?percentProgress,
      'region': ?region,
      'shape': ?shape,
      'status': ?status,
      'statusReason': ?statusReason,
      'storageCount': ?storageCount,
      'storageServerType': ?storageServerType,
      'storageServerVersion': ?storageServerVersion,
      'tags': ?tags,
      'totalStorageSizeInGbs': ?totalStorageSizeInGbs,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activatedStorageCount: pulumi.decodeOptional(
        map['activatedStorageCount'],
        pulumi.decodeInt,
      ),
      additionalStorageCount: pulumi.decodeOptional(
        map['additionalStorageCount'],
        pulumi.decodeInt,
      ),
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      availabilityZone: pulumi.decodeOptional(
        map['availabilityZone'],
        pulumi.decodeString,
      ),
      availabilityZoneId: pulumi.decodeOptional(
        map['availabilityZoneId'],
        pulumi.decodeString,
      ),
      availableStorageSizeInGbs: pulumi.decodeOptional(
        map['availableStorageSizeInGbs'],
        pulumi.decodeInt,
      ),
      computeCount: pulumi.decodeOptional(
        map['computeCount'],
        pulumi.decodeInt,
      ),
      computeModel: pulumi.decodeOptional(
        map['computeModel'],
        pulumi.decodeString,
      ),
      cpuCount: pulumi.decodeOptional(map['cpuCount'], pulumi.decodeInt),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      customerContactsToSendToOcis: pulumi.decodeOptional(
        map['customerContactsToSendToOcis'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCloudExadataInfrastructureCustomerContactsToSendToOci.fromMap,
        ),
      ),
      dataStorageSizeInTbs: pulumi.decodeOptional(
        map['dataStorageSizeInTbs'],
        pulumi.decodeNumber,
      ),
      databaseServerType: pulumi.decodeOptional(
        map['databaseServerType'],
        pulumi.decodeString,
      ),
      dbNodeStorageSizeInGbs: pulumi.decodeOptional(
        map['dbNodeStorageSizeInGbs'],
        pulumi.decodeInt,
      ),
      dbServerVersion: pulumi.decodeOptional(
        map['dbServerVersion'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      lastMaintenanceRunId: pulumi.decodeOptional(
        map['lastMaintenanceRunId'],
        pulumi.decodeString,
      ),
      maintenanceWindows: pulumi.decodeOptional(
        map['maintenanceWindows'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCloudExadataInfrastructureMaintenanceWindow.fromMap,
        ),
      ),
      maxCpuCount: pulumi.decodeOptional(map['maxCpuCount'], pulumi.decodeInt),
      maxDataStorageInTbs: pulumi.decodeOptional(
        map['maxDataStorageInTbs'],
        pulumi.decodeNumber,
      ),
      maxDbNodeStorageSizeInGbs: pulumi.decodeOptional(
        map['maxDbNodeStorageSizeInGbs'],
        pulumi.decodeInt,
      ),
      maxMemoryInGbs: pulumi.decodeOptional(
        map['maxMemoryInGbs'],
        pulumi.decodeInt,
      ),
      memorySizeInGbs: pulumi.decodeOptional(
        map['memorySizeInGbs'],
        pulumi.decodeInt,
      ),
      monthlyDbServerVersion: pulumi.decodeOptional(
        map['monthlyDbServerVersion'],
        pulumi.decodeString,
      ),
      monthlyStorageServerVersion: pulumi.decodeOptional(
        map['monthlyStorageServerVersion'],
        pulumi.decodeString,
      ),
      nextMaintenanceRunId: pulumi.decodeOptional(
        map['nextMaintenanceRunId'],
        pulumi.decodeString,
      ),
      ociResourceAnchorName: pulumi.decodeOptional(
        map['ociResourceAnchorName'],
        pulumi.decodeString,
      ),
      ociUrl: pulumi.decodeOptional(map['ociUrl'], pulumi.decodeString),
      ocid: pulumi.decodeOptional(map['ocid'], pulumi.decodeString),
      percentProgress: pulumi.decodeOptional(
        map['percentProgress'],
        pulumi.decodeNumber,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      shape: pulumi.decodeOptional(map['shape'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      statusReason: pulumi.decodeOptional(
        map['statusReason'],
        pulumi.decodeString,
      ),
      storageCount: pulumi.decodeOptional(
        map['storageCount'],
        pulumi.decodeInt,
      ),
      storageServerType: pulumi.decodeOptional(
        map['storageServerType'],
        pulumi.decodeString,
      ),
      storageServerVersion: pulumi.decodeOptional(
        map['storageServerVersion'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      totalStorageSizeInGbs: pulumi.decodeOptional(
        map['totalStorageSizeInGbs'],
        pulumi.decodeInt,
      ),
    );
  }
}
