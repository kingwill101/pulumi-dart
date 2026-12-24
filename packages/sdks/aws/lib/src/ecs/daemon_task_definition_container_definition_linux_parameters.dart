// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'daemon_task_definition_container_definition_linux_parameters_capabilities.dart';
import 'daemon_task_definition_container_definition_linux_parameters_device.dart';
import 'daemon_task_definition_container_definition_linux_parameters_tmpf.dart';

class const DaemonTaskDefinitionContainerDefinitionLinuxParameters({
  /// Linux capabilities for the container. Detailed below.
  final pulumi.Input<
    DaemonTaskDefinitionContainerDefinitionLinuxParametersCapabilities?
  >?
  capabilities,

  /// Any host devices to expose to the container. Detailed below.
  final pulumi.Input<
    List<DaemonTaskDefinitionContainerDefinitionLinuxParametersDevice>?
  >?
  devices,

  /// Run an init process inside the container that forwards signals and reaps processes.
  final pulumi.Input<bool?>? initProcessEnabled,

  /// Container path, mount options, and size of the tmpfs mount. Detailed below.
  final pulumi.Input<
    List<DaemonTaskDefinitionContainerDefinitionLinuxParametersTmpf>?
  >?
  tmpfs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capabilities':
          ?pulumi.Input.mapOptionalInputValue<
            DaemonTaskDefinitionContainerDefinitionLinuxParametersCapabilities,
            Map<String, dynamic>
          >(capabilities, (value) => value.toMap()),
      'devices':
          ?pulumi.Input.mapOptionalInputValue<
            List<DaemonTaskDefinitionContainerDefinitionLinuxParametersDevice>,
            List<Map<String, dynamic>>
          >(
            devices,
            (value) =>
                pulumi.Input.encodeList<
                  DaemonTaskDefinitionContainerDefinitionLinuxParametersDevice,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'initProcessEnabled': ?initProcessEnabled,
      'tmpfs':
          ?pulumi.Input.mapOptionalInputValue<
            List<DaemonTaskDefinitionContainerDefinitionLinuxParametersTmpf>,
            List<Map<String, dynamic>>
          >(
            tmpfs,
            (value) =>
                pulumi.Input.encodeList<
                  DaemonTaskDefinitionContainerDefinitionLinuxParametersTmpf,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capabilities: pulumi.decodeOptionalObjectInput(
        map['capabilities'],
        DaemonTaskDefinitionContainerDefinitionLinuxParametersCapabilities
            .fromMap,
      ),
      devices: pulumi.decodeOptionalInput(
        map['devices'],
        (value) => pulumi.decodeObjectList(
          value,
          DaemonTaskDefinitionContainerDefinitionLinuxParametersDevice.fromMap,
        ),
      ),
      initProcessEnabled: pulumi.decodeOptionalInput(
        map['initProcessEnabled'],
        pulumi.decodeBool,
      ),
      tmpfs: pulumi.decodeOptionalInput(
        map['tmpfs'],
        (value) => pulumi.decodeObjectList(
          value,
          DaemonTaskDefinitionContainerDefinitionLinuxParametersTmpf.fromMap,
        ),
      ),
    );
  }
}
