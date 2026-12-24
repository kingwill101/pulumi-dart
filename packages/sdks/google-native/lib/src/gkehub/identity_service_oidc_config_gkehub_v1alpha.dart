// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration for OIDC Auth flow.
class const IdentityServiceOidcConfigGkehubV1alpha({
  /// PEM-encoded CA for OIDC provider.
  final pulumi.Input<String?>? certificateAuthorityData,

  /// ID for OIDC client application.
  final pulumi.Input<String?>? clientId,

  /// Input only. Unencrypted OIDC client secret will be passed to the GKE Hub CLH.
  final pulumi.Input<String?>? clientSecret,

  /// Flag to denote if reverse proxy is used to connect to auth provider. This flag should be set to true when provider is not reachable by Google Cloud Console.
  final pulumi.Input<bool?>? deployCloudConsoleProxy,

  /// Enable access token.
  final pulumi.Input<bool?>? enableAccessToken,

  /// Comma-separated list of key-value pairs.
  final pulumi.Input<String?>? extraParams,

  /// Prefix to prepend to group name.
  final pulumi.Input<String?>? groupPrefix,

  /// Claim in OIDC ID token that holds group information.
  final pulumi.Input<String?>? groupsClaim,

  /// URI for the OIDC provider. This should point to the level below .well-known/openid-configuration.
  final pulumi.Input<String?>? issuerUri,

  /// Registered redirect uri to redirect users going through OAuth flow using kubectl plugin.
  final pulumi.Input<String?>? kubectlRedirectUri,

  /// Comma-separated list of identifiers.
  final pulumi.Input<String?>? scopes,

  /// Claim in OIDC ID token that holds username.
  final pulumi.Input<String?>? userClaim,

  /// Prefix to prepend to user name.
  final pulumi.Input<String?>? userPrefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateAuthorityData': ?certificateAuthorityData,
      'clientId': ?clientId,
      'clientSecret': ?clientSecret,
      'deployCloudConsoleProxy': ?deployCloudConsoleProxy,
      'enableAccessToken': ?enableAccessToken,
      'extraParams': ?extraParams,
      'groupPrefix': ?groupPrefix,
      'groupsClaim': ?groupsClaim,
      'issuerUri': ?issuerUri,
      'kubectlRedirectUri': ?kubectlRedirectUri,
      'scopes': ?scopes,
      'userClaim': ?userClaim,
      'userPrefix': ?userPrefix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateAuthorityData: pulumi.decodeOptionalInput(
        map['certificateAuthorityData'],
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
      deployCloudConsoleProxy: pulumi.decodeOptionalInput(
        map['deployCloudConsoleProxy'],
        pulumi.decodeBool,
      ),
      enableAccessToken: pulumi.decodeOptionalInput(
        map['enableAccessToken'],
        pulumi.decodeBool,
      ),
      extraParams: pulumi.decodeOptionalInput(
        map['extraParams'],
        pulumi.decodeString,
      ),
      groupPrefix: pulumi.decodeOptionalInput(
        map['groupPrefix'],
        pulumi.decodeString,
      ),
      groupsClaim: pulumi.decodeOptionalInput(
        map['groupsClaim'],
        pulumi.decodeString,
      ),
      issuerUri: pulumi.decodeOptionalInput(
        map['issuerUri'],
        pulumi.decodeString,
      ),
      kubectlRedirectUri: pulumi.decodeOptionalInput(
        map['kubectlRedirectUri'],
        pulumi.decodeString,
      ),
      scopes: pulumi.decodeOptionalInput(map['scopes'], pulumi.decodeString),
      userClaim: pulumi.decodeOptionalInput(
        map['userClaim'],
        pulumi.decodeString,
      ),
      userPrefix: pulumi.decodeOptionalInput(
        map['userPrefix'],
        pulumi.decodeString,
      ),
    );
  }
}
