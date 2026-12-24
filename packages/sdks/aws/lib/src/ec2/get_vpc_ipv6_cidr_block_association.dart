// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetVpcIpv6CidrBlockAssociation({
  /// Association ID for the IPv4 CIDR block.
  required final pulumi.Input<String> associationId,

  /// Source that allocated the IP address space. Values: `amazon`, `byoip`, `none`.
  required final pulumi.Input<String> ipSource,

  /// Whether the address is `public` or `private`.
  required final pulumi.Input<String> ipv6AddressAttribute,

  /// IPv6 CIDR block for the association.
  required final pulumi.Input<String> ipv6CidrBlock,

  /// Name of IPv6 address pool from which the IPv6 CIDR block is allocated.
  required final pulumi.Input<String> ipv6Pool,

  /// Name of association's network border group.
  required final pulumi.Input<String> networkBorderGroup,

  /// Current state of the desired VPC. Can be either `"pending"` or `"available"`.
  required final pulumi.Input<String> state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'associationId': associationId,
      'ipSource': ipSource,
      'ipv6AddressAttribute': ipv6AddressAttribute,
      'ipv6CidrBlock': ipv6CidrBlock,
      'ipv6Pool': ipv6Pool,
      'networkBorderGroup': networkBorderGroup,
      'state': state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      associationId: pulumi.decodeInput(
        map['associationId'],
        pulumi.decodeString,
      ),
      ipSource: pulumi.decodeInput(map['ipSource'], pulumi.decodeString),
      ipv6AddressAttribute: pulumi.decodeInput(
        map['ipv6AddressAttribute'],
        pulumi.decodeString,
      ),
      ipv6CidrBlock: pulumi.decodeInput(
        map['ipv6CidrBlock'],
        pulumi.decodeString,
      ),
      ipv6Pool: pulumi.decodeInput(map['ipv6Pool'], pulumi.decodeString),
      networkBorderGroup: pulumi.decodeInput(
        map['networkBorderGroup'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
    );
  }
}
