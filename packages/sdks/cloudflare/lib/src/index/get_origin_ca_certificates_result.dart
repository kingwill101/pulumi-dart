// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetOriginCaCertificatesResult({
  /// The Origin CA certificate. Will be newline-encoded.
  required final pulumi.Input<String> certificate,

  /// The Certificate Signing Request (CSR). Must be newline-encoded.
  required final pulumi.Input<String> csr,

  /// When the certificate will expire.
  required final pulumi.Input<String> expiresOn,

  /// Array of hostnames or wildcard names bound to the certificate.
  /// Hostnames must be fully qualified domain names (FQDNs) belonging to zones on your account (e.g., `example.com` or `sub.example.com`). Wildcards are supported only as a `*.` prefix for a single level (e.g., `*.example.com`). Double wildcards (`*.*.example.com`) and interior wildcards (`foo.*.example.com`) are not allowed. The wildcard suffix must be a multi-label domain (`*.example.com` is valid, but `*.com` is not). Unicode/IDN hostnames are accepted and automatically converted to punycode.
  required final pulumi.Input<List<String>> hostnames,

  /// The x509 serial number of the Origin CA certificate.
  required final pulumi.Input<String> id,

  /// Signature type desired on certificate ("origin-rsa" (rsa), "origin-ecc" (ecdsa), or "keyless-certificate" (for Keyless SSL servers).
  /// Available values: "origin-rsa", "origin-ecc", "keyless-certificate".
  required final pulumi.Input<String> requestType,

  /// The number of days for which the certificate was requested to be valid. Only returned in the Create Certificate response, where it echoes the requested value. Not returned when getting or listing certificates.
  /// Available values: 7, 30, 90, 365, 730, 1095, 5475.
  required final pulumi.Input<double> requestedValidity,

  /// When the certificate was revoked.
  required final pulumi.Input<String> revokedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificate': certificate,
      'csr': csr,
      'expiresOn': expiresOn,
      'hostnames': hostnames,
      'id': id,
      'requestType': requestType,
      'requestedValidity': requestedValidity,
      'revokedAt': revokedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificate: pulumi.decodeInput(map['certificate'], pulumi.decodeString),
      csr: pulumi.decodeInput(map['csr'], pulumi.decodeString),
      expiresOn: pulumi.decodeInput(map['expiresOn'], pulumi.decodeString),
      hostnames: pulumi.decodeInput(
        map['hostnames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      requestType: pulumi.decodeInput(map['requestType'], pulumi.decodeString),
      requestedValidity: pulumi.decodeInput(
        map['requestedValidity'],
        pulumi.decodeNumber,
      ),
      revokedAt: pulumi.decodeInput(map['revokedAt'], pulumi.decodeString),
    );
  }
}
