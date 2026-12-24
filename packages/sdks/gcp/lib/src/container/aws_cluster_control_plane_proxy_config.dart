// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AwsClusterControlPlaneProxyConfig({
  /// The ARN of the AWS Secret Manager secret that contains the HTTP(S) proxy configuration.
  required final pulumi.Input<String> secretArn,

  /// The version string of the AWS Secret Manager secret that contains the HTTP(S) proxy configuration.
  required final pulumi.Input<String> secretVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'secretArn': secretArn,
      'secretVersion': secretVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      secretArn: pulumi.decodeInput(map['secretArn'], pulumi.decodeString),
      secretVersion: pulumi.decodeInput(
        map['secretVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
