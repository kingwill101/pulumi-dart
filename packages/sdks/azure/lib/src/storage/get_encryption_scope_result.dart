// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getEncryptionScope.
class const GetEncryptionScopeResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The ID of the Key Vault Key.
  final String? keyVaultKeyId,
  final String? name,

  /// The source of the Storage Encryption Scope.
  final String? source,
  final String? storageAccountId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'keyVaultKeyId': ?keyVaultKeyId,
      'name': ?name,
      'source': ?source,
      'storageAccountId': ?storageAccountId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      keyVaultKeyId: pulumi.decodeOptional(
        map['keyVaultKeyId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      source: pulumi.decodeOptional(map['source'], pulumi.decodeString),
      storageAccountId: pulumi.decodeOptional(
        map['storageAccountId'],
        pulumi.decodeString,
      ),
    );
  }
}
