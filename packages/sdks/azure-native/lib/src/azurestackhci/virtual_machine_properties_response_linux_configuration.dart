// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_machine_properties_response_ssh.dart';

/// LinuxConfiguration - linux specific configuration values for the virtual machine
class const VirtualMachinePropertiesResponseLinuxConfiguration({
  /// DisablePasswordAuthentication - whether password authentication should be disabled
  final pulumi.Input<bool?>? disablePasswordAuthentication,

  /// Used to indicate whether Arc for Servers agent onboarding should be triggered during the virtual machine creation process.
  final pulumi.Input<bool?>? provisionVMAgent,

  /// SSH - contains settings related to ssh configuration
  final pulumi.Input<VirtualMachinePropertiesResponseSsh?>? ssh,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disablePasswordAuthentication': ?disablePasswordAuthentication,
      'provisionVMAgent': ?provisionVMAgent,
      'ssh':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachinePropertiesResponseSsh,
            Map<String, dynamic>
          >(ssh, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disablePasswordAuthentication: pulumi.decodeOptionalInput(
        map['disablePasswordAuthentication'],
        pulumi.decodeBool,
      ),
      provisionVMAgent: pulumi.decodeOptionalInput(
        map['provisionVMAgent'],
        pulumi.decodeBool,
      ),
      ssh: pulumi.decodeOptionalObjectInput(
        map['ssh'],
        VirtualMachinePropertiesResponseSsh.fromMap,
      ),
    );
  }
}
