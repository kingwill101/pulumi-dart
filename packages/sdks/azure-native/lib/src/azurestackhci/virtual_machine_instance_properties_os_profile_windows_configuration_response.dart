// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ssh_configuration_response.dart';

/// Windows Configuration for the virtual machine instance
class VirtualMachineInstancePropertiesOsProfileWindowsConfigurationResponse {
  /// Whether to EnableAutomaticUpdates on the machine
  final pulumi.Input<bool?>? enableAutomaticUpdates;

  /// Used to indicate whether Arc for Servers agent onboarding should be triggered during the virtual machine instance creation process.
  final pulumi.Input<bool?>? provisionVMAgent;

  /// Used to indicate whether the VM Config Agent should be installed during the virtual machine creation process.
  final pulumi.Input<bool?>? provisionVMConfigAgent;

  /// Specifies the ssh key configuration for Windows OS.
  final pulumi.Input<SshConfigurationResponse?>? ssh;

  /// TimeZone for the virtual machine instance
  final pulumi.Input<String?>? timeZone;

  /// Creates a new [VirtualMachineInstancePropertiesOsProfileWindowsConfigurationResponse].
  /// [enableAutomaticUpdates] Whether to EnableAutomaticUpdates on the machine
  /// [provisionVMAgent] Used to indicate whether Arc for Servers agent onboarding should be triggered during the virtual machine instance creation process.
  /// [provisionVMConfigAgent] Used to indicate whether the VM Config Agent should be installed during the virtual machine creation process.
  /// [ssh] Specifies the ssh key configuration for Windows OS.
  /// [timeZone] TimeZone for the virtual machine instance
  new({
    this.enableAutomaticUpdates,
    pulumi.Input<bool?>? provisionVMAgent,
    pulumi.Input<bool?>? provisionVMConfigAgent,
    this.ssh,
    this.timeZone,
  }) : provisionVMAgent = provisionVMAgent ?? pulumi.Input.fromValue(true),
       provisionVMConfigAgent =
           provisionVMConfigAgent ?? pulumi.Input.fromValue(true);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableAutomaticUpdates': ?enableAutomaticUpdates,
      'provisionVMAgent': ?provisionVMAgent,
      'provisionVMConfigAgent': ?provisionVMConfigAgent,
      'ssh':
          ?pulumi.Input.mapOptionalInputValue<
            SshConfigurationResponse,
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
      provisionVMConfigAgent: pulumi.decodeOptionalInput(
        map['provisionVMConfigAgent'],
        pulumi.decodeBool,
      ),
      ssh: pulumi.decodeOptionalObjectInput(
        map['ssh'],
        SshConfigurationResponse.fromMap,
      ),
      timeZone: pulumi.decodeOptionalInput(
        map['timeZone'],
        pulumi.decodeString,
      ),
    );
  }
}
