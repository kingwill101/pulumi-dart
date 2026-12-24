// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'linux_patch_settings_response.dart';
import 'ssh_configuration_response.dart';

/// Specifies the Linux operating system settings on the virtual machine. For a
/// list of supported Linux distributions, see [Linux on Azure-Endorsed
/// Distributions](https://learn.microsoft.com/azure/virtual-machines/linux/endorsed-distros).
class const LinuxConfigurationResponse({
  /// Specifies whether password authentication should be disabled.
  final pulumi.Input<bool?>? disablePasswordAuthentication,

  /// Indicates whether VMAgent Platform Updates is enabled for the Linux virtual
  /// machine. Default value is false.
  final pulumi.Input<bool?>? enableVMAgentPlatformUpdates,

  /// [Preview Feature] Specifies settings related to VM Guest Patching on Linux.
  final pulumi.Input<LinuxPatchSettingsResponse?>? patchSettings,

  /// Indicates whether virtual machine agent should be provisioned on the virtual
  /// machine. When this property is not specified in the request body, default
  /// behavior is to set it to true. This will ensure that VM Agent is installed on
  /// the VM so that extensions can be added to the VM later.
  final pulumi.Input<bool?>? provisionVMAgent,

  /// Specifies the ssh key configuration for a Linux OS.
  final pulumi.Input<SshConfigurationResponse?>? ssh,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disablePasswordAuthentication': ?disablePasswordAuthentication,
      'enableVMAgentPlatformUpdates': ?enableVMAgentPlatformUpdates,
      'patchSettings':
          ?pulumi.Input.mapOptionalInputValue<
            LinuxPatchSettingsResponse,
            Map<String, dynamic>
          >(patchSettings, (value) => value.toMap()),
      'provisionVMAgent': ?provisionVMAgent,
      'ssh':
          ?pulumi.Input.mapOptionalInputValue<
            SshConfigurationResponse,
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
      enableVMAgentPlatformUpdates: pulumi.decodeOptionalInput(
        map['enableVMAgentPlatformUpdates'],
        pulumi.decodeBool,
      ),
      patchSettings: pulumi.decodeOptionalObjectInput(
        map['patchSettings'],
        LinuxPatchSettingsResponse.fromMap,
      ),
      provisionVMAgent: pulumi.decodeOptionalInput(
        map['provisionVMAgent'],
        pulumi.decodeBool,
      ),
      ssh: pulumi.decodeOptionalObjectInput(
        map['ssh'],
        SshConfigurationResponse.fromMap,
      ),
    );
  }
}
