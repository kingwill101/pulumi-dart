// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AwsClusterControlPlaneAwsServicesAuthentication({
  /// The Amazon Resource Name (ARN) of the role that the Anthos Multi-Cloud API will assume when managing AWS resources on your account.
  required final pulumi.Input<String> roleArn,

  /// Optional. An identifier for the assumed role session. When unspecified, it defaults to `multicloud-service-agent`.
  final pulumi.Input<String?>? roleSessionName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'roleArn': roleArn,
      'roleSessionName': ?roleSessionName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      roleArn: pulumi.decodeInput(map['roleArn'], pulumi.decodeString),
      roleSessionName: pulumi.decodeOptionalInput(
        map['roleSessionName'],
        pulumi.decodeString,
      ),
    );
  }
}
