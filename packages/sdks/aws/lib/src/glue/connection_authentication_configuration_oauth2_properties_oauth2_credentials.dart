// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConnectionAuthenticationConfigurationOauth2PropertiesOauth2Credentials({
  /// OAuth2 access token.
  final pulumi.Input<String?>? accessToken,

  /// JWT token.
  final pulumi.Input<String?>? jwtToken,

  /// OAuth2 refresh token.
  final pulumi.Input<String?>? refreshToken,

  /// Client secret for user-managed client application.
  final pulumi.Input<String?>? userManagedClientApplicationClientSecret,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessToken': ?accessToken,
      'jwtToken': ?jwtToken,
      'refreshToken': ?refreshToken,
      'userManagedClientApplicationClientSecret':
          ?userManagedClientApplicationClientSecret,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessToken: pulumi.decodeOptionalInput(
        map['accessToken'],
        pulumi.decodeString,
      ),
      jwtToken: pulumi.decodeOptionalInput(
        map['jwtToken'],
        pulumi.decodeString,
      ),
      refreshToken: pulumi.decodeOptionalInput(
        map['refreshToken'],
        pulumi.decodeString,
      ),
      userManagedClientApplicationClientSecret: pulumi.decodeOptionalInput(
        map['userManagedClientApplicationClientSecret'],
        pulumi.decodeString,
      ),
    );
  }
}
