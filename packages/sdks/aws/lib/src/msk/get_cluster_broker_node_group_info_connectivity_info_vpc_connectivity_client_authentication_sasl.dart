// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetClusterBrokerNodeGroupInfoConnectivityInfoVpcConnectivityClientAuthenticationSasl({
  /// Whether SASL IAM authentication is enabled for VPC connectivity.
  required final pulumi.Input<bool> iam,

  /// Whether SASL SCRAM authentication is enabled for VPC connectivity.
  required final pulumi.Input<bool> scram,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'iam': iam, 'scram': scram};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      iam: pulumi.decodeInput(map['iam'], pulumi.decodeBool),
      scram: pulumi.decodeInput(map['scram'], pulumi.decodeBool),
    );
  }
}
