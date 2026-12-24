// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_db_servers_db_server_db_server_patching_detail.dart';

class const GetDbServersDbServer({
  /// List of unique identifiers for the Autonomous VMs.
  required final pulumi.Input<List<String>> autonomousVirtualMachineIds,

  /// List of identifiers for the Autonomous VM clusters.
  required final pulumi.Input<List<String>> autonomousVmClusterIds,

  /// OCI compute model used when you create or clone an instance: **ECPU** or **OCPU**. ECPUs are based on the number of cores elastically allocated from a pool of compute and storage servers, while OCPUs are based on the physical core of a processor with hyper-threading enabled.
  required final pulumi.Input<String> computeModel,

  /// Number of CPU cores enabled on the database server.
  required final pulumi.Input<int> cpuCoreCount,

  /// Date and time when the database server was created.
  required final pulumi.Input<String> createdAt,

  /// Amount of local node storage, in gigabytes (GB), that's allocated on the database server.
  required final pulumi.Input<int> dbNodeStorageSizeInGbs,

  /// Scheduling details for the quarterly maintenance window. Patching and system updates take place during the maintenance window.
  required final pulumi.Input<List<GetDbServersDbServerDbServerPatchingDetail>>
  dbServerPatchingDetails,

  /// User-friendly name of the database server. The name doesn't need to be unique.
  required final pulumi.Input<String> displayName,

  /// ID of the Exadata infrastructure that hosts the database server.
  required final pulumi.Input<String> exadataInfrastructureId,

  /// Unique identifier of the database server.
  required final pulumi.Input<String> id,

  /// Total number of CPU cores available on the database server.
  required final pulumi.Input<int> maxCpuCount,

  /// Total amount of local node storage, in gigabytes (GB), that's available on the database server.
  required final pulumi.Input<int> maxDbNodeStorageInGbs,

  /// Total amount of memory, in gigabytes (GB), that's available on the database server.
  required final pulumi.Input<int> maxMemoryInGbs,

  /// Amount of memory, in gigabytes (GB), that's allocated on the database server.
  required final pulumi.Input<int> memorySizeInGbs,

  /// Name of the OCI resource anchor for the database server.
  required final pulumi.Input<String> ociResourceAnchorName,

  /// OCID of the database server.
  required final pulumi.Input<String> ocid,

  /// Hardware system model of the Exadata infrastructure that the database server is hosted on. The shape determines the amount of CPU, storage, and memory resources available.
  required final pulumi.Input<String> shape,

  /// Current status of the database server.
  required final pulumi.Input<String> status,

  /// Additional information about the status of the database server.
  required final pulumi.Input<String> statusReason,

  /// IDs of the VM clusters that are associated with the database server.
  required final pulumi.Input<List<String>> vmClusterIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autonomousVirtualMachineIds': autonomousVirtualMachineIds,
      'autonomousVmClusterIds': autonomousVmClusterIds,
      'computeModel': computeModel,
      'cpuCoreCount': cpuCoreCount,
      'createdAt': createdAt,
      'dbNodeStorageSizeInGbs': dbNodeStorageSizeInGbs,
      'dbServerPatchingDetails':
          pulumi.Input.mapInputValue<
            List<GetDbServersDbServerDbServerPatchingDetail>,
            List<Map<String, dynamic>>
          >(
            dbServerPatchingDetails,
            (value) =>
                pulumi.Input.encodeList<
                  GetDbServersDbServerDbServerPatchingDetail,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'displayName': displayName,
      'exadataInfrastructureId': exadataInfrastructureId,
      'id': id,
      'maxCpuCount': maxCpuCount,
      'maxDbNodeStorageInGbs': maxDbNodeStorageInGbs,
      'maxMemoryInGbs': maxMemoryInGbs,
      'memorySizeInGbs': memorySizeInGbs,
      'ociResourceAnchorName': ociResourceAnchorName,
      'ocid': ocid,
      'shape': shape,
      'status': status,
      'statusReason': statusReason,
      'vmClusterIds': vmClusterIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autonomousVirtualMachineIds: pulumi.decodeInput(
        map['autonomousVirtualMachineIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      autonomousVmClusterIds: pulumi.decodeInput(
        map['autonomousVmClusterIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      computeModel: pulumi.decodeInput(
        map['computeModel'],
        pulumi.decodeString,
      ),
      cpuCoreCount: pulumi.decodeInput(map['cpuCoreCount'], pulumi.decodeInt),
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      dbNodeStorageSizeInGbs: pulumi.decodeInput(
        map['dbNodeStorageSizeInGbs'],
        pulumi.decodeInt,
      ),
      dbServerPatchingDetails: pulumi.decodeInput(
        map['dbServerPatchingDetails'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDbServersDbServerDbServerPatchingDetail.fromMap,
        ),
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      exadataInfrastructureId: pulumi.decodeInput(
        map['exadataInfrastructureId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      maxCpuCount: pulumi.decodeInput(map['maxCpuCount'], pulumi.decodeInt),
      maxDbNodeStorageInGbs: pulumi.decodeInput(
        map['maxDbNodeStorageInGbs'],
        pulumi.decodeInt,
      ),
      maxMemoryInGbs: pulumi.decodeInput(
        map['maxMemoryInGbs'],
        pulumi.decodeInt,
      ),
      memorySizeInGbs: pulumi.decodeInput(
        map['memorySizeInGbs'],
        pulumi.decodeInt,
      ),
      ociResourceAnchorName: pulumi.decodeInput(
        map['ociResourceAnchorName'],
        pulumi.decodeString,
      ),
      ocid: pulumi.decodeInput(map['ocid'], pulumi.decodeString),
      shape: pulumi.decodeInput(map['shape'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      statusReason: pulumi.decodeInput(
        map['statusReason'],
        pulumi.decodeString,
      ),
      vmClusterIds: pulumi.decodeInput(
        map['vmClusterIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
