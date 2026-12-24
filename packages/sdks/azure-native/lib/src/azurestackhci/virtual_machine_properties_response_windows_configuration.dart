// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_machine_properties_response_ssh.dart';

/// Windows Configuration for the virtual machine
class const VirtualMachinePropertiesResponseWindowsConfiguration({
  /// Whether to EnableAutomaticUpdates on the machine
  final pulumi.Input<bool?>? enableAutomaticUpdates,

  /// Used to indicate whether Arc for Servers agent onboarding should be triggered during the virtual machine creation process.
  final pulumi.Input<bool?>? provisionVMAgent,

  /// SSH Configuration
  final pulumi.Input<VirtualMachinePropertiesResponseSsh?>? ssh,

  /// TimeZone for the virtual machine
  final pulumi.Input<String?>? timeZone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableAutomaticUpdates': ?enableAutomaticUpdates,
      'provisionVMAgent': ?provisionVMAgent,
      'ssh':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachinePropertiesResponseSsh,
            Map<String, dynamic>
          >(ssh, (value) => value.toMap()),
      'timeZone': ?timeZone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableAutomaticUpdates: pulumi.decodeOptionalInput(
        map['enableAutomaticUpdates'],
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
      timeZone: pulumi.decodeOptionalInput(
        map['timeZone'],
        pulumi.decodeString,
      ),
    );
  }
}
