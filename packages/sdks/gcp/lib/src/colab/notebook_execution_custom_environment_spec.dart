// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'notebook_execution_custom_environment_spec_machine_spec.dart';
import 'notebook_execution_custom_environment_spec_network_spec.dart';
import 'notebook_execution_custom_environment_spec_persistent_disk_spec.dart';
import 'notebook_execution_custom_environment_spec_shielded_instance_config.dart';

class const NotebookExecutionCustomEnvironmentSpec({
  /// 'The machine configuration of the runtime.'
  /// Structure is documented below.
  final pulumi.Input<NotebookExecutionCustomEnvironmentSpecMachineSpec?>?
  machineSpec,

  /// The network configuration for the runtime.
  /// Structure is documented below.
  final pulumi.Input<NotebookExecutionCustomEnvironmentSpecNetworkSpec?>?
  networkSpec,

  /// The configuration for the data disk of the runtime.
  /// Structure is documented below.
  final pulumi.Input<NotebookExecutionCustomEnvironmentSpecPersistentDiskSpec?>?
  persistentDiskSpec,

  /// Shielded VM configuration.
  /// Structure is documented below.
  final pulumi.Input<
    NotebookExecutionCustomEnvironmentSpecShieldedInstanceConfig?
  >?
  shieldedInstanceConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'machineSpec':
          ?pulumi.Input.mapOptionalInputValue<
            NotebookExecutionCustomEnvironmentSpecMachineSpec,
            Map<String, dynamic>
          >(machineSpec, (value) => value.toMap()),
      'networkSpec':
          ?pulumi.Input.mapOptionalInputValue<
            NotebookExecutionCustomEnvironmentSpecNetworkSpec,
            Map<String, dynamic>
          >(networkSpec, (value) => value.toMap()),
      'persistentDiskSpec':
          ?pulumi.Input.mapOptionalInputValue<
            NotebookExecutionCustomEnvironmentSpecPersistentDiskSpec,
            Map<String, dynamic>
          >(persistentDiskSpec, (value) => value.toMap()),
      'shieldedInstanceConfig':
          ?pulumi.Input.mapOptionalInputValue<
            NotebookExecutionCustomEnvironmentSpecShieldedInstanceConfig,
            Map<String, dynamic>
          >(shieldedInstanceConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      machineSpec: pulumi.decodeOptionalObjectInput(
        map['machineSpec'],
        NotebookExecutionCustomEnvironmentSpecMachineSpec.fromMap,
      ),
      networkSpec: pulumi.decodeOptionalObjectInput(
        map['networkSpec'],
        NotebookExecutionCustomEnvironmentSpecNetworkSpec.fromMap,
      ),
      persistentDiskSpec: pulumi.decodeOptionalObjectInput(
        map['persistentDiskSpec'],
        NotebookExecutionCustomEnvironmentSpecPersistentDiskSpec.fromMap,
      ),
      shieldedInstanceConfig: pulumi.decodeOptionalObjectInput(
        map['shieldedInstanceConfig'],
        NotebookExecutionCustomEnvironmentSpecShieldedInstanceConfig.fromMap,
      ),
    );
  }
}
