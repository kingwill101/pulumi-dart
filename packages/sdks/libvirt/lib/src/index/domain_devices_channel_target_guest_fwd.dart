// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesChannelTargetGuestFwd({
  /// This field specifies the address to which the guest forwarding will connect.
  final pulumi.Input<String?>? address,

  /// This field sets the port number for the guest forwarding connection.
  final pulumi.Input<String?>? port,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'address': ?address, 'port': ?port};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address: pulumi.decodeOptionalInput(map['address'], pulumi.decodeString),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeString),
    );
  }
}
