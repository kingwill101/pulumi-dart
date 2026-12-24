// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties of key vault.
class const KeyVaultProperties({
  /// The name of KeyVault key.
  final pulumi.Input<String?>? keyName,

  /// The Uri of KeyVault.
  final pulumi.Input<String?>? keyVaultUri,

  /// The version of KeyVault key.
  final pulumi.Input<String?>? keyVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyName': ?keyName,
      'keyVaultUri': ?keyVaultUri,
      'keyVersion': ?keyVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyName: pulumi.decodeOptionalInput(map['keyName'], pulumi.decodeString),
      keyVaultUri: pulumi.decodeOptionalInput(
        map['keyVaultUri'],
        pulumi.decodeString,
      ),
      keyVersion: pulumi.decodeOptionalInput(
        map['keyVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
