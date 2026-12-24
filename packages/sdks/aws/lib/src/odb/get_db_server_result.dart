// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_db_server_db_server_patching_detail.dart';

/// Result data returned by getDbServer.
class const GetDbServerResult({
  /// List of unique identifiers for the Autonomous VMs associated with this database server.
  final List<String>? autonomousVirtualMachineIds,

  /// OCID of the autonomous VM clusters that are associated with the database server.
  final List<String>? autonomousVmClusterIds,
  final String? cloudExadataInfrastructureId,

  /// Compute model of the database server.
  final String? computeModel,

  /// Number of CPU cores enabled on the database server.
  final int? cpuCoreCount,

  /// Date and time when the database server was created.
  final String? createdAt,

  /// Allocated local node storage in GBs on the database server.
  final int? dbNodeStorageSizeInGbs,

  /// Scheduling details for the quarterly maintenance window. Patching and system updates take place during the maintenance window.
  final List<GetDbServerDbServerPatchingDetail>? dbServerPatchingDetails,

  /// Display name of the database server.
  final String? displayName,

  /// Exadata infrastructure ID of the database server.
  final String? exadataInfrastructureId,
  final String? id,

  /// Total number of CPU cores available.
  final int? maxCpuCount,

  /// Total local node storage available in GBs.
  final int? maxDbNodeStorageInGbs,

  /// Total memory available in GBs.
  final int? maxMemoryInGbs,

  /// Allocated memory in GBs on the database server.
  final int? memorySizeInGbs,

  /// Name of the OCI resource anchor.
  final String? ociResourceAnchorName,

  /// OCID of the database server to retrieve information about.
  final String? ocid,
  final String? region,

  /// Shape of the database server. The shape determines the amount of CPU, storage, and memory resources available.
  final String? shape,

  /// Status of the database server.
  final String? status,

  /// Additional information about the current status of the database server.
  final String? statusReason,

  /// OCID of the VM clusters that are associated with the database server.
  final List<String>? vmClusterIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autonomousVirtualMachineIds': ?autonomousVirtualMachineIds,
      'autonomousVmClusterIds': ?autonomousVmClusterIds,
      'cloudExadataInfrastructureId': ?cloudExadataInfrastructureId,
      'computeModel': ?computeModel,
      'cpuCoreCount': ?cpuCoreCount,
      'createdAt': ?createdAt,
      'dbNodeStorageSizeInGbs': ?dbNodeStorageSizeInGbs,
      'dbServerPatchingDetails': ?switch (dbServerPatchingDetails) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDbServerDbServerPatchingDetail,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'displayName': ?displayName,
      'exadataInfrastructureId': ?exadataInfrastructureId,
      'id': ?id,
      'maxCpuCount': ?maxCpuCount,
      'maxDbNodeStorageInGbs': ?maxDbNodeStorageInGbs,
      'maxMemoryInGbs': ?maxMemoryInGbs,
      'memorySizeInGbs': ?memorySizeInGbs,
      'ociResourceAnchorName': ?ociResourceAnchorName,
      'ocid': ?ocid,
      'region': ?region,
      'shape': ?shape,
      'status': ?status,
      'statusReason': ?statusReason,
      'vmClusterIds': ?vmClusterIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autonomousVirtualMachineIds: pulumi.decodeOptional(
        map['autonomousVirtualMachineIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      autonomousVmClusterIds: pulumi.decodeOptional(
        map['autonomousVmClusterIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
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
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      dbNodeStorageSizeInGbs: pulumi.decodeOptional(
        map['dbNodeStorageSizeInGbs'],
        pulumi.decodeInt,
      ),
      dbServerPatchingDetails: pulumi.decodeOptional(
        map['dbServerPatchingDetails'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDbServerDbServerPatchingDetail.fromMap,
        ),
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      exadataInfrastructureId: pulumi.decodeOptional(
        map['exadataInfrastructureId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      maxCpuCount: pulumi.decodeOptional(map['maxCpuCount'], pulumi.decodeInt),
      maxDbNodeStorageInGbs: pulumi.decodeOptional(
        map['maxDbNodeStorageInGbs'],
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
      ociResourceAnchorName: pulumi.decodeOptional(
        map['ociResourceAnchorName'],
        pulumi.decodeString,
      ),
      ocid: pulumi.decodeOptional(map['ocid'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      shape: pulumi.decodeOptional(map['shape'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      statusReason: pulumi.decodeOptional(
        map['statusReason'],
        pulumi.decodeString,
      ),
      vmClusterIds: pulumi.decodeOptional(
        map['vmClusterIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
