// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CxToolVersionToolOpenApiSpecAuthenticationOauthConfig({
  /// The client ID from the OAuth provider.
  required final pulumi.Input<String> clientId,

  /// Optional. The client secret from the OAuth provider. If the `secretVersionForClientSecret` field is set, this field will be ignored.
  /// **Note**: This property is sensitive and will not be displayed in the plan.
  final pulumi.Input<String?>? clientSecret,

  /// OAuth grant types.
  /// See [OauthGrantType](https://cloud.google.com/dialogflow/cx/docs/reference/rest/v3/projects.locations.agents.tools#oauthgranttype) for valid values
  required final pulumi.Input<String> oauthGrantType,

  /// Optional. The OAuth scopes to grant.
  final pulumi.Input<List<String>?>? scopes,

  /// Optional. The name of the SecretManager secret version resource storing the client secret.
  /// If this field is set, the clientSecret field will be ignored.
  /// Format: projects/{project}/secrets/{secret}/versions/{version}
  final pulumi.Input<String?>? secretVersionForClientSecret,

  /// The token endpoint in the OAuth provider to exchange for an access token.
  required final pulumi.Input<String> tokenEndpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientId': clientId,
      'clientSecret': ?clientSecret,
      'oauthGrantType': oauthGrantType,
      'scopes': ?scopes,
      'secretVersionForClientSecret': ?secretVersionForClientSecret,
      'tokenEndpoint': tokenEndpoint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientId: pulumi.decodeInput(map['clientId'], pulumi.decodeString),
      clientSecret: pulumi.decodeOptionalInput(
        map['clientSecret'],
        pulumi.decodeString,
      ),
      oauthGrantType: pulumi.decodeInput(
        map['oauthGrantType'],
        pulumi.decodeString,
      ),
      scopes: pulumi.decodeOptionalInput(
        map['scopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      secretVersionForClientSecret: pulumi.decodeOptionalInput(
        map['secretVersionForClientSecret'],
        pulumi.decodeString,
      ),
      tokenEndpoint: pulumi.decodeInput(
        map['tokenEndpoint'],
        pulumi.decodeString,
      ),
    );
  }
}
