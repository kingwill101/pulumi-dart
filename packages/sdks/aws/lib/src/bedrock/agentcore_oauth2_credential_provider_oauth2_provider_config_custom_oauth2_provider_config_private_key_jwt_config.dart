// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_oauth2_credential_provider_oauth2_provider_config_custom_oauth2_provider_config_private_key_jwt_config_private_key_source.dart';

class const AgentcoreOauth2CredentialProviderOauth2ProviderConfigCustomOauth2ProviderConfigPrivateKeyJwtConfig({
  /// Key-value map of additional claims to include in the JWT header.
  final pulumi.Input<Map<String, String>?>? additionalHeaderClaims,

  /// Key-value map of additional claims to include in the JWT payload.
  final pulumi.Input<Map<String, String>?>? additionalPayloadClaims,

  /// Source of the private key used to sign the JWT. See `privateKeySource` Block below.
  final pulumi.Input<
    AgentcoreOauth2CredentialProviderOauth2ProviderConfigCustomOauth2ProviderConfigPrivateKeyJwtConfigPrivateKeySource?
  >?
  privateKeySource,

  /// Algorithm used to sign the JWT.
  final pulumi.Input<String?>? signingAlgorithm,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalHeaderClaims': ?additionalHeaderClaims,
      'additionalPayloadClaims': ?additionalPayloadClaims,
      'privateKeySource':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreOauth2CredentialProviderOauth2ProviderConfigCustomOauth2ProviderConfigPrivateKeyJwtConfigPrivateKeySource,
            Map<String, dynamic>
          >(privateKeySource, (value) => value.toMap()),
      'signingAlgorithm': ?signingAlgorithm,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalHeaderClaims: pulumi.decodeOptionalInput(
        map['additionalHeaderClaims'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      additionalPayloadClaims: pulumi.decodeOptionalInput(
        map['additionalPayloadClaims'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      privateKeySource: pulumi.decodeOptionalObjectInput(
        map['privateKeySource'],
        AgentcoreOauth2CredentialProviderOauth2ProviderConfigCustomOauth2ProviderConfigPrivateKeyJwtConfigPrivateKeySource
            .fromMap,
      ),
      signingAlgorithm: pulumi.decodeOptionalInput(
        map['signingAlgorithm'],
        pulumi.decodeString,
      ),
    );
  }
}
