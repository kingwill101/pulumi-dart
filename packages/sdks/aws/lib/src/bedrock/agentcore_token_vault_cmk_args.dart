// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_token_vault_cmk_kms_configuration.dart';

/// {@template pulumi_bedrock_agentcore_token_vault_cmk_agentcore_token_vault_cmk_args_doc}
/// The set of arguments for AgentcoreTokenVaultCmk.
/// {@endtemplate}
/// {@macro pulumi_bedrock_agentcore_token_vault_cmk_agentcore_token_vault_cmk_args_doc}
class const AgentcoreTokenVaultCmkArgs({
  /// KMS configuration for the token vault. See `kmsConfiguration` below.
  required final pulumi.Input<AgentcoreTokenVaultCmkKmsConfiguration>
  kmsConfiguration,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Token vault ID. Defaults to `default`.
  final pulumi.Input<String?>? tokenVaultId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kmsConfiguration':
          pulumi.Input.mapInputValue<
            AgentcoreTokenVaultCmkKmsConfiguration,
            Map<String, dynamic>
          >(kmsConfiguration, (value) => value.toMap()),
      'region': ?region,
      'tokenVaultId': ?tokenVaultId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kmsConfiguration: pulumi.decodeObjectInput(
        map['kmsConfiguration'],
        AgentcoreTokenVaultCmkKmsConfiguration.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tokenVaultId: pulumi.decodeOptionalInput(
        map['tokenVaultId'],
        pulumi.decodeString,
      ),
    );
  }
}
