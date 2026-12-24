// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterBrokerNodeGroupInfoConnectivityInfoVpcConnectivityClientAuthenticationSasl({
  /// Whether to enable IAM client authentication. Defaults to `false`.
  final pulumi.Input<bool?>? iam,

  /// Whether to enable SCRAM client authentication via AWS Secrets Manager. Defaults to `false`.
  final pulumi.Input<bool?>? scram,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'iam': ?iam, 'scram': ?scram};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      iam: pulumi.decodeOptionalInput(map['iam'], pulumi.decodeBool),
      scram: pulumi.decodeOptionalInput(map['scram'], pulumi.decodeBool),
    );
  }
}
