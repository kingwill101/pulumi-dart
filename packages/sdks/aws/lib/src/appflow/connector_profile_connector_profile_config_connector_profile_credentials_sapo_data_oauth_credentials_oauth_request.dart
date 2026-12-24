// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConnectorProfileConnectorProfileConfigConnectorProfileCredentialsSapoDataOauthCredentialsOauthRequest({
  /// Code provided by the connector when it has been authenticated via the connected app.
  final pulumi.Input<String?>? authCode,

  /// URL to which the authentication server redirects the browser after authorization has been granted.
  final pulumi.Input<String?>? redirectUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authCode': ?authCode,
      'redirectUri': ?redirectUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authCode: pulumi.decodeOptionalInput(
        map['authCode'],
        pulumi.decodeString,
      ),
      redirectUri: pulumi.decodeOptionalInput(
        map['redirectUri'],
        pulumi.decodeString,
      ),
    );
  }
}
