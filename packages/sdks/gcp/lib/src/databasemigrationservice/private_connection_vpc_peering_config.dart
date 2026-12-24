// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PrivateConnectionVpcPeeringConfig({
  /// A free subnet for peering. (CIDR of /29)
  required final pulumi.Input<String> subnet,

  /// Fully qualified name of the VPC that Database Migration Service will peer to.
  /// Format: projects/{project}/global/{networks}/{name}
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
