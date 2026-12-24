// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_origin_ca_certificate_filter.dart';

/// Result data returned by getOriginCaCertificate.
class const GetOriginCaCertificateResult({
  /// The Origin CA certificate. Will be newline-encoded.
  final String? certificate,

  /// The x509 serial number of the Origin CA certificate.
  final String? certificateId,

  /// The Certificate Signing Request (CSR). Must be newline-encoded.
  final String? csr,

  /// When the certificate will expire.
  final String? expiresOn,
  final GetOriginCaCertificateFilter? filter,

  /// Array of hostnames or wildcard names bound to the certificate.
  /// Hostnames must be fully qualified domain names (FQDNs) belonging to zones on your account (e.g., `example.com` or `sub.example.com`). Wildcards are supported only as a `*.` prefix for a single level (e.g., `*.example.com`). Double wildcards (`*.*.example.com`) and interior wildcards (`foo.*.example.com`) are not allowed. The wildcard suffix must be a multi-label domain (`*.example.com` is valid, but `*.com` is not). Unicode/IDN hostnames are accepted and automatically converted to punycode.
  final List<String>? hostnames,

  /// The x509 serial number of the Origin CA certificate.
  final String? id,

  /// Signature type desired on certificate ("origin-rsa" (rsa), "origin-ecc" (ecdsa), or "keyless-certificate" (for Keyless SSL servers).
  /// Available values: "origin-rsa", "origin-ecc", "keyless-certificate".
  final String? requestType,

  /// The number of days for which the certificate was requested to be valid. Only returned in the Create Certificate response, where it echoes the requested value. Not returned when getting or listing certificates.
  /// Available values: 7, 30, 90, 365, 730, 1095, 5475.
  final double? requestedValidity,

  /// When the certificate was revoked.
  final String? revokedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificate': ?certificate,
      'certificateId': ?certificateId,
      'csr': ?csr,
      'expiresOn': ?expiresOn,
      'filter': ?filter?.toMap(),
      'hostnames': ?hostnames,
      'id': ?id,
      'requestType': ?requestType,
      'requestedValidity': ?requestedValidity,
      'revokedAt': ?revokedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificate: pulumi.decodeOptional(
        map['certificate'],
        pulumi.decodeString,
      ),
      certificateId: pulumi.decodeOptional(
        map['certificateId'],
        pulumi.decodeString,
      ),
      csr: pulumi.decodeOptional(map['csr'], pulumi.decodeString),
      expiresOn: pulumi.decodeOptional(map['expiresOn'], pulumi.decodeString),
      filter: pulumi.decodeNullableObject(
        map['filter'],
        GetOriginCaCertificateFilter.fromMap,
      ),
      hostnames: pulumi.decodeOptional(
        map['hostnames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      requestType: pulumi.decodeOptional(
        map['requestType'],
        pulumi.decodeString,
      ),
      requestedValidity: pulumi.decodeOptional(
        map['requestedValidity'],
        pulumi.decodeNumber,
      ),
      revokedAt: pulumi.decodeOptional(map['revokedAt'], pulumi.decodeString),
    );
  }
}
