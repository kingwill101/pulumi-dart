// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VirtualMachineManagerVirtualMachineInstanceHardware({
  /// The number of vCPUs for the Virtual Machine. Possible values are between `1` and `64`.
  final pulumi.Input<int?>? cpuCount,

  /// The max dynamic memory for the Virtual Machine. Possible values are between `32` and `1048576`.
  final pulumi.Input<int?>? dynamicMemoryMaxInMb,

  /// The min dynamic memory for the Virtual Machine. Possible values are between `32` and `1048576`.
  final pulumi.Input<int?>? dynamicMemoryMinInMb,

  /// Whether processor compatibility mode for live migration of Virtual Machines is enabled.
  final pulumi.Input<bool?>? limitCpuForMigrationEnabled,

  /// The size of a Virtual Machine's memory. Possible values are between `32` and `1048576`.
  final pulumi.Input<int?>? memoryInMb,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cpuCount': ?cpuCount,
      'dynamicMemoryMaxInMb': ?dynamicMemoryMaxInMb,
      'dynamicMemoryMinInMb': ?dynamicMemoryMinInMb,
      'limitCpuForMigrationEnabled': ?limitCpuForMigrationEnabled,
      'memoryInMb': ?memoryInMb,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cpuCount: pulumi.decodeOptionalInput(map['cpuCount'], pulumi.decodeInt),
      dynamicMemoryMaxInMb: pulumi.decodeOptionalInput(
        map['dynamicMemoryMaxInMb'],
        pulumi.decodeInt,
      ),
      dynamicMemoryMinInMb: pulumi.decodeOptionalInput(
        map['dynamicMemoryMinInMb'],
        pulumi.decodeInt,
      ),
      limitCpuForMigrationEnabled: pulumi.decodeOptionalInput(
        map['limitCpuForMigrationEnabled'],
        pulumi.decodeBool,
      ),
      memoryInMb: pulumi.decodeOptionalInput(
        map['memoryInMb'],
        pulumi.decodeInt,
      ),
    );
  }
}
