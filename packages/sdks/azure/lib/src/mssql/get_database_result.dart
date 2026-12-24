// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_database_identity.dart';

/// Result data returned by getDatabase.
class const GetDatabaseResult({
  /// The collation of the database.
  final String? collation,

  /// The id of the elastic pool containing this database.
  final String? elasticPoolId,

  /// The type of enclave being used by the database.
  final String? enclaveType,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// A `identity` block as defined below.
  final List<GetDatabaseIdentity>? identities,

  /// The license type to apply for this database.
  final String? licenseType,

  /// The max size of the database in gigabytes.
  final int? maxSizeGb,
  final String? name,

  /// The number of readonly secondary replicas associated with the database to which readonly application intent connections may be routed.
  final int? readReplicaCount,

  /// If enabled, connections that have application intent set to readonly in their connection string may be routed to a readonly secondary replica.
  final bool? readScale,
  final String? serverId,

  /// The name of the SKU of the database.
  final String? skuName,

  /// The storage account type used to store backups for this database.
  final String? storageAccountType,

  /// A mapping of tags to assign to the resource.
  final Map<String, String>? tags,

  /// Whether or not Transparent Data Encryption is enabled.
  final bool? transparentDataEncryptionEnabled,

  /// Whether or not TDE automatically rotates the encryption Key to latest version.
  final bool? transparentDataEncryptionKeyAutomaticRotationEnabled,

  /// The Key Vault key URI to be used as the `Customer Managed Key`(CMK/BYOK) for the `Transparent Data Encryption`(TDE) layer.
  final String? transparentDataEncryptionKeyVaultKeyId,

  /// Whether or not this database is zone redundant, which means the replicas of this database will be spread across multiple availability zones.
  final bool? zoneRedundant,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'collation': ?collation,
      'elasticPoolId': ?elasticPoolId,
      'enclaveType': ?enclaveType,
      'id': ?id,
      'identities': ?switch (identities) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetDatabaseIdentity, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'licenseType': ?licenseType,
      'maxSizeGb': ?maxSizeGb,
      'name': ?name,
      'readReplicaCount': ?readReplicaCount,
      'readScale': ?readScale,
      'serverId': ?serverId,
      'skuName': ?skuName,
      'storageAccountType': ?storageAccountType,
      'tags': ?tags,
      'transparentDataEncryptionEnabled': ?transparentDataEncryptionEnabled,
      'transparentDataEncryptionKeyAutomaticRotationEnabled':
          ?transparentDataEncryptionKeyAutomaticRotationEnabled,
      'transparentDataEncryptionKeyVaultKeyId':
          ?transparentDataEncryptionKeyVaultKeyId,
      'zoneRedundant': ?zoneRedundant,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      collation: pulumi.decodeOptional(map['collation'], pulumi.decodeString),
      elasticPoolId: pulumi.decodeOptional(
        map['elasticPoolId'],
        pulumi.decodeString,
      ),
      enclaveType: pulumi.decodeOptional(
        map['enclaveType'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identities: pulumi.decodeOptional(
        map['identities'],
        (value) => pulumi.decodeObjectList(value, GetDatabaseIdentity.fromMap),
      ),
      licenseType: pulumi.decodeOptional(
        map['licenseType'],
        pulumi.decodeString,
      ),
      maxSizeGb: pulumi.decodeOptional(map['maxSizeGb'], pulumi.decodeInt),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      readReplicaCount: pulumi.decodeOptional(
        map['readReplicaCount'],
        pulumi.decodeInt,
      ),
      readScale: pulumi.decodeOptional(map['readScale'], pulumi.decodeBool),
      serverId: pulumi.decodeOptional(map['serverId'], pulumi.decodeString),
      skuName: pulumi.decodeOptional(map['skuName'], pulumi.decodeString),
      storageAccountType: pulumi.decodeOptional(
        map['storageAccountType'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      transparentDataEncryptionEnabled: pulumi.decodeOptional(
        map['transparentDataEncryptionEnabled'],
        pulumi.decodeBool,
      ),
      transparentDataEncryptionKeyAutomaticRotationEnabled: pulumi
          .decodeOptional(
            map['transparentDataEncryptionKeyAutomaticRotationEnabled'],
            pulumi.decodeBool,
          ),
      transparentDataEncryptionKeyVaultKeyId: pulumi.decodeOptional(
        map['transparentDataEncryptionKeyVaultKeyId'],
        pulumi.decodeString,
      ),
      zoneRedundant: pulumi.decodeOptional(
        map['zoneRedundant'],
        pulumi.decodeBool,
      ),
    );
  }
}
