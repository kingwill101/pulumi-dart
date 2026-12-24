// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CustomRoutingAcceleratorIpSet({
  /// IP addresses to use for BYOIP accelerators. If not specified, the service assigns IP addresses. Valid values: 1 or 2 IPv4 addresses.
  final pulumi.Input<List<String>?>? ipAddresses,

  /// Type of IP addresses included in this IP set.
  final pulumi.Input<String?>? ipFamily,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipAddresses': ?ipAddresses,
      'ipFamily': ?ipFamily,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipAddresses: pulumi.decodeOptionalInput(
        map['ipAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ipFamily: pulumi.decodeOptionalInput(
        map['ipFamily'],
        pulumi.decodeString,
      ),
    );
  }
}
