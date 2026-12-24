// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_server_identity.dart';

/// Result data returned by getServer.
class const GetServerResult({
  /// The administrator login name of the Microsoft SQL Server.
  final String? administratorLogin,

  /// Whether the Express Vulnerability Assessment Configuration is enabled.
  final bool? expressVulnerabilityAssessmentEnabled,

  /// The fully qualified domain name of the Microsoft SQL Server.
  final String? fullyQualifiedDomainName,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// An `identity` block as defined below.
  final List<GetServerIdentity>? identities,

  /// The Azure Region where the Microsoft SQL Server exists.
  final String? location,
  final String? name,
  final String? resourceGroupName,

  /// A list of dropped restorable database IDs on the Microsoft SQL Server.
  final List<String>? restorableDroppedDatabaseIds,

  /// A mapping of tags assigned to this Microsoft SQL Server.
  final Map<String, String>? tags,

  /// The Key Vault Key URI to be used as the `Customer Managed Key` (CMK/BYOK) for the `Transparent Data Encryption` (TDE) layer.
  final String? transparentDataEncryptionKeyVaultKeyId,

  /// The version of the Microsoft SQL Server.
  final String? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'administratorLogin': ?administratorLogin,
      'expressVulnerabilityAssessmentEnabled':
          ?expressVulnerabilityAssessmentEnabled,
      'fullyQualifiedDomainName': ?fullyQualifiedDomainName,
      'id': ?id,
      'identities': ?switch (identities) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetServerIdentity, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'location': ?location,
      'name': ?name,
      'resourceGroupName': ?resourceGroupName,
      'restorableDroppedDatabaseIds': ?restorableDroppedDatabaseIds,
      'tags': ?tags,
      'transparentDataEncryptionKeyVaultKeyId':
          ?transparentDataEncryptionKeyVaultKeyId,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      administratorLogin: pulumi.decodeOptional(
        map['administratorLogin'],
        pulumi.decodeString,
      ),
      expressVulnerabilityAssessmentEnabled: pulumi.decodeOptional(
        map['expressVulnerabilityAssessmentEnabled'],
        pulumi.decodeBool,
      ),
      fullyQualifiedDomainName: pulumi.decodeOptional(
        map['fullyQualifiedDomainName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identities: pulumi.decodeOptional(
        map['identities'],
        (value) => pulumi.decodeObjectList(value, GetServerIdentity.fromMap),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      restorableDroppedDatabaseIds: pulumi.decodeOptional(
        map['restorableDroppedDatabaseIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      transparentDataEncryptionKeyVaultKeyId: pulumi.decodeOptional(
        map['transparentDataEncryptionKeyVaultKeyId'],
        pulumi.decodeString,
      ),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
    );
  }
}
