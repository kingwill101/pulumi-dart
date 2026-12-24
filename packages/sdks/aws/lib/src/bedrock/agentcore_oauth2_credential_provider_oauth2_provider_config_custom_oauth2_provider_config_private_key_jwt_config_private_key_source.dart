// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_oauth2_credential_provider_oauth2_provider_config_custom_oauth2_provider_config_private_key_jwt_config_private_key_source_kms_key_source.dart';

class const AgentcoreOauth2CredentialProviderOauth2ProviderConfigCustomOauth2ProviderConfigPrivateKeyJwtConfigPrivateKeySource({
  /// AWS KMS key source configuration for the signing key. See `kmsKeySource` Block below.
  final pulumi.Input<
    AgentcoreOauth2CredentialProviderOauth2ProviderConfigCustomOauth2ProviderConfigPrivateKeyJwtConfigPrivateKeySourceKmsKeySource?
  >?
  kmsKeySource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kmsKeySource':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreOauth2CredentialProviderOauth2ProviderConfigCustomOauth2ProviderConfigPrivateKeyJwtConfigPrivateKeySourceKmsKeySource,
            Map<String, dynamic>
          >(kmsKeySource, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kmsKeySource: pulumi.decodeOptionalObjectInput(
        map['kmsKeySource'],
        AgentcoreOauth2CredentialProviderOauth2ProviderConfigCustomOauth2ProviderConfigPrivateKeyJwtConfigPrivateKeySourceKmsKeySource
            .fromMap,
      ),
    );
  }
}
