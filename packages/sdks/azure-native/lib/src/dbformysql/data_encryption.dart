// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_encryption_type.dart';

/// The date encryption for cmk.
class const DataEncryption({
  /// Geo backup key uri as key vault can't cross region, need cmk in same region as geo backup
  final pulumi.Input<String?>? geoBackupKeyURI,

  /// Geo backup user identity resource id as identity can't cross region, need identity in same region as geo backup
  final pulumi.Input<String?>? geoBackupUserAssignedIdentityId,

  /// Primary key uri
  final pulumi.Input<String?>? primaryKeyURI,

  /// Primary user identity resource id
  final pulumi.Input<String?>? primaryUserAssignedIdentityId,

  /// The key type, AzureKeyVault for enable cmk, SystemManaged for disable cmk.
  final pulumi.Input<DataEncryptionType?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'geoBackupKeyURI': ?geoBackupKeyURI,
      'geoBackupUserAssignedIdentityId': ?geoBackupUserAssignedIdentityId,
      'primaryKeyURI': ?primaryKeyURI,
      'primaryUserAssignedIdentityId': ?primaryUserAssignedIdentityId,
      'type': ?pulumi.Input.mapOptionalInputValue<DataEncryptionType, String>(
        type,
        (value) => value.wireValue,
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      geoBackupKeyURI: pulumi.decodeOptionalInput(
        map['geoBackupKeyURI'],
        pulumi.decodeString,
      ),
      geoBackupUserAssignedIdentityId: pulumi.decodeOptionalInput(
        map['geoBackupUserAssignedIdentityId'],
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
      type: pulumi.decodeEnumOptionalInput(
        map['type'],
        DataEncryptionType.fromValue,
      ),
    );
  }
}
