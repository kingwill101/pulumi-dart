// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_machine_properties_response_dynamic_memory_config.dart';

/// HardwareProfile - Specifies the hardware settings for the virtual machine.
class VirtualMachinePropertiesResponseHardwareProfile {
  final pulumi.Input<VirtualMachinePropertiesResponseDynamicMemoryConfig?>?
  dynamicMemoryConfig;

  /// RAM in MB for the virtual machine
  final pulumi.Input<double?>? memoryMB;

  /// number of processors for the virtual machine
  final pulumi.Input<int?>? processors;
  final pulumi.Input<String?>? vmSize;

  /// Creates a new [VirtualMachinePropertiesResponseHardwareProfile].
  /// [dynamicMemoryConfig] Optional.
  /// [memoryMB] RAM in MB for the virtual machine
  /// [processors] number of processors for the virtual machine
  /// [vmSize] Optional.
  new({
    this.dynamicMemoryConfig,
    this.memoryMB,
    this.processors,
    pulumi.Input<String?>? vmSize,
  }) : vmSize = vmSize ?? pulumi.Input.fromValue('Default');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dynamicMemoryConfig':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachinePropertiesResponseDynamicMemoryConfig,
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
        VirtualMachinePropertiesResponseDynamicMemoryConfig.fromMap,
      ),
      memoryMB: pulumi.decodeOptionalInput(
        map['memoryMB'],
        pulumi.decodeNumber,
      ),
      processors: pulumi.decodeOptionalInput(
        map['processors'],
        pulumi.decodeInt,
      ),
      vmSize: pulumi.decodeOptionalInput(map['vmSize'], pulumi.decodeString),
    );
  }
}
