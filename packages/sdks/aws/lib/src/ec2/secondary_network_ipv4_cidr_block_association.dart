// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SecondaryNetworkIpv4CidrBlockAssociation({
  /// Association ID for the IPv4 CIDR block.
  required final pulumi.Input<String> associationId,

  /// IPv4 CIDR block.
  required final pulumi.Input<String> cidrBlock,

  /// State of the IPv4 CIDR block association.
  required final pulumi.Input<String> state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'associationId': associationId,
      'cidrBlock': cidrBlock,
      'state': state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      associationId: pulumi.decodeInput(
        map['associationId'],
        pulumi.decodeString,
      ),
      cidrBlock: pulumi.decodeInput(map['cidrBlock'], pulumi.decodeString),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
    );
  }
}
