// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cloud_exadata_infrastructure_customer_contacts_to_send_to_oci.dart';
import 'cloud_exadata_infrastructure_maintenance_window.dart';
import 'cloud_exadata_infrastructure_timeouts.dart';

/// Input properties used for looking up and filtering CloudExadataInfrastructure resources.
class const CloudExadataInfrastructureState({
  /// Number of storage servers requested for the Exadata infrastructure.
  final pulumi.Input<int?>? activatedStorageCount,

  /// Number of storage servers requested for the Exadata infrastructure.
  final pulumi.Input<int?>? additionalStorageCount,

  /// ARN of the Exadata infrastructure.
  final pulumi.Input<String?>? arn,

  /// Name of the Availability Zone (AZ) where the Exadata infrastructure is located. Changing this will force terraform to create new resource.
  final pulumi.Input<String?>? availabilityZone,

  /// AZ ID of the AZ where the Exadata infrastructure is located. Changing this will force terraform to create new resource.
  final pulumi.Input<String?>? availabilityZoneId,

  /// Amount of available storage, in gigabytes (GB), for the Exadata infrastructure.
  final pulumi.Input<int?>? availableStorageSizeInGbs,

  /// Number of compute instances that the Exadata infrastructure is located. Changing this will force terraform to create new resource.
  final pulumi.Input<int?>? computeCount,

  /// OCI model compute model used when you create or clone an instance: ECPU or OCPU.
  final pulumi.Input<String?>? computeModel,

  /// Total number of CPU cores that are allocated to the Exadata infrastructure.
  final pulumi.Input<int?>? cpuCount,

  /// Time when the Exadata infrastructure was created.
  final pulumi.Input<String?>? createdAt,

  /// Email addresses of contacts to receive notification from Oracle about maintenance updates for the Exadata infrastructure. Changing this will force terraform to create new resource. See `customerContactsToSendToOci` Block below.
  final pulumi.Input<
    List<CloudExadataInfrastructureCustomerContactsToSendToOci>?
  >?
  customerContactsToSendToOcis,

  /// Size of the Exadata infrastructure's data disk group, in terabytes (TB).
  final pulumi.Input<double?>? dataStorageSizeInTbs,

  /// Database server model type of the Exadata infrastructure. For the list of valid model names, use the ListDbSystemShapes operation. This is a mandatory parameter for Exadata.X11M system shape. Changing this will force terraform to create new resource.
  final pulumi.Input<String?>? databaseServerType,

  /// Size of the Exadata infrastructure's local node storage, in gigabytes (GB).
  final pulumi.Input<int?>? dbNodeStorageSizeInGbs,

  /// Software version of the database servers (dom0) in the Exadata infrastructure.
  final pulumi.Input<String?>? dbServerVersion,

  /// User-friendly name for the Exadata infrastructure. Changing this will force terraform to create a new resource.
  final pulumi.Input<String?>? displayName,

  /// Oracle Cloud Identifier (OCID) of the last maintenance run for the Exadata infrastructure.
  final pulumi.Input<String?>? lastMaintenanceRunId,

  /// The scheduling details for the maintenance window. Patching and system updates take place during the maintenance window
  final pulumi.Input<CloudExadataInfrastructureMaintenanceWindow?>?
  maintenanceWindow,

  /// Total number of CPU cores available on the Exadata infrastructure.
  final pulumi.Input<int?>? maxCpuCount,

  /// Total amount of data disk group storage, in terabytes (TB), that's available on the Exadata infrastructure.
  final pulumi.Input<double?>? maxDataStorageInTbs,

  /// Total amount of local node storage, in gigabytes (GB), that's available on the Exadata infrastructure.
  final pulumi.Input<int?>? maxDbNodeStorageSizeInGbs,

  /// Total amount of memory in gigabytes (GB) available on the Exadata infrastructure.
  final pulumi.Input<int?>? maxMemoryInGbs,

  /// Amount of memory, in gigabytes (GB), that's allocated on the Exadata infrastructure.
  final pulumi.Input<int?>? memorySizeInGbs,

  /// Monthly software version of the database servers in the Exadata infrastructure.
  final pulumi.Input<String?>? monthlyDbServerVersion,

  /// Monthly software version of the storage servers installed on the Exadata infrastructure.
  final pulumi.Input<String?>? monthlyStorageServerVersion,

  /// OCID of the next maintenance run for the Exadata infrastructure.
  final pulumi.Input<String?>? nextMaintenanceRunId,

  /// Name of the OCI resource anchor for the Exadata infrastructure.
  final pulumi.Input<String?>? ociResourceAnchorName,

  /// HTTPS link to the Exadata infrastructure in OCI.
  final pulumi.Input<String?>? ociUrl,

  /// OCID of the Exadata infrastructure.
  final pulumi.Input<String?>? ocid,

  /// Amount of progress made on the current operation on the Exadata infrastructure, expressed as a percentage.
  final pulumi.Input<double?>? percentProgress,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Model name of the Exadata infrastructure. Changing this will force terraform to create new resource.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? shape,

  /// Current status of the Exadata infrastructure.
  final pulumi.Input<String?>? status,

  /// Additional information about the status of the Exadata infrastructure.
  final pulumi.Input<String?>? statusReason,

  /// Number of storage servers that are activated for the Exadata infrastructure. Changing this will force terraform to create new resource.
  final pulumi.Input<int?>? storageCount,

  /// Storage server model type of the Exadata infrastructure. For the list of valid model names, use the ListDbSystemShapes operation. This is a mandatory parameter for Exadata.X11M system shape. Changing this will force terraform to create new resource.
  final pulumi.Input<String?>? storageServerType,

  /// Software version of the storage servers on the Exadata infrastructure.
  final pulumi.Input<String?>? storageServerVersion,

  /// Map of tags to assign to the exadata infrastructure. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<Map<String, String>?>? tagsAll,
  final pulumi.Input<CloudExadataInfrastructureTimeouts?>? timeouts,

  /// Total amount of storage, in gigabytes (GB), on the Exadata infrastructure.
  final pulumi.Input<int?>? totalStorageSizeInGbs,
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
      'customerContactsToSendToOcis':
          ?pulumi.Input.mapOptionalInputValue<
            List<CloudExadataInfrastructureCustomerContactsToSendToOci>,
            List<Map<String, dynamic>>
          >(
            customerContactsToSendToOcis,
            (value) =>
                pulumi.Input.encodeList<
                  CloudExadataInfrastructureCustomerContactsToSendToOci,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dataStorageSizeInTbs': ?dataStorageSizeInTbs,
      'databaseServerType': ?databaseServerType,
      'dbNodeStorageSizeInGbs': ?dbNodeStorageSizeInGbs,
      'dbServerVersion': ?dbServerVersion,
      'displayName': ?displayName,
      'lastMaintenanceRunId': ?lastMaintenanceRunId,
      'maintenanceWindow':
          ?pulumi.Input.mapOptionalInputValue<
            CloudExadataInfrastructureMaintenanceWindow,
            Map<String, dynamic>
          >(maintenanceWindow, (value) => value.toMap()),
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
      'tagsAll': ?tagsAll,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            CloudExadataInfrastructureTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'totalStorageSizeInGbs': ?totalStorageSizeInGbs,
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
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      availabilityZone: pulumi.decodeOptionalInput(
        map['availabilityZone'],
        pulumi.decodeString,
      ),
      availabilityZoneId: pulumi.decodeOptionalInput(
        map['availabilityZoneId'],
        pulumi.decodeString,
      ),
      availableStorageSizeInGbs: pulumi.decodeOptionalInput(
        map['availableStorageSizeInGbs'],
        pulumi.decodeInt,
      ),
      computeCount: pulumi.decodeOptionalInput(
        map['computeCount'],
        pulumi.decodeInt,
      ),
      computeModel: pulumi.decodeOptionalInput(
        map['computeModel'],
        pulumi.decodeString,
      ),
      cpuCount: pulumi.decodeOptionalInput(map['cpuCount'], pulumi.decodeInt),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      customerContactsToSendToOcis: pulumi.decodeOptionalInput(
        map['customerContactsToSendToOcis'],
        (value) => pulumi.decodeObjectList(
          value,
          CloudExadataInfrastructureCustomerContactsToSendToOci.fromMap,
        ),
      ),
      dataStorageSizeInTbs: pulumi.decodeOptionalInput(
        map['dataStorageSizeInTbs'],
        pulumi.decodeNumber,
      ),
      databaseServerType: pulumi.decodeOptionalInput(
        map['databaseServerType'],
        pulumi.decodeString,
      ),
      dbNodeStorageSizeInGbs: pulumi.decodeOptionalInput(
        map['dbNodeStorageSizeInGbs'],
        pulumi.decodeInt,
      ),
      dbServerVersion: pulumi.decodeOptionalInput(
        map['dbServerVersion'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      lastMaintenanceRunId: pulumi.decodeOptionalInput(
        map['lastMaintenanceRunId'],
        pulumi.decodeString,
      ),
      maintenanceWindow: pulumi.decodeOptionalObjectInput(
        map['maintenanceWindow'],
        CloudExadataInfrastructureMaintenanceWindow.fromMap,
      ),
      maxCpuCount: pulumi.decodeOptionalInput(
        map['maxCpuCount'],
        pulumi.decodeInt,
      ),
      maxDataStorageInTbs: pulumi.decodeOptionalInput(
        map['maxDataStorageInTbs'],
        pulumi.decodeNumber,
      ),
      maxDbNodeStorageSizeInGbs: pulumi.decodeOptionalInput(
        map['maxDbNodeStorageSizeInGbs'],
        pulumi.decodeInt,
      ),
      maxMemoryInGbs: pulumi.decodeOptionalInput(
        map['maxMemoryInGbs'],
        pulumi.decodeInt,
      ),
      memorySizeInGbs: pulumi.decodeOptionalInput(
        map['memorySizeInGbs'],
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
      ociResourceAnchorName: pulumi.decodeOptionalInput(
        map['ociResourceAnchorName'],
        pulumi.decodeString,
      ),
      ociUrl: pulumi.decodeOptionalInput(map['ociUrl'], pulumi.decodeString),
      ocid: pulumi.decodeOptionalInput(map['ocid'], pulumi.decodeString),
      percentProgress: pulumi.decodeOptionalInput(
        map['percentProgress'],
        pulumi.decodeNumber,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      shape: pulumi.decodeOptionalInput(map['shape'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      statusReason: pulumi.decodeOptionalInput(
        map['statusReason'],
        pulumi.decodeString,
      ),
      storageCount: pulumi.decodeOptionalInput(
        map['storageCount'],
        pulumi.decodeInt,
      ),
      storageServerType: pulumi.decodeOptionalInput(
        map['storageServerType'],
        pulumi.decodeString,
      ),
      storageServerVersion: pulumi.decodeOptionalInput(
        map['storageServerVersion'],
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
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        CloudExadataInfrastructureTimeouts.fromMap,
      ),
      totalStorageSizeInGbs: pulumi.decodeOptionalInput(
        map['totalStorageSizeInGbs'],
        pulumi.decodeInt,
      ),
    );
  }
}
