// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties of key vault.
class const KeyVaultProperties({
  /// The name of KeyVault key.
  required final pulumi.Input<String> keyName,

  /// The resource ID of KeyVault.
  final pulumi.Input<String?>? keyVaultResourceId,

  /// The Uri of KeyVault.
  required final pulumi.Input<String> keyVaultUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyName': keyName,
      'keyVaultResourceId': ?keyVaultResourceId,
      'keyVaultUri': keyVaultUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyName: pulumi.decodeInput(map['keyName'], pulumi.decodeString),
      keyVaultResourceId: pulumi.decodeOptionalInput(
        map['keyVaultResourceId'],
        pulumi.decodeString,
      ),
      keyVaultUri: pulumi.decodeInput(map['keyVaultUri'], pulumi.decodeString),
    );
  }
}
