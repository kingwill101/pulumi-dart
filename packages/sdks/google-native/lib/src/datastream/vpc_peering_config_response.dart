// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The VPC Peering configuration is used to create VPC peering between Datastream and the consumer's VPC.
class const VpcPeeringConfigResponse({
  /// A free subnet for peering. (CIDR of /29)
  required final pulumi.Input<String> subnet,

  /// Fully qualified name of the VPC that Datastream will peer to. Format: `projects/{project}/global/{networks}/{name}`
  required final pulumi.Input<String> vpc,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'subnet': subnet, 'vpc': vpc};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      subnet: pulumi.decodeInput(map['subnet'], pulumi.decodeString),
      vpc: pulumi.decodeInput(map['vpc'], pulumi.decodeString),
    );
  }
}
