// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ssh_configuration.dart';

/// Specifies the Linux operating system settings on the virtual machine.
class const LinuxConfiguration({
  /// Specifies the ssh key configuration for a Linux OS.
  final pulumi.Input<SshConfiguration?>? ssh,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ssh':
          ?pulumi.Input.mapOptionalInputValue<
            SshConfiguration,
            Map<String, dynamic>
          >(ssh, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ssh: pulumi.decodeOptionalObjectInput(
        map['ssh'],
        SshConfiguration.fromMap,
      ),
    );
  }
}
