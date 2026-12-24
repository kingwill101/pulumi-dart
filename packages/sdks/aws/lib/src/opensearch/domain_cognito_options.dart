// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainCognitoOptions({
  /// Whether Amazon Cognito authentication with Dashboard is enabled or not. Default is `false`.
  final pulumi.Input<bool?>? enabled,

  /// ID of the Cognito Identity Pool to use.
  required final pulumi.Input<String> identityPoolId,

  /// ARN of the IAM role that has the AmazonOpenSearchServiceCognitoAccess policy attached.
  required final pulumi.Input<String> roleArn,

  /// ID of the Cognito User Pool to use.
  required final pulumi.Input<String> userPoolId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'identityPoolId': identityPoolId,
      'roleArn': roleArn,
      'userPoolId': userPoolId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      identityPoolId: pulumi.decodeInput(
        map['identityPoolId'],
        pulumi.decodeString,
      ),
      roleArn: pulumi.decodeInput(map['roleArn'], pulumi.decodeString),
      userPoolId: pulumi.decodeInput(map['userPoolId'], pulumi.decodeString),
    );
  }
}
