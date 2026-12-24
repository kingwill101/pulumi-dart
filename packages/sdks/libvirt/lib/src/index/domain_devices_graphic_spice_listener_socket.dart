// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesGraphicSpiceListenerSocket({
  /// Defines the socket's attributes for listener configurations in the Spice protocol.
  final pulumi.Input<String?>? socket,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'socket': ?socket};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      socket: pulumi.decodeOptionalInput(map['socket'], pulumi.decodeString),
    );
  }
}
