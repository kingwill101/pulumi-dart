// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering IdentityProvider resources.
class IdentityProviderState {
  /// ARN of the identity provider.
  final pulumi.Input<String?>? identityProviderArn;
  /// Identity provider details. The keys depend on `identityProviderType`: `Google` and `LoginWithAmazon` use `clientId`, `clientSecret`, and `authorizeScopes`. `Facebook` uses `clientId`, `clientSecret`, `authorizeScopes`, and `apiVersion`. `SignInWithApple` uses `clientId`, `teamId`, `keyId`, `privateKey`, and `authorizeScopes`. `OIDC` uses `clientId`, `clientSecret`, `attributesRequestMethod`, `oidcIssuer`, and `authorizeScopes`, plus `authorizeUrl`, `tokenUrl`, `attributesUrl`, and `jwksUri` if they aren't available from the discovery URL in `oidcIssuer`. `SAML` uses `MetadataFile` or `MetadataURL`, and optionally `IDPSignout` (boolean), `IDPInit` (boolean), `RequestSigningAlgorithm` (string, only `rsa-sha256`), and `EncryptedResponses` (boolean).
  final pulumi.Input<Map<String, String>?>? identityProviderDetails;
  /// Identity provider name.
  final pulumi.Input<String?>? identityProviderName;
  /// Identity provider type. Valid values: `SAML`, `Facebook`, `Google`, `LoginWithAmazon`, `SignInWithApple`, `OIDC`.
  final pulumi.Input<String?>? identityProviderType;
  /// ARN of the web portal. Forces replacement if changed.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? portalArn;
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region;
  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags;
  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll;

  /// Creates a new [IdentityProviderState].
  /// [identityProviderArn] ARN of the identity provider.
  /// [identityProviderDetails] Identity provider details. The keys depend on `identityProviderType`: `Google` and `LoginWithAmazon` use `clientId`, `clientSecret`, and `authorizeScopes`. `Facebook` uses `clientId`, `clientSecret`, `authorizeScopes`, and `apiVersion`. `SignInWithApple` uses `clientId`, `teamId`, `keyId`, `privateKey`, and `authorizeScopes`. `OIDC` uses `clientId`, `clientSecret`, `attributesRequestMethod`, `oidcIssuer`, and `authorizeScopes`, plus `authorizeUrl`, `tokenUrl`, `attributesUrl`, and `jwksUri` if they aren't available from the discovery URL in `oidcIssuer`. `SAML` uses `MetadataFile` or `MetadataURL`, and optionally `IDPSignout` (boolean), `IDPInit` (boolean), `RequestSigningAlgorithm` (string, only `rsa-sha256`), and `EncryptedResponses` (boolean).
  /// [identityProviderName] Identity provider name.
  /// [identityProviderType] Identity provider type. Valid values: `SAML`, `Facebook`, `Google`, `LoginWithAmazon`, `SignInWithApple`, `OIDC`.
  /// [portalArn] ARN of the web portal. Forces replacement if changed.
  /// [region] Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  /// [tags] Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  /// [tagsAll] Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  const IdentityProviderState({
    this.identityProviderArn,
    this.identityProviderDetails,
    this.identityProviderName,
    this.identityProviderType,
    this.portalArn,
    this.region,
    this.tags,
    this.tagsAll,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identityProviderArn': ?identityProviderArn,
      'identityProviderDetails': ?identityProviderDetails,
      'identityProviderName': ?identityProviderName,
      'identityProviderType': ?identityProviderType,
      'portalArn': ?portalArn,
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory IdentityProviderState.fromMap(Map<String, dynamic> map) {
    return IdentityProviderState(
      identityProviderArn: (() { final guardedValue = map['identityProviderArn']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      identityProviderDetails: (() { final guardedValue = map['identityProviderDetails']; if (guardedValue == null) return null; return pulumi.Input.fromValue((guardedValue as Map).cast<String, String>()); })(),
      identityProviderName: (() { final guardedValue = map['identityProviderName']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      identityProviderType: (() { final guardedValue = map['identityProviderType']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      portalArn: (() { final guardedValue = map['portalArn']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      region: (() { final guardedValue = map['region']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      tags: (() { final guardedValue = map['tags']; if (guardedValue == null) return null; return pulumi.Input.fromValue((guardedValue as Map).cast<String, String>()); })(),
      tagsAll: (() { final guardedValue = map['tagsAll']; if (guardedValue == null) return null; return pulumi.Input.fromValue((guardedValue as Map).cast<String, String>()); })(),
    );
  }
}
