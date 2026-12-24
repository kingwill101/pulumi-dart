// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties of key vault.
class const ElasticKeyVaultProperties({
  /// The name of KeyVault key.
  final pulumi.Input<String?>? keyName,

  /// The resource ID of KeyVault.
  final pulumi.Input<String?>? keyVaultResourceId,

  /// The Uri of KeyVault.
  final pulumi.Input<String?>? keyVaultUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyName': ?keyName,
      'keyVaultResourceId': ?keyVaultResourceId,
      'keyVaultUri': ?keyVaultUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyName: pulumi.decodeOptionalInput(map['keyName'], pulumi.decodeString),
      keyVaultResourceId: pulumi.decodeOptionalInput(
        map['keyVaultResourceId'],
        pulumi.decodeString,
      ),
      keyVaultUri: pulumi.decodeOptionalInput(
        map['keyVaultUri'],
        pulumi.decodeString,
      ),
    );
  }
}
