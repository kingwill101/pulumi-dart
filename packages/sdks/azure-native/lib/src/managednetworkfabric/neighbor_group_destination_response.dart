// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// An array of destination IPv4 Addresses or IPv6 Addresses.
class const NeighborGroupDestinationResponse({
  /// Array of IPv4 Addresses.
  final pulumi.Input<List<String>?>? ipv4Addresses,

  /// Array of IPv6 Addresses.
  final pulumi.Input<List<String>?>? ipv6Addresses,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipv4Addresses': ?ipv4Addresses,
      'ipv6Addresses': ?ipv6Addresses,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipv4Addresses: pulumi.decodeOptionalInput(
        map['ipv4Addresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ipv6Addresses: pulumi.decodeOptionalInput(
        map['ipv6Addresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
