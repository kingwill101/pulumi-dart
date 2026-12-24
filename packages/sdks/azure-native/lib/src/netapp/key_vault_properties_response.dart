// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties of key vault.
class const KeyVaultPropertiesResponse({
  /// The name of KeyVault key.
  required final pulumi.Input<String> keyName,

  /// UUID v4 used to identify the Azure Key Vault configuration
  required final pulumi.Input<String> keyVaultId,

  /// The resource ID of KeyVault.
  final pulumi.Input<String?>? keyVaultResourceId,

  /// The Uri of KeyVault.
  required final pulumi.Input<String> keyVaultUri,

  /// Status of the KeyVault connection.
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyName': keyName,
      'keyVaultId': keyVaultId,
      'keyVaultResourceId': ?keyVaultResourceId,
      'keyVaultUri': keyVaultUri,
      'status': status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyName: pulumi.decodeInput(map['keyName'], pulumi.decodeString),
      keyVaultId: pulumi.decodeInput(map['keyVaultId'], pulumi.decodeString),
      keyVaultResourceId: pulumi.decodeOptionalInput(
        map['keyVaultResourceId'],
        pulumi.decodeString,
      ),
      keyVaultUri: pulumi.decodeInput(map['keyVaultUri'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}
