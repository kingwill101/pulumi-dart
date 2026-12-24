// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetVpcPeeringConnectionPeerCidrBlockSet({
  /// Primary CIDR block of the requester VPC of the specific VPC Peering Connection to retrieve.
  required final pulumi.Input<String> cidrBlock,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'cidrBlock': cidrBlock};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cidrBlock: pulumi.decodeInput(map['cidrBlock'], pulumi.decodeString),
    );
  }
}
