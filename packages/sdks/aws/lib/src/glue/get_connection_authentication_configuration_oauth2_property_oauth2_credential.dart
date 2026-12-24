// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetConnectionAuthenticationConfigurationOauth2PropertyOauth2Credential({
  /// Access token used for OAuth2 authentication.
  required final pulumi.Input<String> accessToken,

  /// JWT token used for OAuth2 authentication.
  required final pulumi.Input<String> jwtToken,

  /// Refresh token used for OAuth2 authentication.
  required final pulumi.Input<String> refreshToken,

  /// Client secret of the user-managed client application.
  required final pulumi.Input<String> userManagedClientApplicationClientSecret,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessToken': accessToken,
      'jwtToken': jwtToken,
      'refreshToken': refreshToken,
      'userManagedClientApplicationClientSecret':
          userManagedClientApplicationClientSecret,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessToken: pulumi.decodeInput(map['accessToken'], pulumi.decodeString),
      jwtToken: pulumi.decodeInput(map['jwtToken'], pulumi.decodeString),
      refreshToken: pulumi.decodeInput(
        map['refreshToken'],
        pulumi.decodeString,
      ),
      userManagedClientApplicationClientSecret: pulumi.decodeInput(
        map['userManagedClientApplicationClientSecret'],
        pulumi.decodeString,
      ),
    );
  }
}
