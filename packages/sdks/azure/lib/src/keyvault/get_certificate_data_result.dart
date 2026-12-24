// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getCertificateData.
class const GetCertificateDataResult({
  /// Amount of certificates in the chain in case Key Vault Certificate is a bundle (e.g. has an intermediate certificate).
  final int? certificatesCount,

  /// Expiry date of certificate in RFC3339 format.
  final String? expires,

  /// The raw Key Vault Certificate data represented as a hexadecimal string.
  final String? hex,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The Key Vault Certificate Key.
  final String? key,
  final String? keyVaultId,
  final String? name,

  /// Not Before date of certificate in RFC3339 format.
  final String? notBefore,

  /// The Key Vault Certificate in PEM format.
  final String? pem,

  /// A mapping of tags to assign to the resource.
  final Map<String, String>? tags,
  final String? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificatesCount': ?certificatesCount,
      'expires': ?expires,
      'hex': ?hex,
      'id': ?id,
      'key': ?key,
      'keyVaultId': ?keyVaultId,
      'name': ?name,
      'notBefore': ?notBefore,
      'pem': ?pem,
      'tags': ?tags,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificatesCount: pulumi.decodeOptional(
        map['certificatesCount'],
        pulumi.decodeInt,
      ),
      expires: pulumi.decodeOptional(map['expires'], pulumi.decodeString),
      hex: pulumi.decodeOptional(map['hex'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      key: pulumi.decodeOptional(map['key'], pulumi.decodeString),
      keyVaultId: pulumi.decodeOptional(map['keyVaultId'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      notBefore: pulumi.decodeOptional(map['notBefore'], pulumi.decodeString),
      pem: pulumi.decodeOptional(map['pem'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
    );
  }
}
