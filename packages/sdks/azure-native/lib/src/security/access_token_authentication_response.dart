// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The environment authentication details
class const AccessTokenAuthenticationResponse({
  /// The access token that will be used while authenticating with the onboarded environment
  final pulumi.Input<String?>? accessToken,

  /// The authentication type
  /// Expected value is 'AccessToken'.
  required final pulumi.Input<String> authenticationType,

  /// The user name that will be used while authenticating with the onboarded environment
  final pulumi.Input<String?>? username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessToken': ?accessToken,
      'authenticationType': authenticationType,
      'username': ?username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessToken: pulumi.decodeOptionalInput(
        map['accessToken'],
        pulumi.decodeString,
      ),
      authenticationType: pulumi.decodeInput(
        map['authenticationType'],
        pulumi.decodeString,
      ),
      username: pulumi.decodeOptionalInput(
        map['username'],
        pulumi.decodeString,
      ),
    );
  }
}
