// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties of the key vault.
class const KeyVaultPropertiesResponse({
  /// Name of Key Vault key.
  required final pulumi.Input<String> keyName,

  /// Uri of the key vault.
  required final pulumi.Input<String> keyVaultUri,

  /// Version of Key Vault key.
  required final pulumi.Input<String> keyVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyName': keyName,
      'keyVaultUri': keyVaultUri,
      'keyVersion': keyVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyName: pulumi.decodeInput(map['keyName'], pulumi.decodeString),
      keyVaultUri: pulumi.decodeInput(map['keyVaultUri'], pulumi.decodeString),
      keyVersion: pulumi.decodeInput(map['keyVersion'], pulumi.decodeString),
    );
  }
}
