// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getCertificate.
class const GetCertificateResult({
  /// Domains for which the certificate was issued.
  final List<String>? domains,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? name,

  /// The expiration date and time of the certificate.
  final String? notAfter,

  /// The SHA1 fingerprint of the certificate.
  final String? sha1Fingerprint,

  /// the current state of the certificate.
  final String? state,

  /// The type of the certificate.
  final String? type,

  /// The ID of the certificate.
  final String? uuid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domains': ?domains,
      'id': ?id,
      'name': ?name,
      'notAfter': ?notAfter,
      'sha1Fingerprint': ?sha1Fingerprint,
      'state': ?state,
      'type': ?type,
      'uuid': ?uuid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domains: pulumi.decodeOptional(
        map['domains'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      notAfter: pulumi.decodeOptional(map['notAfter'], pulumi.decodeString),
      sha1Fingerprint: pulumi.decodeOptional(
        map['sha1Fingerprint'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      uuid: pulumi.decodeOptional(map['uuid'], pulumi.decodeString),
    );
  }
}
