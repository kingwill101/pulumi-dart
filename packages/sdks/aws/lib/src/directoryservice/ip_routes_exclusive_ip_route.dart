// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const IpRoutesExclusiveIpRoute({
  /// IPv4 CIDR block, such as `10.0.0.0/24`. For a single address, use a `/32` block, such as `10.0.0.0/32`. Must be unique across all `ipRoute` blocks.
  final pulumi.Input<String?>? cidrIp,

  /// IPv6 CIDR block, such as `2001:db8::/64`. For a single address, use a `/128` block. Must be unique across all `ipRoute` blocks.
  final pulumi.Input<String?>? cidrIpv6,

  /// Description of the address block.
  final pulumi.Input<String?>? description,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cidrIp': ?cidrIp,
      'cidrIpv6': ?cidrIpv6,
      'description': ?description,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cidrIp: pulumi.decodeOptionalInput(map['cidrIp'], pulumi.decodeString),
      cidrIpv6: pulumi.decodeOptionalInput(
        map['cidrIpv6'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
    );
  }
}
