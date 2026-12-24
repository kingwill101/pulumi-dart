// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_machine_properties_dynamic_memory_config.dart';

/// HardwareProfile - Specifies the hardware settings for the virtual machine.
class VirtualMachinePropertiesHardwareProfile {
  final pulumi.Input<VirtualMachinePropertiesDynamicMemoryConfig?>?
  dynamicMemoryConfig;

  /// RAM in MB for the virtual machine
  final pulumi.Input<double?>? memoryMB;

  /// number of processors for the virtual machine
  final pulumi.Input<int?>? processors;
  final pulumi.Input<dynamic>? vmSize;

  /// Creates a new [VirtualMachinePropertiesHardwareProfile].
  /// [dynamicMemoryConfig] Optional.
  /// [memoryMB] RAM in MB for the virtual machine
  /// [processors] number of processors for the virtual machine
  /// [vmSize] Optional.
  new({
    this.dynamicMemoryConfig,
    this.memoryMB,
    this.processors,
    pulumi.Input<dynamic>? vmSize,
  }) : vmSize = vmSize ?? pulumi.Input.fromValue('Default');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dynamicMemoryConfig':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachinePropertiesDynamicMemoryConfig,
            Map<String, dynamic>
          >(dynamicMemoryConfig, (value) => value.toMap()),
      'memoryMB': ?memoryMB,
      'processors': ?processors,
      'vmSize': ?vmSize,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dynamicMemoryConfig: pulumi.decodeOptionalObjectInput(
        map['dynamicMemoryConfig'],
        VirtualMachinePropertiesDynamicMemoryConfig.fromMap,
      ),
      memoryMB: pulumi.decodeOptionalInput(
        map['memoryMB'],
        pulumi.decodeNumber,
      ),
      processors: pulumi.decodeOptionalInput(
        map['processors'],
        pulumi.decodeInt,
      ),
      vmSize: pulumi.decodeOptionalInput(map['vmSize'], (value) => value),
    );
  }
}
