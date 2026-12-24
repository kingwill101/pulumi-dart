// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering BackupVaultCustomerManagedKey resources.
class const BackupVaultCustomerManagedKeyState({
  /// The ID of the Backup Vault. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? dataProtectionBackupVaultId,

  /// The ID of the Key Vault Key which should be used to Encrypt the data in this Backup Vault.
  final pulumi.Input<String?>? keyVaultKeyId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataProtectionBackupVaultId': ?dataProtectionBackupVaultId,
      'keyVaultKeyId': ?keyVaultKeyId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataProtectionBackupVaultId: pulumi.decodeOptionalInput(
        map['dataProtectionBackupVaultId'],
        pulumi.decodeString,
      ),
      keyVaultKeyId: pulumi.decodeOptionalInput(
        map['keyVaultKeyId'],
        pulumi.decodeString,
      ),
    );
  }
}
