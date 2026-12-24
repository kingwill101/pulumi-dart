// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FlexibleServerCustomerManagedKey({
  /// The versioned/versionless ID of the geo backup Key Vault Key.
  ///
  /// &gt; **Note:** The key vault in which this key exists must be in the same region as the geo-redundant backup.
  final pulumi.Input<String?>? geoBackupKeyVaultKeyId,

  /// The geo backup user managed identity id for a Customer Managed Key. Must be added to `identity.identity_ids`.
  ///
  /// &gt; **Note:** This managed identity cannot be the same as `primaryUserAssignedIdentityId`, additionally this identity must be created in the same region as the geo-redundant backup.
  ///
  /// &gt; **Note:** `primaryUserAssignedIdentityId` or `geoBackupUserAssignedIdentityId` is required when `type` is set to `UserAssigned`.
  final pulumi.Input<String?>? geoBackupUserAssignedIdentityId,

  /// The versioned/versionless ID of the Key Vault Key.
  required final pulumi.Input<String> keyVaultKeyId,

  /// Specifies the primary user managed identity id for a Customer Managed Key. Must be added to `identity.identity_ids`.
  final pulumi.Input<String?>? primaryUserAssignedIdentityId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'geoBackupKeyVaultKeyId': ?geoBackupKeyVaultKeyId,
      'geoBackupUserAssignedIdentityId': ?geoBackupUserAssignedIdentityId,
      'keyVaultKeyId': keyVaultKeyId,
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
      keyVaultKeyId: pulumi.decodeInput(
        map['keyVaultKeyId'],
        pulumi.decodeString,
      ),
      primaryUserAssignedIdentityId: pulumi.decodeOptionalInput(
        map['primaryUserAssignedIdentityId'],
        pulumi.decodeString,
      ),
    );
  }
}
