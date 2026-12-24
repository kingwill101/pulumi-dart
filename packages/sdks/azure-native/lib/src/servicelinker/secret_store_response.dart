// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// An option to store secret value in secure place
class const SecretStoreResponse({
  /// The key vault id to store secret
  final pulumi.Input<String?>? keyVaultId,

  /// The key vault secret name to store secret, only valid when storing one secret
  final pulumi.Input<String?>? keyVaultSecretName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyVaultId': ?keyVaultId,
      'keyVaultSecretName': ?keyVaultSecretName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyVaultId: pulumi.decodeOptionalInput(
        map['keyVaultId'],
        pulumi.decodeString,
      ),
      keyVaultSecretName: pulumi.decodeOptionalInput(
        map['keyVaultSecretName'],
        pulumi.decodeString,
      ),
    );
  }
}
