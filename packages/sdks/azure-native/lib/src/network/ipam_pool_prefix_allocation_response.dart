// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// IpamPool prefix allocation reference.
class const IpamPoolPrefixAllocationResponse({
  /// List of assigned IP address prefixes in the IpamPool of the associated resource.
  required final pulumi.Input<List<String>> allocatedAddressPrefixes,

  /// Resource id of the associated Azure IpamPool resource.
  final pulumi.Input<String?>? id,

  /// Number of IP addresses to allocate.
  final pulumi.Input<String?>? numberOfIpAddresses,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocatedAddressPrefixes': allocatedAddressPrefixes,
      'id': ?id,
      'numberOfIpAddresses': ?numberOfIpAddresses,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocatedAddressPrefixes: pulumi.decodeInput(
        map['allocatedAddressPrefixes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      numberOfIpAddresses: pulumi.decodeOptionalInput(
        map['numberOfIpAddresses'],
        pulumi.decodeString,
      ),
    );
  }
}
