// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_machine_config_response.dart';

/// Runtime using Virtual Machine for computing.
class const VirtualMachineResponse({
  /// The unique identifier of the Managed Compute Engine instance.
  required final pulumi.Input<String> instanceId,

  /// The user-friendly name of the Managed Compute Engine instance.
  required final pulumi.Input<String> instanceName,

  /// Virtual Machine configuration settings.
  required final pulumi.Input<VirtualMachineConfigResponse>
  virtualMachineConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceId': instanceId,
      'instanceName': instanceName,
      'virtualMachineConfig':
          pulumi.Input.mapInputValue<
            VirtualMachineConfigResponse,
            Map<String, dynamic>
          >(virtualMachineConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceId: pulumi.decodeInput(map['instanceId'], pulumi.decodeString),
      instanceName: pulumi.decodeInput(
        map['instanceName'],
        pulumi.decodeString,
      ),
      virtualMachineConfig: pulumi.decodeObjectInput(
        map['virtualMachineConfig'],
        VirtualMachineConfigResponse.fromMap,
      ),
    );
  }
}
