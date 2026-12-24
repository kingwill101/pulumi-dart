// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The VPC Peering configuration is used to create VPC peering between Datastream and the consumer's VPC.
class const VpcPeeringConfigResponseDatastreamV1alpha1({
  /// A free subnet for peering. (CIDR of /29)
  required final pulumi.Input<String> subnet,

  /// fully qualified name of the VPC Datastream will peer to.
  required final pulumi.Input<String> vpcName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'subnet': subnet, 'vpcName': vpcName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      subnet: pulumi.decodeInput(map['subnet'], pulumi.decodeString),
      vpcName: pulumi.decodeInput(map['vpcName'], pulumi.decodeString),
    );
  }
}
