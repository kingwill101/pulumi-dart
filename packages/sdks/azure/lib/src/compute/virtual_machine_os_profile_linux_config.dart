// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_machine_os_profile_linux_config_ssh_key.dart';

class const VirtualMachineOsProfileLinuxConfig({
  /// Specifies whether password authentication should be disabled. If set to `false`, an `adminPassword` must be specified.
  required final pulumi.Input<bool> disablePasswordAuthentication,

  /// One or more `sshKeys` blocks as defined below. This field is required if `disablePasswordAuthentication` is set to `true`.
  final pulumi.Input<List<VirtualMachineOsProfileLinuxConfigSshKey>?>? sshKeys,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disablePasswordAuthentication': disablePasswordAuthentication,
      'sshKeys':
          ?pulumi.Input.mapOptionalInputValue<
            List<VirtualMachineOsProfileLinuxConfigSshKey>,
            List<Map<String, dynamic>>
          >(
            sshKeys,
            (value) =>
                pulumi.Input.encodeList<
                  VirtualMachineOsProfileLinuxConfigSshKey,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disablePasswordAuthentication: pulumi.decodeInput(
        map['disablePasswordAuthentication'],
        pulumi.decodeBool,
      ),
      sshKeys: pulumi.decodeOptionalInput(
        map['sshKeys'],
        (value) => pulumi.decodeObjectList(
          value,
          VirtualMachineOsProfileLinuxConfigSshKey.fromMap,
        ),
      ),
    );
  }
}
