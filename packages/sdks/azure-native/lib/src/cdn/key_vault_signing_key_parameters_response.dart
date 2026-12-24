// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes the parameters for using a user's KeyVault for URL Signing Key.
class const KeyVaultSigningKeyParametersResponse({
  /// Resource group of the user's Key Vault containing the secret
  required final pulumi.Input<String> resourceGroupName,

  /// The name of secret in Key Vault.
  required final pulumi.Input<String> secretName,

  /// The version(GUID) of secret in Key Vault.
  required final pulumi.Input<String> secretVersion,

  /// Subscription Id of the user's Key Vault containing the secret
  required final pulumi.Input<String> subscriptionId,
  required final pulumi.Input<String> typeName,

  /// The name of the user's Key Vault containing the secret
  required final pulumi.Input<String> vaultName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'secretName': secretName,
      'secretVersion': secretVersion,
      'subscriptionId': subscriptionId,
      'typeName': typeName,
      'vaultName': vaultName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      secretName: pulumi.decodeInput(map['secretName'], pulumi.decodeString),
      secretVersion: pulumi.decodeInput(
        map['secretVersion'],
        pulumi.decodeString,
      ),
      subscriptionId: pulumi.decodeInput(
        map['subscriptionId'],
        pulumi.decodeString,
      ),
      typeName: pulumi.decodeInput(map['typeName'], pulumi.decodeString),
      vaultName: pulumi.decodeInput(map['vaultName'], pulumi.decodeString),
    );
  }
}
