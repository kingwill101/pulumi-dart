// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConnectorProfileConnectorProfileConfigConnectorProfilePropertiesSapoDataOauthProperties({
  /// Authorization code URL required to redirect to the SAP Login Page to fetch the authorization code for OAuth type authentication.
  required final pulumi.Input<String> authCodeUrl,

  /// OAuth scopes required for OAuth type authentication.
  required final pulumi.Input<List<String>> oauthScopes,

  /// Token URL required to fetch access and refresh tokens using the authorization code, and to refresh an expired access token using the refresh token.
  required final pulumi.Input<String> tokenUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authCodeUrl': authCodeUrl,
      'oauthScopes': oauthScopes,
      'tokenUrl': tokenUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authCodeUrl: pulumi.decodeInput(map['authCodeUrl'], pulumi.decodeString),
      oauthScopes: pulumi.decodeInput(
        map['oauthScopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tokenUrl: pulumi.decodeInput(map['tokenUrl'], pulumi.decodeString),
    );
  }
}
