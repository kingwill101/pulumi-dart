// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GatewayGatewayNetworkInterface({
  /// IP version 4 (IPv4) address of the interface.
  final pulumi.Input<String?>? ipv4Address,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ipv4Address': ?ipv4Address};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipv4Address: pulumi.decodeOptionalInput(
        map['ipv4Address'],
        pulumi.decodeString,
      ),
    );
  }
}
