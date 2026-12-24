// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cloud_exadata_infrastructure_properties_customer_contact.dart';
import 'cloud_exadata_infrastructure_properties_exascale_config.dart';
import 'cloud_exadata_infrastructure_properties_maintenance_window.dart';

class const CloudExadataInfrastructureProperties({
  /// (Output)
  /// The requested number of additional storage servers activated for the
  /// Exadata Infrastructure.
  final pulumi.Input<int?>? activatedStorageCount,

  /// (Output)
  /// The requested number of additional storage servers for the Exadata
  /// Infrastructure.
  final pulumi.Input<int?>? additionalStorageCount,

  /// (Output)
  /// The available storage can be allocated to the Exadata Infrastructure
  /// resource, in gigabytes (GB).
  final pulumi.Input<int?>? availableStorageSizeGb,

  /// The number of compute servers for the Exadata Infrastructure.
  final pulumi.Input<int?>? computeCount,

  /// (Output)
  /// The number of enabled CPU cores.
  final pulumi.Input<int?>? cpuCount,

  /// The list of customer contacts.
  /// Structure is documented below.
  final pulumi.Input<
    List<CloudExadataInfrastructurePropertiesCustomerContact>?
  >?
  customerContacts,

  /// (Output)
  /// Size, in terabytes, of the DATA disk group.
  final pulumi.Input<double?>? dataStorageSizeTb,

  /// (Output)
  /// The local node storage allocated in GBs.
  final pulumi.Input<int?>? dbNodeStorageSizeGb,

  /// (Output)
  /// The software version of the database servers (dom0) in the Exadata
  /// Infrastructure.
  final pulumi.Input<String?>? dbServerVersion,

  /// (Output)
  /// The Exascale configuration for the Exadata Infrastructure.
  /// Structure is documented below.
  final pulumi.Input<List<CloudExadataInfrastructurePropertiesExascaleConfig>?>?
  exascaleConfigs,

  /// Maintenance window as defined by Oracle.
  /// https://docs.oracle.com/en-us/iaas/api/#/en/database/20160918/datatypes/MaintenanceWindow
  /// Structure is documented below.
  final pulumi.Input<CloudExadataInfrastructurePropertiesMaintenanceWindow?>?
  maintenanceWindow,

  /// (Output)
  /// The total number of CPU cores available.
  final pulumi.Input<int?>? maxCpuCount,

  /// (Output)
  /// The total available DATA disk group size.
  final pulumi.Input<double?>? maxDataStorageTb,

  /// (Output)
  /// The total local node storage available in GBs.
  final pulumi.Input<int?>? maxDbNodeStorageSizeGb,

  /// (Output)
  /// The total memory available in GBs.
  final pulumi.Input<int?>? maxMemoryGb,

  /// (Output)
  /// The memory allocated in GBs.
  final pulumi.Input<int?>? memorySizeGb,

  /// (Output)
  /// The monthly software version of the database servers (dom0)
  /// in the Exadata Infrastructure. Example: 20.1.15
  final pulumi.Input<String?>? monthlyDbServerVersion,

  /// (Output)
  /// The monthly software version of the storage servers (cells)
  /// in the Exadata Infrastructure. Example: 20.1.15
  final pulumi.Input<String?>? monthlyStorageServerVersion,

  /// (Output)
  /// The OCID of the next maintenance run.
  final pulumi.Input<String?>? nextMaintenanceRunId,

  /// (Output)
  /// The time when the next maintenance run will occur.
  final pulumi.Input<String?>? nextMaintenanceRunTime,

  /// (Output)
  /// The time when the next security maintenance run will occur.
  final pulumi.Input<String?>? nextSecurityMaintenanceRunTime,

  /// (Output)
  /// Deep link to the OCI console to view this resource.
  final pulumi.Input<String?>? ociUrl,

  /// (Output)
  /// OCID of created infra.
  /// https://docs.oracle.com/en-us/iaas/Content/General/Concepts/identifiers.htm#Oracle
  final pulumi.Input<String?>? ocid,

  /// The shape of the Exadata Infrastructure. The shape determines the
  /// amount of CPU, storage, and memory resources allocated to the instance.
  required final pulumi.Input<String> shape,

  /// (Output)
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
  final pulumi.Input<String?>? state,

  /// The number of Cloud Exadata storage servers for the Exadata Infrastructure.
  final pulumi.Input<int?>? storageCount,

  /// (Output)
  /// The software version of the storage servers (cells) in the Exadata
  /// Infrastructure.
  final pulumi.Input<String?>? storageServerVersion,

  /// The total storage allocated to the Exadata Infrastructure
  /// resource, in gigabytes (GB).
  final pulumi.Input<int?>? totalStorageSizeGb,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activatedStorageCount': ?activatedStorageCount,
      'additionalStorageCount': ?additionalStorageCount,
      'availableStorageSizeGb': ?availableStorageSizeGb,
      'computeCount': ?computeCount,
      'cpuCount': ?cpuCount,
      'customerContacts':
          ?pulumi.Input.mapOptionalInputValue<
            List<CloudExadataInfrastructurePropertiesCustomerContact>,
            List<Map<String, dynamic>>
          >(
            customerContacts,
            (value) =>
                pulumi.Input.encodeList<
                  CloudExadataInfrastructurePropertiesCustomerContact,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dataStorageSizeTb': ?dataStorageSizeTb,
      'dbNodeStorageSizeGb': ?dbNodeStorageSizeGb,
      'dbServerVersion': ?dbServerVersion,
      'exascaleConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<CloudExadataInfrastructurePropertiesExascaleConfig>,
            List<Map<String, dynamic>>
          >(
            exascaleConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  CloudExadataInfrastructurePropertiesExascaleConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'maintenanceWindow':
          ?pulumi.Input.mapOptionalInputValue<
            CloudExadataInfrastructurePropertiesMaintenanceWindow,
            Map<String, dynamic>
          >(maintenanceWindow, (value) => value.toMap()),
      'maxCpuCount': ?maxCpuCount,
      'maxDataStorageTb': ?maxDataStorageTb,
      'maxDbNodeStorageSizeGb': ?maxDbNodeStorageSizeGb,
      'maxMemoryGb': ?maxMemoryGb,
      'memorySizeGb': ?memorySizeGb,
      'monthlyDbServerVersion': ?monthlyDbServerVersion,
      'monthlyStorageServerVersion': ?monthlyStorageServerVersion,
      'nextMaintenanceRunId': ?nextMaintenanceRunId,
      'nextMaintenanceRunTime': ?nextMaintenanceRunTime,
      'nextSecurityMaintenanceRunTime': ?nextSecurityMaintenanceRunTime,
      'ociUrl': ?ociUrl,
      'ocid': ?ocid,
      'shape': shape,
      'state': ?state,
      'storageCount': ?storageCount,
      'storageServerVersion': ?storageServerVersion,
      'totalStorageSizeGb': ?totalStorageSizeGb,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activatedStorageCount: pulumi.decodeOptionalInput(
        map['activatedStorageCount'],
        pulumi.decodeInt,
      ),
      additionalStorageCount: pulumi.decodeOptionalInput(
        map['additionalStorageCount'],
        pulumi.decodeInt,
      ),
      availableStorageSizeGb: pulumi.decodeOptionalInput(
        map['availableStorageSizeGb'],
        pulumi.decodeInt,
      ),
      computeCount: pulumi.decodeOptionalInput(
        map['computeCount'],
        pulumi.decodeInt,
      ),
      cpuCount: pulumi.decodeOptionalInput(map['cpuCount'], pulumi.decodeInt),
      customerContacts: pulumi.decodeOptionalInput(
        map['customerContacts'],
        (value) => pulumi.decodeObjectList(
          value,
          CloudExadataInfrastructurePropertiesCustomerContact.fromMap,
        ),
      ),
      dataStorageSizeTb: pulumi.decodeOptionalInput(
        map['dataStorageSizeTb'],
        pulumi.decodeNumber,
      ),
      dbNodeStorageSizeGb: pulumi.decodeOptionalInput(
        map['dbNodeStorageSizeGb'],
        pulumi.decodeInt,
      ),
      dbServerVersion: pulumi.decodeOptionalInput(
        map['dbServerVersion'],
        pulumi.decodeString,
      ),
      exascaleConfigs: pulumi.decodeOptionalInput(
        map['exascaleConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          CloudExadataInfrastructurePropertiesExascaleConfig.fromMap,
        ),
      ),
      maintenanceWindow: pulumi.decodeOptionalObjectInput(
        map['maintenanceWindow'],
        CloudExadataInfrastructurePropertiesMaintenanceWindow.fromMap,
      ),
      maxCpuCount: pulumi.decodeOptionalInput(
        map['maxCpuCount'],
        pulumi.decodeInt,
      ),
      maxDataStorageTb: pulumi.decodeOptionalInput(
        map['maxDataStorageTb'],
        pulumi.decodeNumber,
      ),
      maxDbNodeStorageSizeGb: pulumi.decodeOptionalInput(
        map['maxDbNodeStorageSizeGb'],
        pulumi.decodeInt,
      ),
      maxMemoryGb: pulumi.decodeOptionalInput(
        map['maxMemoryGb'],
        pulumi.decodeInt,
      ),
      memorySizeGb: pulumi.decodeOptionalInput(
        map['memorySizeGb'],
        pulumi.decodeInt,
      ),
      monthlyDbServerVersion: pulumi.decodeOptionalInput(
        map['monthlyDbServerVersion'],
        pulumi.decodeString,
      ),
      monthlyStorageServerVersion: pulumi.decodeOptionalInput(
        map['monthlyStorageServerVersion'],
        pulumi.decodeString,
      ),
      nextMaintenanceRunId: pulumi.decodeOptionalInput(
        map['nextMaintenanceRunId'],
        pulumi.decodeString,
      ),
      nextMaintenanceRunTime: pulumi.decodeOptionalInput(
        map['nextMaintenanceRunTime'],
        pulumi.decodeString,
      ),
      nextSecurityMaintenanceRunTime: pulumi.decodeOptionalInput(
        map['nextSecurityMaintenanceRunTime'],
        pulumi.decodeString,
      ),
      ociUrl: pulumi.decodeOptionalInput(map['ociUrl'], pulumi.decodeString),
      ocid: pulumi.decodeOptionalInput(map['ocid'], pulumi.decodeString),
      shape: pulumi.decodeInput(map['shape'], pulumi.decodeString),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      storageCount: pulumi.decodeOptionalInput(
        map['storageCount'],
        pulumi.decodeInt,
      ),
      storageServerVersion: pulumi.decodeOptionalInput(
        map['storageServerVersion'],
        pulumi.decodeString,
      ),
      totalStorageSizeGb: pulumi.decodeOptionalInput(
        map['totalStorageSizeGb'],
        pulumi.decodeInt,
      ),
    );
  }
}
