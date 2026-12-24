// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FlexibleServerCustomerManagedKey({
  /// The ID of the geo backup Key Vault Key. It can't cross region and need Customer Managed Key in same region as geo backup.
  final pulumi.Input<String?>? geoBackupKeyVaultKeyId,

  /// The geo backup user managed identity id for a Customer Managed Key. Should be added with `identityIds`. It can't cross region and need identity in same region as geo backup.
  ///
  /// &gt; **Note:** `primaryUserAssignedIdentityId` or `geoBackupUserAssignedIdentityId` is required when `type` is set to `UserAssigned` or `SystemAssigned, UserAssigned`.
  final pulumi.Input<String?>? geoBackupUserAssignedIdentityId,

  /// The ID of the Key Vault Key.
  final pulumi.Input<String?>? keyVaultKeyId,

  /// The ID of the Managed HSM Key.
  final pulumi.Input<String?>? managedHsmKeyId,

  /// Specifies the primary user managed identity id for a Customer Managed Key. Should be added with `identityIds`.
  final pulumi.Input<String?>? primaryUserAssignedIdentityId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'geoBackupKeyVaultKeyId': ?geoBackupKeyVaultKeyId,
      'geoBackupUserAssignedIdentityId': ?geoBackupUserAssignedIdentityId,
      'keyVaultKeyId': ?keyVaultKeyId,
      'managedHsmKeyId': ?managedHsmKeyId,
      'primaryUserAssignedIdentityId': ?primaryUserAssignedIdentityId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      geoBackupKeyVaultKeyId: pulumi.decodeOptionalInput(
        map['geoBackupKeyVaultKeyId'],
        pulumi.decodeString,
      ),
      geoBackupUserAssignedIdentityId: pulumi.decodeOptionalInput(
        map['geoBackupUserAssignedIdentityId'],
        pulumi.decodeString,
      ),
      keyVaultKeyId: pulumi.decodeOptionalInput(
        map['keyVaultKeyId'],
        pulumi.decodeString,
      ),
      managedHsmKeyId: pulumi.decodeOptionalInput(
        map['managedHsmKeyId'],
        pulumi.decodeString,
      ),
      primaryUserAssignedIdentityId: pulumi.decodeOptionalInput(
        map['primaryUserAssignedIdentityId'],
        pulumi.decodeString,
      ),
    );
  }
}
