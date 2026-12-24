// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_job_definition_node_property_node_range_property_container_linux_parameter_device.dart';
import 'get_job_definition_node_property_node_range_property_container_linux_parameter_tmpf.dart';

class const GetJobDefinitionNodePropertyNodeRangePropertyContainerLinuxParameter({
  /// Host devices to expose to the container. See `devices` below.
  required final pulumi.Input<
    List<
      GetJobDefinitionNodePropertyNodeRangePropertyContainerLinuxParameterDevice
    >
  >
  devices,

  /// If true, run an init process inside the container that forwards signals and reaps processes.
  required final pulumi.Input<bool> initProcessEnabled,

  /// Total amount of swap memory (in MiB) a container can use.
  required final pulumi.Input<int> maxSwap,

  /// Value for the size (in MiB) of the `/dev/shm` volume.
  required final pulumi.Input<int> sharedMemorySize,

  /// Value used to tune a container's memory swappiness behavior.
  required final pulumi.Input<int> swappiness,

  /// Container path, mount options, and size (in MiB) of the tmpfs mount. See `tmpfs` below.
  required final pulumi.Input<
    List<
      GetJobDefinitionNodePropertyNodeRangePropertyContainerLinuxParameterTmpf
    >
  >
  tmpfs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'devices':
          pulumi.Input.mapInputValue<
            List<
              GetJobDefinitionNodePropertyNodeRangePropertyContainerLinuxParameterDevice
            >,
            List<Map<String, dynamic>>
          >(
            devices,
            (value) =>
                pulumi.Input.encodeList<
                  GetJobDefinitionNodePropertyNodeRangePropertyContainerLinuxParameterDevice,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'initProcessEnabled': initProcessEnabled,
      'maxSwap': maxSwap,
      'sharedMemorySize': sharedMemorySize,
      'swappiness': swappiness,
      'tmpfs':
          pulumi.Input.mapInputValue<
            List<
              GetJobDefinitionNodePropertyNodeRangePropertyContainerLinuxParameterTmpf
            >,
            List<Map<String, dynamic>>
          >(
            tmpfs,
            (value) =>
                pulumi.Input.encodeList<
                  GetJobDefinitionNodePropertyNodeRangePropertyContainerLinuxParameterTmpf,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      devices: pulumi.decodeInput(
        map['devices'],
        (value) => pulumi.decodeObjectList(
          value,
          GetJobDefinitionNodePropertyNodeRangePropertyContainerLinuxParameterDevice
              .fromMap,
        ),
      ),
      initProcessEnabled: pulumi.decodeInput(
        map['initProcessEnabled'],
        pulumi.decodeBool,
      ),
      maxSwap: pulumi.decodeInput(map['maxSwap'], pulumi.decodeInt),
      sharedMemorySize: pulumi.decodeInput(
        map['sharedMemorySize'],
        pulumi.decodeInt,
      ),
      swappiness: pulumi.decodeInput(map['swappiness'], pulumi.decodeInt),
      tmpfs: pulumi.decodeInput(
        map['tmpfs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetJobDefinitionNodePropertyNodeRangePropertyContainerLinuxParameterTmpf
              .fromMap,
        ),
      ),
    );
  }
}
