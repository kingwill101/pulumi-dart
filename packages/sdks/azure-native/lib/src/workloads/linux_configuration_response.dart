// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ssh_configuration_response.dart';
import 'ssh_key_pair_response.dart';

/// Specifies the Linux operating system settings on the virtual machine. For a list of supported Linux distributions, see [Linux on Azure-Endorsed Distributions](https://learn.microsoft.com/azure/virtual-machines/linux/endorsed-distros).
class const LinuxConfigurationResponse({
  /// Specifies whether password authentication should be disabled.
  final pulumi.Input<bool?>? disablePasswordAuthentication,

  /// The OS Type
  /// Expected value is 'Linux'.
  required final pulumi.Input<String> osType,

  /// Specifies the ssh key configuration for a Linux OS. (This property is deprecated, please use 'sshKeyPair' instead)
  final pulumi.Input<SshConfigurationResponse?>? ssh,

  /// The SSH Key-pair used to authenticate with the VM's.
  final pulumi.Input<SshKeyPairResponse?>? sshKeyPair,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disablePasswordAuthentication': ?disablePasswordAuthentication,
      'osType': osType,
      'ssh':
          ?pulumi.Input.mapOptionalInputValue<
            SshConfigurationResponse,
            Map<String, dynamic>
          >(ssh, (value) => value.toMap()),
      'sshKeyPair':
          ?pulumi.Input.mapOptionalInputValue<
            SshKeyPairResponse,
            Map<String, dynamic>
          >(sshKeyPair, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disablePasswordAuthentication: pulumi.decodeOptionalInput(
        map['disablePasswordAuthentication'],
        pulumi.decodeBool,
      ),
      osType: pulumi.decodeInput(map['osType'], pulumi.decodeString),
      ssh: pulumi.decodeOptionalObjectInput(
        map['ssh'],
        SshConfigurationResponse.fromMap,
      ),
      sshKeyPair: pulumi.decodeOptionalObjectInput(
        map['sshKeyPair'],
        SshKeyPairResponse.fromMap,
      ),
    );
  }
}
