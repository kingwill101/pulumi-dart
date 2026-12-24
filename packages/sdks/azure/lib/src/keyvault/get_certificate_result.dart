// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_certificate_certificate_policy.dart';

/// Result data returned by getCertificate.
class const GetCertificateResult({
  /// The raw Key Vault Certificate data represented as a hexadecimal string.
  final String? certificateData,

  /// The raw Key Vault Certificate data represented as a base64 string.
  final String? certificateDataBase64,

  /// A `certificatePolicy` block as defined below.
  final List<GetCertificateCertificatePolicy>? certificatePolicies,

  /// Expiry date of certificate in RFC3339 format.
  final String? expires,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? keyVaultId,

  /// The name of the Certificate Issuer.
  final String? name,

  /// Not Before date of certificate in RFC3339 format.
  final String? notBefore,

  /// The (Versioned) ID for this Key Vault Certificate. This property points to a specific version of a Key Vault Certificate, as such using this won't auto-rotate values if used in other Azure Services.
  final String? resourceManagerId,

  /// The Versionless ID of the Key Vault Certificate. This property allows other Azure Services (that support it) to auto-rotate their value when the Key Vault Certificate is updated.
  final String? resourceManagerVersionlessId,

  /// The ID of the associated Key Vault Secret.
  final String? secretId,

  /// A mapping of tags to assign to the resource.
  final Map<String, String>? tags,

  /// The X509 Thumbprint of the Key Vault Certificate represented as a hexadecimal string.
  final String? thumbprint,

  /// The current version of the Key Vault Certificate.
  final String? version,

  /// The Base ID of the Key Vault Certificate.
  final String? versionlessId,

  /// The Base ID of the Key Vault Secret.
  final String? versionlessSecretId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateData': ?certificateData,
      'certificateDataBase64': ?certificateDataBase64,
      'certificatePolicies': ?switch (certificatePolicies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetCertificateCertificatePolicy,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'expires': ?expires,
      'id': ?id,
      'keyVaultId': ?keyVaultId,
      'name': ?name,
      'notBefore': ?notBefore,
      'resourceManagerId': ?resourceManagerId,
      'resourceManagerVersionlessId': ?resourceManagerVersionlessId,
      'secretId': ?secretId,
      'tags': ?tags,
      'thumbprint': ?thumbprint,
      'version': ?version,
      'versionlessId': ?versionlessId,
      'versionlessSecretId': ?versionlessSecretId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateData: pulumi.decodeOptional(
        map['certificateData'],
        pulumi.decodeString,
      ),
      certificateDataBase64: pulumi.decodeOptional(
        map['certificateDataBase64'],
        pulumi.decodeString,
      ),
      certificatePolicies: pulumi.decodeOptional(
        map['certificatePolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCertificateCertificatePolicy.fromMap,
        ),
      ),
      expires: pulumi.decodeOptional(map['expires'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      keyVaultId: pulumi.decodeOptional(map['keyVaultId'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      notBefore: pulumi.decodeOptional(map['notBefore'], pulumi.decodeString),
      resourceManagerId: pulumi.decodeOptional(
        map['resourceManagerId'],
        pulumi.decodeString,
      ),
      resourceManagerVersionlessId: pulumi.decodeOptional(
        map['resourceManagerVersionlessId'],
        pulumi.decodeString,
      ),
      secretId: pulumi.decodeOptional(map['secretId'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      thumbprint: pulumi.decodeOptional(map['thumbprint'], pulumi.decodeString),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
      versionlessId: pulumi.decodeOptional(
        map['versionlessId'],
        pulumi.decodeString,
      ),
      versionlessSecretId: pulumi.decodeOptional(
        map['versionlessSecretId'],
        pulumi.decodeString,
      ),
    );
  }
}
