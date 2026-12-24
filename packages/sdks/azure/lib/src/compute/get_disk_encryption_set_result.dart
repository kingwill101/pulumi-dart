// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_disk_encryption_set_identity.dart';

/// Result data returned by getDiskEncryptionSet.
class const GetDiskEncryptionSetResult({
  /// Is the Azure Disk Encryption Set Key automatically rotated to latest version?
  final bool? autoKeyRotationEnabled,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// An `identity` block as defined below.
  final List<GetDiskEncryptionSetIdentity>? identities,

  /// The URL for the Key Vault Key or Key Vault Secret that is currently being used by the service.
  final String? keyVaultKeyUrl,

  /// The location where the Disk Encryption Set exists.
  final String? location,
  final String? name,
  final String? resourceGroupName,

  /// A mapping of tags assigned to the Disk Encryption Set.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoKeyRotationEnabled': ?autoKeyRotationEnabled,
      'id': ?id,
      'identities': ?switch (identities) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDiskEncryptionSetIdentity,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'keyVaultKeyUrl': ?keyVaultKeyUrl,
      'location': ?location,
      'name': ?name,
      'resourceGroupName': ?resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoKeyRotationEnabled: pulumi.decodeOptional(
        map['autoKeyRotationEnabled'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identities: pulumi.decodeOptional(
        map['identities'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDiskEncryptionSetIdentity.fromMap,
        ),
      ),
      keyVaultKeyUrl: pulumi.decodeOptional(
        map['keyVaultKeyUrl'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
