// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines the resource properties.
class const HardwareProfileResponse({
  /// Gets or sets the number of vCPUs for the vm.
  final pulumi.Input<int?>? cpuCount,

  /// Gets or sets a value indicating whether to enable dynamic memory or not.
  final pulumi.Input<String?>? dynamicMemoryEnabled,

  /// Gets or sets the max dynamic memory for the vm.
  final pulumi.Input<int?>? dynamicMemoryMaxMB,

  /// Gets or sets the min dynamic memory for the vm.
  final pulumi.Input<int?>? dynamicMemoryMinMB,

  /// Gets highly available property.
  final pulumi.Input<String?>? isHighlyAvailable,

  /// Gets or sets a value indicating whether to enable processor compatibility mode for live migration of VMs.
  final pulumi.Input<String?>? limitCpuForMigration,

  /// MemoryMB is the size of a virtual machine's memory, in MB.
  final pulumi.Input<int?>? memoryMB,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cpuCount': ?cpuCount,
      'dynamicMemoryEnabled': ?dynamicMemoryEnabled,
      'dynamicMemoryMaxMB': ?dynamicMemoryMaxMB,
      'dynamicMemoryMinMB': ?dynamicMemoryMinMB,
      'isHighlyAvailable': ?isHighlyAvailable,
      'limitCpuForMigration': ?limitCpuForMigration,
      'memoryMB': ?memoryMB,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cpuCount: pulumi.decodeOptionalInput(map['cpuCount'], pulumi.decodeInt),
      dynamicMemoryEnabled: pulumi.decodeOptionalInput(
        map['dynamicMemoryEnabled'],
        pulumi.decodeString,
      ),
      dynamicMemoryMaxMB: pulumi.decodeOptionalInput(
        map['dynamicMemoryMaxMB'],
        pulumi.decodeInt,
      ),
      dynamicMemoryMinMB: pulumi.decodeOptionalInput(
        map['dynamicMemoryMinMB'],
        pulumi.decodeInt,
      ),
      isHighlyAvailable: pulumi.decodeOptionalInput(
        map['isHighlyAvailable'],
        pulumi.decodeString,
      ),
      limitCpuForMigration: pulumi.decodeOptionalInput(
        map['limitCpuForMigration'],
        pulumi.decodeString,
      ),
      memoryMB: pulumi.decodeOptionalInput(map['memoryMB'], pulumi.decodeInt),
    );
  }
}
