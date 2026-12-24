// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDbServersDbServer({
  /// The list of [OCIDs](https://docs.oracle.com/en-us/iaas/Content/General/Concepts/identifiers.htm) of the Autonomous Virtual Machines associated with the DB Server.
  required final pulumi.Input<List<String>> autonomousVirtualMachineDs,

  /// The list of [OCIDs](https://docs.oracle.com/en-us/iaas/Content/General/Concepts/identifiers.htm) of the Autonomous VM Clusters associated with the DB Server.
  required final pulumi.Input<List<String>> autonomousVmClusterIds,

  /// The [OCID](https://docs.oracle.com/en-us/iaas/Content/General/Concepts/identifiers.htm) of the compartment.
  required final pulumi.Input<String> compartmentId,

  /// The compute model of the Exadata Infrastructure.
  required final pulumi.Input<String> computeModel,

  /// The number of CPU cores enabled on the DB Server.
  required final pulumi.Input<int> cpuCoreCount,

  /// The [OCID](https://docs.oracle.com/en-us/iaas/Content/General/Concepts/identifiers.htm) of the Db nodes associated with the DB Server.
  required final pulumi.Input<List<String>> dbNodeIds,

  /// The allocated local node storage in GBs on the DB Server.
  required final pulumi.Input<int> dbNodeStorageSizeInGbs,

  /// The user-friendly name for the DB Server. The name does not need to be unique.
  required final pulumi.Input<String> displayName,

  /// The [OCID](https://docs.oracle.com/en-us/iaas/Content/General/Concepts/identifiers.htm) of the Exadata infrastructure.
  required final pulumi.Input<String> exadataInfrastructureId,

  /// Additional information about the current lifecycle state.
  required final pulumi.Input<String> lifecycleDetails,

  /// The current state of the DB Server.
  required final pulumi.Input<String> lifecycleState,

  /// The total number of CPU cores available.
  required final pulumi.Input<int> maxCpuCount,

  /// The total local node storage available in GBs.
  required final pulumi.Input<int> maxDbNodeStorageInGbs,

  /// The total memory available in GBs.
  required final pulumi.Input<int> maxMemoryInGbs,

  /// The allocated memory in GBs on the DB Server.
  required final pulumi.Input<int> memorySizeInGbs,

  /// The [OCID](https://docs.oracle.com/en-us/iaas/Content/General/Concepts/identifiers.htm) of the DB Server.
  required final pulumi.Input<String> ocid,

  /// The shape of the DB Server. The shape determines the amount of CPU, storage, and memory resources available.
  required final pulumi.Input<String> shape,

  /// The date and time that the DB Server was created.
  required final pulumi.Input<String> timeCreated,

  /// The [OCID](https://docs.oracle.com/en-us/iaas/Content/General/Concepts/identifiers.htm) of the VM Clusters associated with the DB Server.
  required final pulumi.Input<List<String>> vmClusterIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autonomousVirtualMachineDs': autonomousVirtualMachineDs,
      'autonomousVmClusterIds': autonomousVmClusterIds,
      'compartmentId': compartmentId,
      'computeModel': computeModel,
      'cpuCoreCount': cpuCoreCount,
      'dbNodeIds': dbNodeIds,
      'dbNodeStorageSizeInGbs': dbNodeStorageSizeInGbs,
      'displayName': displayName,
      'exadataInfrastructureId': exadataInfrastructureId,
      'lifecycleDetails': lifecycleDetails,
      'lifecycleState': lifecycleState,
      'maxCpuCount': maxCpuCount,
      'maxDbNodeStorageInGbs': maxDbNodeStorageInGbs,
      'maxMemoryInGbs': maxMemoryInGbs,
      'memorySizeInGbs': memorySizeInGbs,
      'ocid': ocid,
      'shape': shape,
      'timeCreated': timeCreated,
      'vmClusterIds': vmClusterIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autonomousVirtualMachineDs: pulumi.decodeInput(
        map['autonomousVirtualMachineDs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      autonomousVmClusterIds: pulumi.decodeInput(
        map['autonomousVmClusterIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      compartmentId: pulumi.decodeInput(
        map['compartmentId'],
        pulumi.decodeString,
      ),
      computeModel: pulumi.decodeInput(
        map['computeModel'],
        pulumi.decodeString,
      ),
      cpuCoreCount: pulumi.decodeInput(map['cpuCoreCount'], pulumi.decodeInt),
      dbNodeIds: pulumi.decodeInput(
        map['dbNodeIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      dbNodeStorageSizeInGbs: pulumi.decodeInput(
        map['dbNodeStorageSizeInGbs'],
        pulumi.decodeInt,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      exadataInfrastructureId: pulumi.decodeInput(
        map['exadataInfrastructureId'],
        pulumi.decodeString,
      ),
      lifecycleDetails: pulumi.decodeInput(
        map['lifecycleDetails'],
        pulumi.decodeString,
      ),
      lifecycleState: pulumi.decodeInput(
        map['lifecycleState'],
        pulumi.decodeString,
      ),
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
      ocid: pulumi.decodeInput(map['ocid'], pulumi.decodeString),
      shape: pulumi.decodeInput(map['shape'], pulumi.decodeString),
      timeCreated: pulumi.decodeInput(map['timeCreated'], pulumi.decodeString),
      vmClusterIds: pulumi.decodeInput(
        map['vmClusterIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
