// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDomainCognitoOption({
  /// Enabled disabled toggle for off-peak update window
  required final pulumi.Input<bool> enabled,

  /// Cognito Identity pool used by the domain.
  required final pulumi.Input<String> identityPoolId,

  /// IAM Role with the AmazonOpenSearchServiceCognitoAccess policy attached.
  required final pulumi.Input<String> roleArn,

  /// Cognito User pool used by the domain.
  required final pulumi.Input<String> userPoolId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'identityPoolId': identityPoolId,
      'roleArn': roleArn,
      'userPoolId': userPoolId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      identityPoolId: pulumi.decodeInput(
        map['identityPoolId'],
        pulumi.decodeString,
      ),
      roleArn: pulumi.decodeInput(map['roleArn'], pulumi.decodeString),
      userPoolId: pulumi.decodeInput(map['userPoolId'], pulumi.decodeString),
    );
  }
}
