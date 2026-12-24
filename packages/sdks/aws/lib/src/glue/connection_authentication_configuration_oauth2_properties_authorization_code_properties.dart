// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConnectionAuthenticationConfigurationOauth2PropertiesAuthorizationCodeProperties({
  /// Authorization code.
  required final pulumi.Input<String> authorizationCode,

  /// Redirect URI for OAuth2 flow.
  required final pulumi.Input<String> redirectUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizationCode': authorizationCode,
      'redirectUri': redirectUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizationCode: pulumi.decodeInput(
        map['authorizationCode'],
        pulumi.decodeString,
      ),
      redirectUri: pulumi.decodeInput(map['redirectUri'], pulumi.decodeString),
    );
  }
}
