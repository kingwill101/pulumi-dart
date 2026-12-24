// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_machine_config.dart';

/// Runtime using Virtual Machine for computing.
class const VirtualMachine({
  /// Virtual Machine configuration settings.
  final pulumi.Input<VirtualMachineConfig?>? virtualMachineConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'virtualMachineConfig':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachineConfig,
            Map<String, dynamic>
          >(virtualMachineConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      virtualMachineConfig: pulumi.decodeOptionalObjectInput(
        map['virtualMachineConfig'],
        VirtualMachineConfig.fromMap,
      ),
    );
  }
}
