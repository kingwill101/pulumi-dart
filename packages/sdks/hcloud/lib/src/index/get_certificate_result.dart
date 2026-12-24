// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getCertificate.
class const GetCertificateResult({
  /// (string) PEM encoded TLS certificate.
  final String? certificate,

  /// (string) Point in time when the Certificate was created at Hetzner Cloud (in ISO-8601 format).
  final String? created,

  /// (list) Domains and subdomains covered by the certificate.
  final List<String>? domainNames,

  /// (string) Fingerprint of the certificate.
  final String? fingerprint,

  /// (int) Unique ID of the certificate.
  final int? id,

  /// (map) User-defined labels (key-value pairs) assigned to the certificate.
  final Map<String, String>? labels,

  /// (string) Name of the Certificate.
  final String? name,

  /// (string) Point in time when the Certificate stops being valid (in ISO-8601 format).
  final String? notValidAfter,

  /// (string) Point in time when the Certificate becomes valid (in ISO-8601 format).
  final String? notValidBefore,
  final String? type,
  final String? withSelector,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificate': ?certificate,
      'created': ?created,
      'domainNames': ?domainNames,
      'fingerprint': ?fingerprint,
      'id': ?id,
      'labels': ?labels,
      'name': ?name,
      'notValidAfter': ?notValidAfter,
      'notValidBefore': ?notValidBefore,
      'type': ?type,
      'withSelector': ?withSelector,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificate: pulumi.decodeOptional(
        map['certificate'],
        pulumi.decodeString,
      ),
      created: pulumi.decodeOptional(map['created'], pulumi.decodeString),
      domainNames: pulumi.decodeOptional(
        map['domainNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      fingerprint: pulumi.decodeOptional(
        map['fingerprint'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeInt),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      notValidAfter: pulumi.decodeOptional(
        map['notValidAfter'],
        pulumi.decodeString,
      ),
      notValidBefore: pulumi.decodeOptional(
        map['notValidBefore'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      withSelector: pulumi.decodeOptional(
        map['withSelector'],
        pulumi.decodeString,
      ),
    );
  }
}
