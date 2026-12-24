// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetConnectionAuthenticationConfigurationOauth2PropertyAuthorizationCodeProperty({
  /// Authorization code used to obtain an access token.
  required final pulumi.Input<String> authorizationCode,

  /// Redirect URI used in the authorization code request.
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
