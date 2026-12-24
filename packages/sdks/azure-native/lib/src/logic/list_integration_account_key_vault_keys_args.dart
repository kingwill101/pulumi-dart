// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'key_vault_reference.dart';

/// {@template pulumi_logic_list_integration_account_key_vault_keys_args_doc}
/// Arguments for listIntegrationAccountKeyVaultKeys.
/// {@endtemplate}
/// {@macro pulumi_logic_list_integration_account_key_vault_keys_args_doc}
class const ListIntegrationAccountKeyVaultKeysArgs({
  /// The integration account name.
  required final pulumi.Input<String> integrationAccountName,

  /// The key vault reference.
  required final pulumi.Input<KeyVaultReference> keyVault,

  /// The resource group name.
  required final pulumi.Input<String> resourceGroupName,

  /// The skip token.
  final pulumi.Input<String?>? skipToken,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'integrationAccountName': integrationAccountName,
      'keyVault':
          pulumi.Input.mapInputValue<KeyVaultReference, Map<String, dynamic>>(
            keyVault,
            (value) => value.toMap(),
          ),
      'resourceGroupName': resourceGroupName,
      'skipToken': ?skipToken,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      integrationAccountName: pulumi.decodeInput(
        map['integrationAccountName'],
        pulumi.decodeString,
      ),
      keyVault: pulumi.decodeObjectInput(
        map['keyVault'],
        KeyVaultReference.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      skipToken: pulumi.decodeOptionalInput(
        map['skipToken'],
        pulumi.decodeString,
      ),
    );
  }
}
