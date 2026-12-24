// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_certificates_certificate.dart';

/// Result data returned by getCertificates.
class const GetCertificatesResult({
  /// One or more `certificates` blocks as defined below.
  final List<GetCertificatesCertificate>? certificates,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final bool? includePending,

  /// The Key Vault ID.
  final String? keyVaultId,

  /// List containing names of certificates that exist in this Key Vault.
  final List<String>? names,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificates': ?switch (certificates) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetCertificatesCertificate,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'includePending': ?includePending,
      'keyVaultId': ?keyVaultId,
      'names': ?names,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificates: pulumi.decodeOptional(
        map['certificates'],
        (value) =>
            pulumi.decodeObjectList(value, GetCertificatesCertificate.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      includePending: pulumi.decodeOptional(
        map['includePending'],
        pulumi.decodeBool,
      ),
      keyVaultId: pulumi.decodeOptional(map['keyVaultId'], pulumi.decodeString),
      names: pulumi.decodeOptional(
        map['names'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
