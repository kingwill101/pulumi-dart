// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering OriginCaCertificate resources.
class const OriginCaCertificateState({
  /// The Origin CA certificate. Will be newline-encoded.
  final pulumi.Input<String?>? certificate,

  /// The Certificate Signing Request (CSR). Must be newline-encoded.
  final pulumi.Input<String?>? csr,

  /// When the certificate will expire.
  final pulumi.Input<String?>? expiresOn,

  /// Array of hostnames or wildcard names bound to the certificate.
  /// Hostnames must be fully qualified domain names (FQDNs) belonging to zones on your account (e.g., `example.com` or `sub.example.com`). Wildcards are supported only as a `*.` prefix for a single level (e.g., `*.example.com`). Double wildcards (`*.*.example.com`) and interior wildcards (`foo.*.example.com`) are not allowed. The wildcard suffix must be a multi-label domain (`*.example.com` is valid, but `*.com` is not). Unicode/IDN hostnames are accepted and automatically converted to punycode.
  final pulumi.Input<List<String>?>? hostnames,

  /// Signature type desired on certificate ("origin-rsa" (rsa), "origin-ecc" (ecdsa), or "keyless-certificate" (for Keyless SSL servers).
  /// Available values: "origin-rsa", "origin-ecc", "keyless-certificate".
  final pulumi.Input<String?>? requestType,

  /// The number of days for which the certificate should be valid.
  /// Available values: 7, 30, 90, 365, 730, 1095, 5475.
  final pulumi.Input<double?>? requestedValidity,

  /// When the certificate was revoked.
  final pulumi.Input<String?>? revokedAt,

  /// Identifier of the zone whose keyless servers the certificate is for. Required when `requestType` is `keyless-certificate`; ignored otherwise.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificate': ?certificate,
      'csr': ?csr,
      'expiresOn': ?expiresOn,
      'hostnames': ?hostnames,
      'requestType': ?requestType,
      'requestedValidity': ?requestedValidity,
      'revokedAt': ?revokedAt,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificate: pulumi.decodeOptionalInput(
        map['certificate'],
        pulumi.decodeString,
      ),
      csr: pulumi.decodeOptionalInput(map['csr'], pulumi.decodeString),
      expiresOn: pulumi.decodeOptionalInput(
        map['expiresOn'],
        pulumi.decodeString,
      ),
      hostnames: pulumi.decodeOptionalInput(
        map['hostnames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      requestType: pulumi.decodeOptionalInput(
        map['requestType'],
        pulumi.decodeString,
      ),
      requestedValidity: pulumi.decodeOptionalInput(
        map['requestedValidity'],
        pulumi.decodeNumber,
      ),
      revokedAt: pulumi.decodeOptionalInput(
        map['revokedAt'],
        pulumi.decodeString,
      ),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
