// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MagicTransitSiteLanStaticAddressingDhcpRelay({
  /// List of DHCP server IPs.
  final pulumi.Input<List<String>?>? serverAddresses,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'serverAddresses': ?serverAddresses};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      serverAddresses: pulumi.decodeOptionalInput(
        map['serverAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
