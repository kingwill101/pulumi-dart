// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getKey.
class const GetKeyResult({
  /// The EC Curve name of this Key Vault Key.
  final String? curve,

  /// The RSA public exponent of this Key Vault Key.
  final String? e,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// A list of JSON web key operations assigned to this Key Vault Key
  final List<String>? keyOpts,

  /// Specifies the Size of this Key Vault Key.
  final int? keySize,

  /// Specifies the Key Type of this Key Vault Key
  final String? keyType,
  final String? keyVaultId,

  /// The RSA modulus of this Key Vault Key.
  final String? n,
  final String? name,

  /// The OpenSSH encoded public key of this Key Vault Key.
  final String? publicKeyOpenssh,

  /// The PEM encoded public key of this Key Vault Key.
  final String? publicKeyPem,

  /// The (Versioned) ID for this Key Vault Key. This property points to a specific version of a Key Vault Key, as such using this won't auto-rotate values if used in other Azure Services.
  final String? resourceId,

  /// The Versionless ID of the Key Vault Key. This property allows other Azure Services (that support it) to auto-rotate their value when the Key Vault Key is updated.
  final String? resourceVersionlessId,

  /// A mapping of tags assigned to this Key Vault Key.
  final Map<String, String>? tags,

  /// The current version of the Key Vault Key.
  final String? version,

  /// The Base ID of the Key Vault Key.
  final String? versionlessId,

  /// The EC X component of this Key Vault Key.
  final String? x,

  /// The EC Y component of this Key Vault Key.
  final String? y,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'curve': ?curve,
      'e': ?e,
      'id': ?id,
      'keyOpts': ?keyOpts,
      'keySize': ?keySize,
      'keyType': ?keyType,
      'keyVaultId': ?keyVaultId,
      'n': ?n,
      'name': ?name,
      'publicKeyOpenssh': ?publicKeyOpenssh,
      'publicKeyPem': ?publicKeyPem,
      'resourceId': ?resourceId,
      'resourceVersionlessId': ?resourceVersionlessId,
      'tags': ?tags,
      'version': ?version,
      'versionlessId': ?versionlessId,
      'x': ?x,
      'y': ?y,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      curve: pulumi.decodeOptional(map['curve'], pulumi.decodeString),
      e: pulumi.decodeOptional(map['e'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      keyOpts: pulumi.decodeOptional(
        map['keyOpts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      keySize: pulumi.decodeOptional(map['keySize'], pulumi.decodeInt),
      keyType: pulumi.decodeOptional(map['keyType'], pulumi.decodeString),
      keyVaultId: pulumi.decodeOptional(map['keyVaultId'], pulumi.decodeString),
      n: pulumi.decodeOptional(map['n'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      publicKeyOpenssh: pulumi.decodeOptional(
        map['publicKeyOpenssh'],
        pulumi.decodeString,
      ),
      publicKeyPem: pulumi.decodeOptional(
        map['publicKeyPem'],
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
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
      versionlessId: pulumi.decodeOptional(
        map['versionlessId'],
        pulumi.decodeString,
      ),
      x: pulumi.decodeOptional(map['x'], pulumi.decodeString),
      y: pulumi.decodeOptional(map['y'], pulumi.decodeString),
    );
  }
}
