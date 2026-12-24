// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_storage_encryption_scope_encryption_scope_args_doc}
/// The set of arguments for EncryptionScope.
/// {@endtemplate}
/// {@macro pulumi_storage_encryption_scope_encryption_scope_args_doc}
class const EncryptionScopeArgs({
  /// Is a secondary layer of encryption with Platform Managed Keys for data applied? Changing this forces a new resource to be created.
  final pulumi.Input<bool?>? infrastructureEncryptionRequired,

  /// The ID of the Key Vault Key. Required when `source` is `Microsoft.KeyVault`.
  final pulumi.Input<String?>? keyVaultKeyId,

  /// The name which should be used for this Storage Encryption Scope. Changing this forces a new Storage Encryption Scope to be created.
  final pulumi.Input<String?>? name,

  /// The source of the Storage Encryption Scope. Possible values are `Microsoft.KeyVault` and `Microsoft.Storage`.
  required final pulumi.Input<String> source,

  /// The ID of the Storage Account where this Storage Encryption Scope is created. Changing this forces a new Storage Encryption Scope to be created.
  required final pulumi.Input<String> storageAccountId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'infrastructureEncryptionRequired': ?infrastructureEncryptionRequired,
      'keyVaultKeyId': ?keyVaultKeyId,
      'name': ?name,
      'source': source,
      'storageAccountId': storageAccountId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      infrastructureEncryptionRequired: pulumi.decodeOptionalInput(
        map['infrastructureEncryptionRequired'],
        pulumi.decodeBool,
      ),
      keyVaultKeyId: pulumi.decodeOptionalInput(
        map['keyVaultKeyId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      source: pulumi.decodeInput(map['source'], pulumi.decodeString),
      storageAccountId: pulumi.decodeInput(
        map['storageAccountId'],
        pulumi.decodeString,
      ),
    );
  }
}
