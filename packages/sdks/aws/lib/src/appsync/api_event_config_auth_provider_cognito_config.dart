// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ApiEventConfigAuthProviderCognitoConfig({
  /// Regular expression for matching the client ID.
  final pulumi.Input<String?>? appIdClientRegex,

  /// AWS region where the user pool is located.
  required final pulumi.Input<String> awsRegion,

  /// ID of the Cognito user pool.
  required final pulumi.Input<String> userPoolId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appIdClientRegex': ?appIdClientRegex,
      'awsRegion': awsRegion,
      'userPoolId': userPoolId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appIdClientRegex: pulumi.decodeOptionalInput(
        map['appIdClientRegex'],
        pulumi.decodeString,
      ),
      awsRegion: pulumi.decodeInput(map['awsRegion'], pulumi.decodeString),
      userPoolId: pulumi.decodeInput(map['userPoolId'], pulumi.decodeString),
    );
  }
}
