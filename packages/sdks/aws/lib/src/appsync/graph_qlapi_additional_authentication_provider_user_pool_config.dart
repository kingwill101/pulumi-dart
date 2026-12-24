// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GraphQLApiAdditionalAuthenticationProviderUserPoolConfig({
  /// Regular expression for validating the incoming Amazon Cognito User Pool app client ID.
  final pulumi.Input<String?>? appIdClientRegex,

  /// AWS region in which the user pool was created.
  final pulumi.Input<String?>? awsRegion,

  /// User pool ID.
  required final pulumi.Input<String> userPoolId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appIdClientRegex': ?appIdClientRegex,
      'awsRegion': ?awsRegion,
      'userPoolId': userPoolId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appIdClientRegex: pulumi.decodeOptionalInput(
        map['appIdClientRegex'],
        pulumi.decodeString,
      ),
      awsRegion: pulumi.decodeOptionalInput(
        map['awsRegion'],
        pulumi.decodeString,
      ),
      userPoolId: pulumi.decodeInput(map['userPoolId'], pulumi.decodeString),
    );
  }
}
