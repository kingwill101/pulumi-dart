// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_workspacesweb_identity_provider_identity_provider_args_doc}
/// The set of arguments for IdentityProvider.
/// {@endtemplate}
/// {@macro pulumi_workspacesweb_identity_provider_identity_provider_args_doc}
class const IdentityProviderArgs({
  /// Identity provider details. The keys depend on `identityProviderType`: `Google` and `LoginWithAmazon` use `clientId`, `clientSecret`, and `authorizeScopes`. `Facebook` uses `clientId`, `clientSecret`, `authorizeScopes`, and `apiVersion`. `SignInWithApple` uses `clientId`, `teamId`, `keyId`, `privateKey`, and `authorizeScopes`. `OIDC` uses `clientId`, `clientSecret`, `attributesRequestMethod`, `oidcIssuer`, and `authorizeScopes`, plus `authorizeUrl`, `tokenUrl`, `attributesUrl`, and `jwksUri` if they aren't available from the discovery URL in `oidcIssuer`. `SAML` uses `MetadataFile` or `MetadataURL`, and optionally `IDPSignout` (boolean), `IDPInit` (boolean), `RequestSigningAlgorithm` (string, only `rsa-sha256`), and `EncryptedResponses` (boolean).
  required final pulumi.Input<Map<String, String>> identityProviderDetails,

  /// Identity provider name.
  required final pulumi.Input<String> identityProviderName,

  /// Identity provider type. Valid values: `SAML`, `Facebook`, `Google`, `LoginWithAmazon`, `SignInWithApple`, `OIDC`.
  required final pulumi.Input<String> identityProviderType,

  /// ARN of the web portal. Forces replacement if changed.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> portalArn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identityProviderDetails': identityProviderDetails,
      'identityProviderName': identityProviderName,
      'identityProviderType': identityProviderType,
      'portalArn': portalArn,
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identityProviderDetails: pulumi.decodeInput(
        map['identityProviderDetails'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      identityProviderName: pulumi.decodeInput(
        map['identityProviderName'],
        pulumi.decodeString,
      ),
      identityProviderType: pulumi.decodeInput(
        map['identityProviderType'],
        pulumi.decodeString,
      ),
      portalArn: pulumi.decodeInput(map['portalArn'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
