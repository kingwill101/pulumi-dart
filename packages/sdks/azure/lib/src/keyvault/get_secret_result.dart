// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getSecret.
class const GetSecretResult({
  /// The content type for the Key Vault Secret.
  final String? contentType,

  /// The date and time at which the Key Vault Secret expires and is no longer valid.
  final String? expirationDate,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? keyVaultId,
  final String? name,

  /// The earliest date at which the Key Vault Secret can be used.
  final String? notBeforeDate,

  /// The (Versioned) ID for this Key Vault Secret. This property points to a specific version of a Key Vault Secret, as such using this won't auto-rotate values if used in other Azure Services.
  final String? resourceId,

  /// The Versionless ID of the Key Vault Secret. This property allows other Azure Services (that support it) to auto-rotate their value when the Key Vault Secret is updated.
  final String? resourceVersionlessId,

  /// Any tags assigned to this resource.
  final Map<String, String>? tags,

  /// The value of the Key Vault Secret.
  final String? value,
  final String? version,

  /// The Versionless ID of the Key Vault Secret. This can be used to always get latest secret value, and enable fetching automatically rotating secrets.
  final String? versionlessId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contentType': ?contentType,
      'expirationDate': ?expirationDate,
      'id': ?id,
      'keyVaultId': ?keyVaultId,
      'name': ?name,
      'notBeforeDate': ?notBeforeDate,
      'resourceId': ?resourceId,
      'resourceVersionlessId': ?resourceVersionlessId,
      'tags': ?tags,
      'value': ?value,
      'version': ?version,
      'versionlessId': ?versionlessId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contentType: pulumi.decodeOptional(
        map['contentType'],
        pulumi.decodeString,
      ),
      expirationDate: pulumi.decodeOptional(
        map['expirationDate'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      keyVaultId: pulumi.decodeOptional(map['keyVaultId'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      notBeforeDate: pulumi.decodeOptional(
        map['notBeforeDate'],
        pulumi.decodeString,
      ),
      resourceId: pulumi.decodeOptional(map['resourceId'], pulumi.decodeString),
      resourceVersionlessId: pulumi.decodeOptional(
        map['resourceVersionlessId'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      value: pulumi.decodeOptional(map['value'], pulumi.decodeString),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
      versionlessId: pulumi.decodeOptional(
        map['versionlessId'],
        pulumi.decodeString,
      ),
    );
  }
}
