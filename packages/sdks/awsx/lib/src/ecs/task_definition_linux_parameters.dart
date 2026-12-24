// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'task_definition_device.dart';
import 'task_definition_kernel_capabilities.dart';
import 'task_definition_tmpfs.dart';

class const TaskDefinitionLinuxParameters({
  final pulumi.Input<TaskDefinitionKernelCapabilities?>? capabilities,
  final pulumi.Input<List<TaskDefinitionDevice>?>? devices,
  final pulumi.Input<bool?>? initProcessEnabled,
  final pulumi.Input<int?>? maxSwap,
  final pulumi.Input<int?>? sharedMemorySize,
  final pulumi.Input<int?>? swappiness,
  final pulumi.Input<List<TaskDefinitionTmpfs>?>? tmpfs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capabilities':
          ?pulumi.Input.mapOptionalInputValue<
            TaskDefinitionKernelCapabilities,
            Map<String, dynamic>
          >(capabilities, (value) => value.toMap()),
      'devices':
          ?pulumi.Input.mapOptionalInputValue<
            List<TaskDefinitionDevice>,
            List<Map<String, dynamic>>
          >(
            devices,
            (value) =>
                pulumi.Input.encodeList<
                  TaskDefinitionDevice,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'initProcessEnabled': ?initProcessEnabled,
      'maxSwap': ?maxSwap,
      'sharedMemorySize': ?sharedMemorySize,
      'swappiness': ?swappiness,
      'tmpfs':
          ?pulumi.Input.mapOptionalInputValue<
            List<TaskDefinitionTmpfs>,
            List<Map<String, dynamic>>
          >(
            tmpfs,
            (value) =>
                pulumi.Input.encodeList<
                  TaskDefinitionTmpfs,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capabilities: pulumi.decodeOptionalObjectInput(
        map['capabilities'],
        TaskDefinitionKernelCapabilities.fromMap,
      ),
      devices: pulumi.decodeOptionalInput(
        map['devices'],
        (value) => pulumi.decodeObjectList(value, TaskDefinitionDevice.fromMap),
      ),
      initProcessEnabled: pulumi.decodeOptionalInput(
        map['initProcessEnabled'],
        pulumi.decodeBool,
      ),
      maxSwap: pulumi.decodeOptionalInput(map['maxSwap'], pulumi.decodeInt),
      sharedMemorySize: pulumi.decodeOptionalInput(
        map['sharedMemorySize'],
        pulumi.decodeInt,
      ),
      swappiness: pulumi.decodeOptionalInput(
        map['swappiness'],
        pulumi.decodeInt,
      ),
      tmpfs: pulumi.decodeOptionalInput(
        map['tmpfs'],
        (value) => pulumi.decodeObjectList(value, TaskDefinitionTmpfs.fromMap),
      ),
    );
  }
}
