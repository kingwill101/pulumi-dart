// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A group of fingerprints for the x509 certificate.
class const CertificateFingerprintResponse({
  /// The SHA 256 hash, encoded in hexadecimal, of the DER x509 certificate.
  required final pulumi.Input<String> sha256Hash,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'sha256Hash': sha256Hash};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sha256Hash: pulumi.decodeInput(map['sha256Hash'], pulumi.decodeString),
    );
  }
}
