// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentRemoteA2aAgentA2aConfigApiAuthenticationOauthConfig({
  /// The client ID from the OAuth provider.
  required final pulumi.Input<String> clientId,

  /// The name of the SecretManager secret version resource storing the
  /// client secret.
  /// Format: `projects/{project}/secrets/{secret}/versions/{version}`
  /// Note: You should grant `roles/secretmanager.secretAccessor` role to the CES
  /// service agent
  /// `service-@gcp-sa-ces.iam.gserviceaccount.com`.
  required final pulumi.Input<String> clientSecretVersion,

  /// OAuth grant types.
  /// Possible values:
  /// CLIENT_CREDENTIAL
  required final pulumi.Input<String> oauthGrantType,

  /// The OAuth scopes to grant.
  final pulumi.Input<List<String>?>? scopes,

  /// The token endpoint in the OAuth provider to exchange for an access token.
  required final pulumi.Input<String> tokenEndpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientId': clientId,
      'clientSecretVersion': clientSecretVersion,
      'oauthGrantType': oauthGrantType,
      'scopes': ?scopes,
      'tokenEndpoint': tokenEndpoint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientId: pulumi.decodeInput(map['clientId'], pulumi.decodeString),
      clientSecretVersion: pulumi.decodeInput(
        map['clientSecretVersion'],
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
      tokenEndpoint: pulumi.decodeInput(
        map['tokenEndpoint'],
        pulumi.decodeString,
      ),
    );
  }
}
