// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_storage_customer_managed_key_customer_managed_key_args_doc}
/// The set of arguments for CustomerManagedKey.
/// {@endtemplate}
/// {@macro pulumi_storage_customer_managed_key_customer_managed_key_args_doc}
class const CustomerManagedKeyArgs({
  /// The Client ID of the multi-tenant application to be used in conjunction with the user-assigned identity for cross-tenant customer-managed-keys server-side encryption on the storage account.
  final pulumi.Input<String?>? federatedIdentityClientId,
  final pulumi.Input<String?>? keyName,
  final pulumi.Input<String?>? keyVaultId,

  /// The ID of the Key Vault Key.
  final pulumi.Input<String?>? keyVaultKeyId,
  final pulumi.Input<String?>? keyVaultUri,
  final pulumi.Input<String?>? keyVersion,
  final pulumi.Input<String?>? managedHsmKeyId,

  /// The ID of the Storage Account. Changing this forces a new resource to be created.
  required final pulumi.Input<String> storageAccountId,

  /// The ID of a user assigned identity.
  final pulumi.Input<String?>? userAssignedIdentityId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'federatedIdentityClientId': ?federatedIdentityClientId,
      'keyName': ?keyName,
      'keyVaultId': ?keyVaultId,
      'keyVaultKeyId': ?keyVaultKeyId,
      'keyVaultUri': ?keyVaultUri,
      'keyVersion': ?keyVersion,
      'managedHsmKeyId': ?managedHsmKeyId,
      'storageAccountId': storageAccountId,
      'userAssignedIdentityId': ?userAssignedIdentityId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      federatedIdentityClientId: pulumi.decodeOptionalInput(
        map['federatedIdentityClientId'],
        pulumi.decodeString,
      ),
      keyName: pulumi.decodeOptionalInput(map['keyName'], pulumi.decodeString),
      keyVaultId: pulumi.decodeOptionalInput(
        map['keyVaultId'],
        pulumi.decodeString,
      ),
      keyVaultKeyId: pulumi.decodeOptionalInput(
        map['keyVaultKeyId'],
        pulumi.decodeString,
      ),
      keyVaultUri: pulumi.decodeOptionalInput(
        map['keyVaultUri'],
        pulumi.decodeString,
      ),
      keyVersion: pulumi.decodeOptionalInput(
        map['keyVersion'],
        pulumi.decodeString,
      ),
      managedHsmKeyId: pulumi.decodeOptionalInput(
        map['managedHsmKeyId'],
        pulumi.decodeString,
      ),
      storageAccountId: pulumi.decodeInput(
        map['storageAccountId'],
        pulumi.decodeString,
      ),
      userAssignedIdentityId: pulumi.decodeOptionalInput(
        map['userAssignedIdentityId'],
        pulumi.decodeString,
      ),
    );
  }
}
