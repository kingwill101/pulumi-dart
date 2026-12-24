// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetVolumeGroupEncryption({
  /// The timestamp of the expiration time for the current version of the Customer Managed Key.
  required final pulumi.Input<String> currentVersionedKeyExpirationTimestamp,

  /// The ID of the current versioned Key Vault Key in use.
  required final pulumi.Input<String> currentVersionedKeyId,

  /// The Key Vault Key URI for Customer Managed Key encryption, which can be either a full URI or a versionless URI.
  required final pulumi.Input<String> keyVaultKeyId,

  /// The timestamp of the last rotation of the Key Vault Key.
  required final pulumi.Input<String> lastKeyRotationTimestamp,

  /// The ID of the User Assigned Identity used by this Elastic SAN Volume Group.
  required final pulumi.Input<String> userAssignedIdentityId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'currentVersionedKeyExpirationTimestamp':
          currentVersionedKeyExpirationTimestamp,
      'currentVersionedKeyId': currentVersionedKeyId,
      'keyVaultKeyId': keyVaultKeyId,
      'lastKeyRotationTimestamp': lastKeyRotationTimestamp,
      'userAssignedIdentityId': userAssignedIdentityId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      currentVersionedKeyExpirationTimestamp: pulumi.decodeInput(
        map['currentVersionedKeyExpirationTimestamp'],
        pulumi.decodeString,
      ),
      currentVersionedKeyId: pulumi.decodeInput(
        map['currentVersionedKeyId'],
        pulumi.decodeString,
      ),
      keyVaultKeyId: pulumi.decodeInput(
        map['keyVaultKeyId'],
        pulumi.decodeString,
      ),
      lastKeyRotationTimestamp: pulumi.decodeInput(
        map['lastKeyRotationTimestamp'],
        pulumi.decodeString,
      ),
      userAssignedIdentityId: pulumi.decodeInput(
        map['userAssignedIdentityId'],
        pulumi.decodeString,
      ),
    );
  }
}
