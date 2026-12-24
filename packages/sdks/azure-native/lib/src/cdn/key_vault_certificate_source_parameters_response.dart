// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes the parameters for using a user's KeyVault certificate for securing custom domain.
class const KeyVaultCertificateSourceParametersResponse({
  /// Describes the action that shall be taken when the certificate is removed from Key Vault.
  required final pulumi.Input<String> deleteRule,

  /// Resource group of the user's Key Vault containing the SSL certificate
  required final pulumi.Input<String> resourceGroupName,

  /// The name of Key Vault Secret (representing the full certificate PFX) in Key Vault.
  required final pulumi.Input<String> secretName,

  /// The version(GUID) of Key Vault Secret in Key Vault.
  final pulumi.Input<String?>? secretVersion,

  /// Subscription Id of the user's Key Vault containing the SSL certificate
  required final pulumi.Input<String> subscriptionId,

  /// Expected value is 'KeyVaultCertificateSourceParameters'.
  required final pulumi.Input<String> typeName,

  /// Describes the action that shall be taken when the certificate is updated in Key Vault.
  required final pulumi.Input<String> updateRule,

  /// The name of the user's Key Vault containing the SSL certificate
  required final pulumi.Input<String> vaultName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deleteRule': deleteRule,
      'resourceGroupName': resourceGroupName,
      'secretName': secretName,
      'secretVersion': ?secretVersion,
      'subscriptionId': subscriptionId,
      'typeName': typeName,
      'updateRule': updateRule,
      'vaultName': vaultName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deleteRule: pulumi.decodeInput(map['deleteRule'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      secretName: pulumi.decodeInput(map['secretName'], pulumi.decodeString),
      secretVersion: pulumi.decodeOptionalInput(
        map['secretVersion'],
        pulumi.decodeString,
      ),
      subscriptionId: pulumi.decodeInput(
        map['subscriptionId'],
        pulumi.decodeString,
      ),
      typeName: pulumi.decodeInput(map['typeName'], pulumi.decodeString),
      updateRule: pulumi.decodeInput(map['updateRule'], pulumi.decodeString),
      vaultName: pulumi.decodeInput(map['vaultName'], pulumi.decodeString),
    );
  }
}
