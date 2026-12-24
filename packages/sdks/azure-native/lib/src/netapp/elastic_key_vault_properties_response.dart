// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties of key vault.
class const ElasticKeyVaultPropertiesResponse({
  /// The name of KeyVault key.
  final pulumi.Input<String?>? keyName,

  /// The resource ID of KeyVault.
  final pulumi.Input<String?>? keyVaultResourceId,

  /// The Uri of KeyVault.
  final pulumi.Input<String?>? keyVaultUri,

  /// Status of the KeyVault connection.
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyName': ?keyName,
      'keyVaultResourceId': ?keyVaultResourceId,
      'keyVaultUri': ?keyVaultUri,
      'status': status,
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
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}
