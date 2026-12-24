// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesInterfaceSourceDirect({
  /// Defines the physical device name for the direct attachment of the network interface.
  final pulumi.Input<String?>? dev,

  /// Sets the mode for the direct connection of the network interface, specifying how it interacts with the host.
  final pulumi.Input<String?>? mode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'dev': ?dev, 'mode': ?mode};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dev: pulumi.decodeOptionalInput(map['dev'], pulumi.decodeString),
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
    );
  }
}
