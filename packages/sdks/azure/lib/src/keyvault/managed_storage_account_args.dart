// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_keyvault_managed_storage_account_managed_storage_account_args_doc}
/// The set of arguments for ManagedStorageAccount.
/// {@endtemplate}
/// {@macro pulumi_keyvault_managed_storage_account_managed_storage_account_args_doc}
class const ManagedStorageAccountArgs({
  /// The ID of the Key Vault where the Managed Storage Account should be created. Changing this forces a new resource to be created.
  required final pulumi.Input<String> keyVaultId,

  /// The name which should be used for this Key Vault Managed Storage Account. Changing this forces a new Key Vault Managed Storage Account to be created.
  final pulumi.Input<String?>? name,

  /// Should Storage Account access key be regenerated periodically?
  ///
  /// &gt; **Note:** Azure Key Vault application needs to have access to Storage Account for auto regeneration to work. Example can be found above.
  final pulumi.Input<bool?>? regenerateKeyAutomatically,

  /// How often Storage Account access key should be regenerated. Value needs to be in [ISO 8601 duration format](https://en.wikipedia.org/wiki/ISO_8601#Durations).
  final pulumi.Input<String?>? regenerationPeriod,

  /// The ID of the Storage Account.
  required final pulumi.Input<String> storageAccountId,

  /// Which Storage Account access key that is managed by Key Vault. Possible values are `key1` and `key2`.
  required final pulumi.Input<String> storageAccountKey,

  /// A mapping of tags which should be assigned to the Key Vault Managed Storage Account. Changing this forces a new resource to be created.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyVaultId': keyVaultId,
      'name': ?name,
      'regenerateKeyAutomatically': ?regenerateKeyAutomatically,
      'regenerationPeriod': ?regenerationPeriod,
      'storageAccountId': storageAccountId,
      'storageAccountKey': storageAccountKey,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyVaultId: pulumi.decodeInput(map['keyVaultId'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      regenerateKeyAutomatically: pulumi.decodeOptionalInput(
        map['regenerateKeyAutomatically'],
        pulumi.decodeBool,
      ),
      regenerationPeriod: pulumi.decodeOptionalInput(
        map['regenerationPeriod'],
        pulumi.decodeString,
      ),
      storageAccountId: pulumi.decodeInput(
        map['storageAccountId'],
        pulumi.decodeString,
      ),
      storageAccountKey: pulumi.decodeInput(
        map['storageAccountKey'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
