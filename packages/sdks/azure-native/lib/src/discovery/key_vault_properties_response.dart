// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// For Key Vault Key references
class const KeyVaultPropertiesResponse({
  /// The Key Name in Key Vault
  required final pulumi.Input<String> keyName,

  /// The Key Vault URI
  required final pulumi.Input<String> keyVaultUri,

  /// The Key Version in Key Vault
  final pulumi.Input<String?>? keyVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyName': keyName,
      'keyVaultUri': keyVaultUri,
      'keyVersion': ?keyVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyName: pulumi.decodeInput(map['keyName'], pulumi.decodeString),
      keyVaultUri: pulumi.decodeInput(map['keyVaultUri'], pulumi.decodeString),
      keyVersion: pulumi.decodeOptionalInput(
        map['keyVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
