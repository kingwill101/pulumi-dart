// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesInterfaceSourceServerLocal({
  /// Specifies the local address for UDP communications on the network interface.
  final pulumi.Input<String?>? address,

  /// Sets the local port number for UDP traffic on the network interface.
  final pulumi.Input<double?>? port,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'address': ?address, 'port': ?port};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address: pulumi.decodeOptionalInput(map['address'], pulumi.decodeString),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeNumber),
    );
  }
}
