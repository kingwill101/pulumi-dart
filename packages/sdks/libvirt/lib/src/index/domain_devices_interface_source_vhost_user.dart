// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_interface_source_vhost_user_chardev.dart';

class const DomainDevicesInterfaceSourceVhostUser({
  /// Defines the source settings for the EGD backend.
  final pulumi.Input<DomainDevicesInterfaceSourceVhostUserChardev?>? chardev,

  /// Indicates the device name for the VHostUser interface.
  required final pulumi.Input<String> dev,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'chardev':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesInterfaceSourceVhostUserChardev,
            Map<String, dynamic>
          >(chardev, (value) => value.toMap()),
      'dev': dev,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      chardev: pulumi.decodeOptionalObjectInput(
        map['chardev'],
        DomainDevicesInterfaceSourceVhostUserChardev.fromMap,
      ),
      dev: pulumi.decodeInput(map['dev'], pulumi.decodeString),
    );
  }
}
