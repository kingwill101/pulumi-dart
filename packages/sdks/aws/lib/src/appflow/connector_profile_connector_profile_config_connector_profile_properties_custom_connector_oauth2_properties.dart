// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConnectorProfileConnectorProfileConfigConnectorProfilePropertiesCustomConnectorOauth2Properties({
  /// OAuth 2.0 grant type used by the connector for OAuth 2.0 authentication. One of: `AUTHORIZATION_CODE`, `CLIENT_CREDENTIALS`.
  required final pulumi.Input<String> oauth2GrantType,

  /// Token URL required to fetch access and refresh tokens using the authorization code, and to refresh an expired access token using the refresh token.
  required final pulumi.Input<String> tokenUrl,

  /// Map of properties associated with your token URL. Use this parameter to provide any additional details that the connector requires to authenticate your request.
  final pulumi.Input<Map<String, String>?>? tokenUrlCustomProperties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'oauth2GrantType': oauth2GrantType,
      'tokenUrl': tokenUrl,
      'tokenUrlCustomProperties': ?tokenUrlCustomProperties,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      oauth2GrantType: pulumi.decodeInput(
        map['oauth2GrantType'],
        pulumi.decodeString,
      ),
      tokenUrl: pulumi.decodeInput(map['tokenUrl'], pulumi.decodeString),
      tokenUrlCustomProperties: pulumi.decodeOptionalInput(
        map['tokenUrlCustomProperties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
