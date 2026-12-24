// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Data encryption properties of a server.
class const DataEncryptionResponse({
  /// Status of key used by a server configured with data encryption based on customer managed key, to encrypt the geographically redundant storage associated to the server when it is configured to support geographically redundant backups.
  required final pulumi.Input<String> geoBackupEncryptionKeyStatus,

  /// Identifier of the user assigned managed identity used to access the key in Azure Key Vault for data encryption of the geographically redundant storage associated to a server that is configured to support geographically redundant backups.
  final pulumi.Input<String?>? geoBackupKeyURI,

  /// Identifier of the user assigned managed identity used to access the key in Azure Key Vault for data encryption of the geographically redundant storage associated to a server that is configured to support geographically redundant backups.
  final pulumi.Input<String?>? geoBackupUserAssignedIdentityId,

  /// Status of key used by a server configured with data encryption based on customer managed key, to encrypt the primary storage associated to the server.
  required final pulumi.Input<String> primaryEncryptionKeyStatus,

  /// URI of the key in Azure Key Vault used for data encryption of the primary storage associated to a server.
  final pulumi.Input<String?>? primaryKeyURI,

  /// Identifier of the user assigned managed identity used to access the key in Azure Key Vault for data encryption of the primary storage associated to a server.
  final pulumi.Input<String?>? primaryUserAssignedIdentityId,

  /// Data encryption type used by a server.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'geoBackupEncryptionKeyStatus': geoBackupEncryptionKeyStatus,
      'geoBackupKeyURI': ?geoBackupKeyURI,
      'geoBackupUserAssignedIdentityId': ?geoBackupUserAssignedIdentityId,
      'primaryEncryptionKeyStatus': primaryEncryptionKeyStatus,
      'primaryKeyURI': ?primaryKeyURI,
      'primaryUserAssignedIdentityId': ?primaryUserAssignedIdentityId,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      geoBackupEncryptionKeyStatus: pulumi.decodeInput(
        map['geoBackupEncryptionKeyStatus'],
        pulumi.decodeString,
      ),
      geoBackupKeyURI: pulumi.decodeOptionalInput(
        map['geoBackupKeyURI'],
        pulumi.decodeString,
      ),
      geoBackupUserAssignedIdentityId: pulumi.decodeOptionalInput(
        map['geoBackupUserAssignedIdentityId'],
        pulumi.decodeString,
      ),
      primaryEncryptionKeyStatus: pulumi.decodeInput(
        map['primaryEncryptionKeyStatus'],
        pulumi.decodeString,
      ),
      primaryKeyURI: pulumi.decodeOptionalInput(
        map['primaryKeyURI'],
        pulumi.decodeString,
      ),
      primaryUserAssignedIdentityId: pulumi.decodeOptionalInput(
        map['primaryUserAssignedIdentityId'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
