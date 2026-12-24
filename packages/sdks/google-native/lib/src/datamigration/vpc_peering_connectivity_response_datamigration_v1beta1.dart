// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The details of the VPC where the source database is located in Google Cloud. We will use this information to set up the VPC peering connection between Cloud SQL and this VPC.
class const VpcPeeringConnectivityResponseDatamigrationV1beta1({
  /// The name of the VPC network to peer with the Cloud SQL private network.
  required final pulumi.Input<String> vpc,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'vpc': vpc};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(vpc: pulumi.decodeInput(map['vpc'], pulumi.decodeString));
  }
}
