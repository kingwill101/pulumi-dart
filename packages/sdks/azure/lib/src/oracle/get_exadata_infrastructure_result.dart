// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_exadata_infrastructure_defined_file_system_configuration.dart';
import 'get_exadata_infrastructure_estimated_patching_time.dart';
import 'get_exadata_infrastructure_maintenance_window.dart';

/// Result data returned by getExadataInfrastructure.
class const GetExadataInfrastructureResult({
  /// The requested number of additional storage servers activated for the Cloud Exadata Infrastructure.
  final int? activatedStorageCount,

  /// The requested number of additional storage servers for the Cloud Exadata Infrastructure.
  final int? additionalStorageCount,

  /// The available storage can be allocated to the Cloud Exadata Infrastructure resource, in gigabytes (GB).
  final int? availableStorageSizeInGbs,

  /// The number of compute servers for the Cloud Exadata Infrastructure.
  final int? computeCount,

  /// The compute model of the Exadata Infrastructure.
  final String? computeModel,

  /// The total number of CPU cores allocated.
  final int? cpuCount,

  /// A `customerContacts` block as defined below.
  final List<String>? customerContacts,

  /// The data storage size in terabytes of the DATA disk group.
  final double? dataStorageSizeInTbs,

  /// The database server model type of the cloud Exadata infrastructure resource.
  final String? databaseServerType,

  /// The local node storage allocated in GBs.
  final int? dbNodeStorageSizeInGbs,

  /// The software version of the database servers (dom0) in the Cloud Exadata Infrastructure.
  final String? dbServerVersion,

  /// A `definedFileSystemConfiguration` block as defined below.
  final List<GetExadataInfrastructureDefinedFileSystemConfiguration>?
  definedFileSystemConfigurations,

  /// The user-friendly name for the Cloud Exadata Infrastructure resource. The name does not need to be unique.
  final String? displayName,

  /// A `estimatedPatchingTime` block as defined below.
  final List<GetExadataInfrastructureEstimatedPatchingTime>?
  estimatedPatchingTimes,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The [OCID](https://docs.oracle.com/en-us/iaas/Content/General/Concepts/identifiers.htm) of the last maintenance run.
  final String? lastMaintenanceRunId,

  /// Additional information about the current lifecycle state.
  final String? lifecycleDetails,

  /// Cloud Exadata Infrastructure lifecycle state.
  final String? lifecycleState,

  /// The Azure Region where the Cloud Exadata Infrastructure exists.
  final String? location,

  /// A `maintenanceWindow` block as defined below.
  final List<GetExadataInfrastructureMaintenanceWindow>? maintenanceWindows,

  /// The total number of CPU cores available.
  final int? maxCpuCount,

  /// The total available DATA disk group size.
  final double? maxDataStorageInTbs,

  /// The total local node storage available in GBs.
  final int? maxDbNodeStorageSizeInGbs,

  /// The total memory available in GBs.
  final int? maxMemoryInGbs,

  /// The memory allocated in GBs.
  final int? memorySizeInGbs,

  /// The monthly software version of the database servers (dom0) in the Cloud Exadata Infrastructure.
  final String? monthlyDbServerVersion,

  /// The monthly software version of the storage servers (cells) in the Cloud Exadata Infrastructure.
  final String? monthlyStorageServerVersion,
  final String? name,

  /// The [OCID](https://docs.oracle.com/en-us/iaas/Content/General/Concepts/identifiers.htm) of the next maintenance run.
  final String? nextMaintenanceRunId,

  /// The URL of the resource in the OCI console.
  final String? ociUrl,

  /// The [OCID](https://docs.oracle.com/en-us/iaas/Content/General/Concepts/identifiers.htm) of the Cloud Exadata Infrastructure.
  final String? ocid,
  final String? resourceGroupName,

  /// The model name of the Cloud Exadata Infrastructure resource.
  final String? shape,

  /// The number of storage servers for the Cloud Exadata Infrastructure.
  final int? storageCount,

  /// The storage server model type of the cloud Exadata infrastructure resource.
  final String? storageServerType,

  /// The software version of the storage servers (cells) in the Cloud Exadata Infrastructure.
  final String? storageServerVersion,

  /// A mapping of tags assigned to the Cloud Exadata Infrastructure.
  final Map<String, String>? tags,

  /// The date and time the Cloud Exadata Infrastructure resource was created.
  final String? timeCreated,

  /// The total storage allocated to the Cloud Exadata Infrastructure resource, in gigabytes (GB).
  final int? totalStorageSizeInGbs,

  /// The Cloud Exadata Infrastructure Azure zones.
  final List<String>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activatedStorageCount': ?activatedStorageCount,
      'additionalStorageCount': ?additionalStorageCount,
      'availableStorageSizeInGbs': ?availableStorageSizeInGbs,
      'computeCount': ?computeCount,
      'computeModel': ?computeModel,
      'cpuCount': ?cpuCount,
      'customerContacts': ?customerContacts,
      'dataStorageSizeInTbs': ?dataStorageSizeInTbs,
      'databaseServerType': ?databaseServerType,
      'dbNodeStorageSizeInGbs': ?dbNodeStorageSizeInGbs,
      'dbServerVersion': ?dbServerVersion,
      'definedFileSystemConfigurations':
          ?switch (definedFileSystemConfigurations) {
            null => null,
            final guardedValue =>
              pulumi.Input.encodeList<
                GetExadataInfrastructureDefinedFileSystemConfiguration,
                Map<String, dynamic>
              >(guardedValue, (value) => value.toMap()),
          },
      'displayName': ?displayName,
      'estimatedPatchingTimes': ?switch (estimatedPatchingTimes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetExadataInfrastructureEstimatedPatchingTime,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'lastMaintenanceRunId': ?lastMaintenanceRunId,
      'lifecycleDetails': ?lifecycleDetails,
      'lifecycleState': ?lifecycleState,
      'location': ?location,
      'maintenanceWindows': ?switch (maintenanceWindows) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetExadataInfrastructureMaintenanceWindow,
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
      'name': ?name,
      'nextMaintenanceRunId': ?nextMaintenanceRunId,
      'ociUrl': ?ociUrl,
      'ocid': ?ocid,
      'resourceGroupName': ?resourceGroupName,
      'shape': ?shape,
      'storageCount': ?storageCount,
      'storageServerType': ?storageServerType,
      'storageServerVersion': ?storageServerVersion,
      'tags': ?tags,
      'timeCreated': ?timeCreated,
      'totalStorageSizeInGbs': ?totalStorageSizeInGbs,
      'zones': ?zones,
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
      customerContacts: pulumi.decodeOptional(
        map['customerContacts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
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
      definedFileSystemConfigurations: pulumi.decodeOptional(
        map['definedFileSystemConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetExadataInfrastructureDefinedFileSystemConfiguration.fromMap,
        ),
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      estimatedPatchingTimes: pulumi.decodeOptional(
        map['estimatedPatchingTimes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetExadataInfrastructureEstimatedPatchingTime.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      lastMaintenanceRunId: pulumi.decodeOptional(
        map['lastMaintenanceRunId'],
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
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      maintenanceWindows: pulumi.decodeOptional(
        map['maintenanceWindows'],
        (value) => pulumi.decodeObjectList(
          value,
          GetExadataInfrastructureMaintenanceWindow.fromMap,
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
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      nextMaintenanceRunId: pulumi.decodeOptional(
        map['nextMaintenanceRunId'],
        pulumi.decodeString,
      ),
      ociUrl: pulumi.decodeOptional(map['ociUrl'], pulumi.decodeString),
      ocid: pulumi.decodeOptional(map['ocid'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      shape: pulumi.decodeOptional(map['shape'], pulumi.decodeString),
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
      timeCreated: pulumi.decodeOptional(
        map['timeCreated'],
        pulumi.decodeString,
      ),
      totalStorageSizeInGbs: pulumi.decodeOptional(
        map['totalStorageSizeInGbs'],
        pulumi.decodeInt,
      ),
      zones: pulumi.decodeOptional(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
