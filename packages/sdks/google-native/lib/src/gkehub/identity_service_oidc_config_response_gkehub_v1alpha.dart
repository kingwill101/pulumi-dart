// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration for OIDC Auth flow.
class const IdentityServiceOidcConfigResponseGkehubV1alpha({
  /// PEM-encoded CA for OIDC provider.
  required final pulumi.Input<String> certificateAuthorityData,

  /// ID for OIDC client application.
  required final pulumi.Input<String> clientId,

  /// Input only. Unencrypted OIDC client secret will be passed to the GKE Hub CLH.
  required final pulumi.Input<String> clientSecret,

  /// Flag to denote if reverse proxy is used to connect to auth provider. This flag should be set to true when provider is not reachable by Google Cloud Console.
  required final pulumi.Input<bool> deployCloudConsoleProxy,

  /// Enable access token.
  required final pulumi.Input<bool> enableAccessToken,

  /// Encrypted OIDC Client secret
  required final pulumi.Input<String> encryptedClientSecret,

  /// Comma-separated list of key-value pairs.
  required final pulumi.Input<String> extraParams,

  /// Prefix to prepend to group name.
  required final pulumi.Input<String> groupPrefix,

  /// Claim in OIDC ID token that holds group information.
  required final pulumi.Input<String> groupsClaim,

  /// URI for the OIDC provider. This should point to the level below .well-known/openid-configuration.
  required final pulumi.Input<String> issuerUri,

  /// Registered redirect uri to redirect users going through OAuth flow using kubectl plugin.
  required final pulumi.Input<String> kubectlRedirectUri,

  /// Comma-separated list of identifiers.
  required final pulumi.Input<String> scopes,

  /// Claim in OIDC ID token that holds username.
  required final pulumi.Input<String> userClaim,

  /// Prefix to prepend to user name.
  required final pulumi.Input<String> userPrefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateAuthorityData': certificateAuthorityData,
      'clientId': clientId,
      'clientSecret': clientSecret,
      'deployCloudConsoleProxy': deployCloudConsoleProxy,
      'enableAccessToken': enableAccessToken,
      'encryptedClientSecret': encryptedClientSecret,
      'extraParams': extraParams,
      'groupPrefix': groupPrefix,
      'groupsClaim': groupsClaim,
      'issuerUri': issuerUri,
      'kubectlRedirectUri': kubectlRedirectUri,
      'scopes': scopes,
      'userClaim': userClaim,
      'userPrefix': userPrefix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateAuthorityData: pulumi.decodeInput(
        map['certificateAuthorityData'],
        pulumi.decodeString,
      ),
      clientId: pulumi.decodeInput(map['clientId'], pulumi.decodeString),
      clientSecret: pulumi.decodeInput(
        map['clientSecret'],
        pulumi.decodeString,
      ),
      deployCloudConsoleProxy: pulumi.decodeInput(
        map['deployCloudConsoleProxy'],
        pulumi.decodeBool,
      ),
      enableAccessToken: pulumi.decodeInput(
        map['enableAccessToken'],
        pulumi.decodeBool,
      ),
      encryptedClientSecret: pulumi.decodeInput(
        map['encryptedClientSecret'],
        pulumi.decodeString,
      ),
      extraParams: pulumi.decodeInput(map['extraParams'], pulumi.decodeString),
      groupPrefix: pulumi.decodeInput(map['groupPrefix'], pulumi.decodeString),
      groupsClaim: pulumi.decodeInput(map['groupsClaim'], pulumi.decodeString),
      issuerUri: pulumi.decodeInput(map['issuerUri'], pulumi.decodeString),
      kubectlRedirectUri: pulumi.decodeInput(
        map['kubectlRedirectUri'],
        pulumi.decodeString,
      ),
      scopes: pulumi.decodeInput(map['scopes'], pulumi.decodeString),
      userClaim: pulumi.decodeInput(map['userClaim'], pulumi.decodeString),
      userPrefix: pulumi.decodeInput(map['userPrefix'], pulumi.decodeString),
    );
  }
}
