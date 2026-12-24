// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ToolRemoteAgentToolApiAuthenticationOauthConfig({
  /// (Output)
  /// The client ID from the OAuth provider.
  final pulumi.Input<String?>? clientId,

  /// (Output)
  /// The name of the SecretManager secret version resource storing the
  /// client secret.
  /// Format: `projects/{project}/secrets/{secret}/versions/{version}`
  /// Note: You should grant `roles/secretmanager.secretAccessor` role to the CES
  /// service agent
  /// `service-&lt;PROJECT-NUMBER&gt;@gcp-sa-ces.iam.gserviceaccount.com`.
  final pulumi.Input<String?>? clientSecretVersion,

  /// (Output)
  /// OAuth grant types.
  /// Possible values:
  /// CLIENT_CREDENTIAL
  final pulumi.Input<String?>? oauthGrantType,

  /// (Output)
  /// The OAuth scopes to grant. If not specified, the default scope
  /// `https://www.googleapis.com/auth/cloud-platform` is used.
  final pulumi.Input<List<String>?>? scopes,

  /// (Output)
  /// The token endpoint in the OAuth provider to exchange for an access token.
  final pulumi.Input<String?>? tokenEndpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientId': ?clientId,
      'clientSecretVersion': ?clientSecretVersion,
      'oauthGrantType': ?oauthGrantType,
      'scopes': ?scopes,
      'tokenEndpoint': ?tokenEndpoint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientId: pulumi.decodeOptionalInput(
        map['clientId'],
        pulumi.decodeString,
      ),
      clientSecretVersion: pulumi.decodeOptionalInput(
        map['clientSecretVersion'],
        pulumi.decodeString,
      ),
      oauthGrantType: pulumi.decodeOptionalInput(
        map['oauthGrantType'],
        pulumi.decodeString,
      ),
      scopes: pulumi.decodeOptionalInput(
        map['scopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tokenEndpoint: pulumi.decodeOptionalInput(
        map['tokenEndpoint'],
        pulumi.decodeString,
      ),
    );
  }
}
