// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetVpcPeeringConnectionPeerIpv6CidrBlockSet({
  /// IPv6 CIDR block associated to the VPC of the specific VPC Peering Connection.
  required final pulumi.Input<String> ipv6CidrBlock,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ipv6CidrBlock': ipv6CidrBlock};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipv6CidrBlock: pulumi.decodeInput(
        map['ipv6CidrBlock'],
        pulumi.decodeString,
      ),
    );
  }
}
