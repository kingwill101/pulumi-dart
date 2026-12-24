// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VirtualNetworkIpAddressPool({
  /// The list of IP address prefixes allocated to the Virtual Network.
  final pulumi.Input<List<String>?>? allocatedIpAddressPrefixes,

  /// The ID of the Network Manager IP Address Management (IPAM) Pool.
  required final pulumi.Input<String> id,

  /// The number of IP addresses to allocated to the Virtual Network. The value must be a string that represents a positive number, e.g., `"100"`.
  ///
  /// &gt; **Note:** `numberOfIpAddresses` cannot be decreased.
  required final pulumi.Input<String> numberOfIpAddresses,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocatedIpAddressPrefixes': ?allocatedIpAddressPrefixes,
      'id': id,
      'numberOfIpAddresses': numberOfIpAddresses,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocatedIpAddressPrefixes: pulumi.decodeOptionalInput(
        map['allocatedIpAddressPrefixes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      numberOfIpAddresses: pulumi.decodeInput(
        map['numberOfIpAddresses'],
        pulumi.decodeString,
      ),
    );
  }
}
