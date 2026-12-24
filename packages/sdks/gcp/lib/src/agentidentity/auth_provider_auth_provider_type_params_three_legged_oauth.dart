// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AuthProviderAuthProviderTypeParamsThreeLeggedOauth({
  /// The authorization endpoint to send users to for consenting to delegate
  /// to the agent.
  /// eg. "https://auth.atlassian.com/authorize"
  final pulumi.Input<String?>? authorizationUrl,

  /// The client ID of the OAuth client.
  final pulumi.Input<String?>? clientId,

  /// Input only. The client secret of the OAuth client.
  /// **Note**: This property is sensitive and will not be displayed in the plan.
  final pulumi.Input<String?>? clientSecret,

  /// **NOTE:** This field is write-only and its value will not be updated in state as part of read operations.
  /// (Optional, Write-Only)
  /// Input only. The client secret of the OAuth client.
  /// **Note**: This property is write-only and will not be read from the API.
  ///
  /// &gt; **Note:** One of `clientSecret` or `clientSecretWo` can only be set.
  final pulumi.Input<String?>? clientSecretWo,

  /// Triggers update of `clientSecretWo` write-only. Increment this value when an update to `clientSecretWo` is needed. For more info see [updating write-only arguments](https://www.terraform.io/docs/providers/google/guides/using_write_only_arguments.html#updating-write-only-arguments)
  final pulumi.Input<String?>? clientSecretWoVersion,

  /// The default continue URI for 3LO flow and it will be used when no continue
  /// URI is provided in the RetrieveCredentials request.
  final pulumi.Input<String?>? defaultContinueUri,

  /// Enables Proof Key for Code Exchange (PKCE) for the OAuth flow to prevent
  /// authorization code interception attacks.
  final pulumi.Input<bool?>? enablePkce,

  /// (Output)
  /// The redirect URL this authProvider uses for the OAuth exchange.
  /// This is deterministic based on the name of the auth_provider.
  final pulumi.Input<String?>? redirectUrl,

  /// The token endpoint for requesting tokens on behalf of an end user.
  /// eg. "https://auth.atlassian.com/oauth/token"
  final pulumi.Input<String?>? tokenUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizationUrl': ?authorizationUrl,
      'clientId': ?clientId,
      'clientSecret': ?clientSecret,
      'clientSecretWo': ?clientSecretWo,
      'clientSecretWoVersion': ?clientSecretWoVersion,
      'defaultContinueUri': ?defaultContinueUri,
      'enablePkce': ?enablePkce,
      'redirectUrl': ?redirectUrl,
      'tokenUrl': ?tokenUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizationUrl: pulumi.decodeOptionalInput(
        map['authorizationUrl'],
        pulumi.decodeString,
      ),
      clientId: pulumi.decodeOptionalInput(
        map['clientId'],
        pulumi.decodeString,
      ),
      clientSecret: pulumi.decodeOptionalInput(
        map['clientSecret'],
        pulumi.decodeString,
      ),
      clientSecretWo: pulumi.decodeOptionalInput(
        map['clientSecretWo'],
        pulumi.decodeString,
      ),
      clientSecretWoVersion: pulumi.decodeOptionalInput(
        map['clientSecretWoVersion'],
        pulumi.decodeString,
      ),
      defaultContinueUri: pulumi.decodeOptionalInput(
        map['defaultContinueUri'],
        pulumi.decodeString,
      ),
      enablePkce: pulumi.decodeOptionalInput(
        map['enablePkce'],
        pulumi.decodeBool,
      ),
      redirectUrl: pulumi.decodeOptionalInput(
        map['redirectUrl'],
        pulumi.decodeString,
      ),
      tokenUrl: pulumi.decodeOptionalInput(
        map['tokenUrl'],
        pulumi.decodeString,
      ),
    );
  }
}
