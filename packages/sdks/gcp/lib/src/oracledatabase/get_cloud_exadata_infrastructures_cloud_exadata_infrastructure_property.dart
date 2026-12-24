// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cloud_exadata_infrastructures_cloud_exadata_infrastructure_property_customer_contact.dart';
import 'get_cloud_exadata_infrastructures_cloud_exadata_infrastructure_property_exascale_config.dart';
import 'get_cloud_exadata_infrastructures_cloud_exadata_infrastructure_property_maintenance_window.dart';

class const GetCloudExadataInfrastructuresCloudExadataInfrastructureProperty({
  /// The requested number of additional storage servers activated for the
  /// Exadata Infrastructure.
  required final pulumi.Input<int> activatedStorageCount,

  /// The requested number of additional storage servers for the Exadata
  /// Infrastructure.
  required final pulumi.Input<int> additionalStorageCount,

  /// The available storage can be allocated to the Exadata Infrastructure
  /// resource, in gigabytes (GB).
  required final pulumi.Input<int> availableStorageSizeGb,

  /// The number of compute servers for the Exadata Infrastructure.
  required final pulumi.Input<int> computeCount,

  /// The number of enabled CPU cores.
  required final pulumi.Input<int> cpuCount,

  /// The list of customer contacts.
  required final pulumi.Input<
    List<
      GetCloudExadataInfrastructuresCloudExadataInfrastructurePropertyCustomerContact
    >
  >
  customerContacts,

  /// Size, in terabytes, of the DATA disk group.
  required final pulumi.Input<double> dataStorageSizeTb,

  /// The local node storage allocated in GBs.
  required final pulumi.Input<int> dbNodeStorageSizeGb,

  /// The software version of the database servers (dom0) in the Exadata
  /// Infrastructure.
  required final pulumi.Input<String> dbServerVersion,

  /// The Exascale configuration for the Exadata Infrastructure.
  required final pulumi.Input<
    List<
      GetCloudExadataInfrastructuresCloudExadataInfrastructurePropertyExascaleConfig
    >
  >
  exascaleConfigs,

  /// Maintenance window as defined by Oracle.
  /// https://docs.oracle.com/en-us/iaas/api/#/en/database/20160918/datatypes/MaintenanceWindow
  required final pulumi.Input<
    List<
      GetCloudExadataInfrastructuresCloudExadataInfrastructurePropertyMaintenanceWindow
    >
  >
  maintenanceWindows,

  /// The total number of CPU cores available.
  required final pulumi.Input<int> maxCpuCount,

  /// The total available DATA disk group size.
  required final pulumi.Input<double> maxDataStorageTb,

  /// The total local node storage available in GBs.
  required final pulumi.Input<int> maxDbNodeStorageSizeGb,

  /// The total memory available in GBs.
  required final pulumi.Input<int> maxMemoryGb,

  /// The memory allocated in GBs.
  required final pulumi.Input<int> memorySizeGb,

  /// The monthly software version of the database servers (dom0)
  /// in the Exadata Infrastructure. Example: 20.1.15
  required final pulumi.Input<String> monthlyDbServerVersion,

  /// The monthly software version of the storage servers (cells)
  /// in the Exadata Infrastructure. Example: 20.1.15
  required final pulumi.Input<String> monthlyStorageServerVersion,

  /// The OCID of the next maintenance run.
  required final pulumi.Input<String> nextMaintenanceRunId,

  /// The time when the next maintenance run will occur.
  required final pulumi.Input<String> nextMaintenanceRunTime,

  /// The time when the next security maintenance run will occur.
  required final pulumi.Input<String> nextSecurityMaintenanceRunTime,

  /// Deep link to the OCI console to view this resource.
  required final pulumi.Input<String> ociUrl,

  /// OCID of created infra.
  /// https://docs.oracle.com/en-us/iaas/Content/General/Concepts/identifiers.htm#Oracle
  required final pulumi.Input<String> ocid,

  /// The shape of the Exadata Infrastructure. The shape determines the
  /// amount of CPU, storage, and memory resources allocated to the instance.
  required final pulumi.Input<String> shape,

  /// The current lifecycle state of the Exadata Infrastructure.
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

  /// The number of Cloud Exadata storage servers for the Exadata Infrastructure.
  required final pulumi.Input<int> storageCount,

  /// The software version of the storage servers (cells) in the Exadata
  /// Infrastructure.
  required final pulumi.Input<String> storageServerVersion,

  /// The total storage allocated to the Exadata Infrastructure
  /// resource, in gigabytes (GB).
  required final pulumi.Input<int> totalStorageSizeGb,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activatedStorageCount': activatedStorageCount,
      'additionalStorageCount': additionalStorageCount,
      'availableStorageSizeGb': availableStorageSizeGb,
      'computeCount': computeCount,
      'cpuCount': cpuCount,
      'customerContacts':
          pulumi.Input.mapInputValue<
            List<
              GetCloudExadataInfrastructuresCloudExadataInfrastructurePropertyCustomerContact
            >,
            List<Map<String, dynamic>>
          >(
            customerContacts,
            (value) =>
                pulumi.Input.encodeList<
                  GetCloudExadataInfrastructuresCloudExadataInfrastructurePropertyCustomerContact,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dataStorageSizeTb': dataStorageSizeTb,
      'dbNodeStorageSizeGb': dbNodeStorageSizeGb,
      'dbServerVersion': dbServerVersion,
      'exascaleConfigs':
          pulumi.Input.mapInputValue<
            List<
              GetCloudExadataInfrastructuresCloudExadataInfrastructurePropertyExascaleConfig
            >,
            List<Map<String, dynamic>>
          >(
            exascaleConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetCloudExadataInfrastructuresCloudExadataInfrastructurePropertyExascaleConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'maintenanceWindows':
          pulumi.Input.mapInputValue<
            List<
              GetCloudExadataInfrastructuresCloudExadataInfrastructurePropertyMaintenanceWindow
            >,
            List<Map<String, dynamic>>
          >(
            maintenanceWindows,
            (value) =>
                pulumi.Input.encodeList<
                  GetCloudExadataInfrastructuresCloudExadataInfrastructurePropertyMaintenanceWindow,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'maxCpuCount': maxCpuCount,
      'maxDataStorageTb': maxDataStorageTb,
      'maxDbNodeStorageSizeGb': maxDbNodeStorageSizeGb,
      'maxMemoryGb': maxMemoryGb,
      'memorySizeGb': memorySizeGb,
      'monthlyDbServerVersion': monthlyDbServerVersion,
      'monthlyStorageServerVersion': monthlyStorageServerVersion,
      'nextMaintenanceRunId': nextMaintenanceRunId,
      'nextMaintenanceRunTime': nextMaintenanceRunTime,
      'nextSecurityMaintenanceRunTime': nextSecurityMaintenanceRunTime,
      'ociUrl': ociUrl,
      'ocid': ocid,
      'shape': shape,
      'state': state,
      'storageCount': storageCount,
      'storageServerVersion': storageServerVersion,
      'totalStorageSizeGb': totalStorageSizeGb,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activatedStorageCount: pulumi.decodeInput(
        map['activatedStorageCount'],
        pulumi.decodeInt,
      ),
      additionalStorageCount: pulumi.decodeInput(
        map['additionalStorageCount'],
        pulumi.decodeInt,
      ),
      availableStorageSizeGb: pulumi.decodeInput(
        map['availableStorageSizeGb'],
        pulumi.decodeInt,
      ),
      computeCount: pulumi.decodeInput(map['computeCount'], pulumi.decodeInt),
      cpuCount: pulumi.decodeInput(map['cpuCount'], pulumi.decodeInt),
      customerContacts: pulumi.decodeInput(
        map['customerContacts'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCloudExadataInfrastructuresCloudExadataInfrastructurePropertyCustomerContact
              .fromMap,
        ),
      ),
      dataStorageSizeTb: pulumi.decodeInput(
        map['dataStorageSizeTb'],
        pulumi.decodeNumber,
      ),
      dbNodeStorageSizeGb: pulumi.decodeInput(
        map['dbNodeStorageSizeGb'],
        pulumi.decodeInt,
      ),
      dbServerVersion: pulumi.decodeInput(
        map['dbServerVersion'],
        pulumi.decodeString,
      ),
      exascaleConfigs: pulumi.decodeInput(
        map['exascaleConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCloudExadataInfrastructuresCloudExadataInfrastructurePropertyExascaleConfig
              .fromMap,
        ),
      ),
      maintenanceWindows: pulumi.decodeInput(
        map['maintenanceWindows'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCloudExadataInfrastructuresCloudExadataInfrastructurePropertyMaintenanceWindow
              .fromMap,
        ),
      ),
      maxCpuCount: pulumi.decodeInput(map['maxCpuCount'], pulumi.decodeInt),
      maxDataStorageTb: pulumi.decodeInput(
        map['maxDataStorageTb'],
        pulumi.decodeNumber,
      ),
      maxDbNodeStorageSizeGb: pulumi.decodeInput(
        map['maxDbNodeStorageSizeGb'],
        pulumi.decodeInt,
      ),
      maxMemoryGb: pulumi.decodeInput(map['maxMemoryGb'], pulumi.decodeInt),
      memorySizeGb: pulumi.decodeInput(map['memorySizeGb'], pulumi.decodeInt),
      monthlyDbServerVersion: pulumi.decodeInput(
        map['monthlyDbServerVersion'],
        pulumi.decodeString,
      ),
      monthlyStorageServerVersion: pulumi.decodeInput(
        map['monthlyStorageServerVersion'],
        pulumi.decodeString,
      ),
      nextMaintenanceRunId: pulumi.decodeInput(
        map['nextMaintenanceRunId'],
        pulumi.decodeString,
      ),
      nextMaintenanceRunTime: pulumi.decodeInput(
        map['nextMaintenanceRunTime'],
        pulumi.decodeString,
      ),
      nextSecurityMaintenanceRunTime: pulumi.decodeInput(
        map['nextSecurityMaintenanceRunTime'],
        pulumi.decodeString,
      ),
      ociUrl: pulumi.decodeInput(map['ociUrl'], pulumi.decodeString),
      ocid: pulumi.decodeInput(map['ocid'], pulumi.decodeString),
      shape: pulumi.decodeInput(map['shape'], pulumi.decodeString),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      storageCount: pulumi.decodeInput(map['storageCount'], pulumi.decodeInt),
      storageServerVersion: pulumi.decodeInput(
        map['storageServerVersion'],
        pulumi.decodeString,
      ),
      totalStorageSizeGb: pulumi.decodeInput(
        map['totalStorageSizeGb'],
        pulumi.decodeInt,
      ),
    );
  }
}
