// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Details of an X.509 certificate. For informational purposes only.
class const X509CertificateDetailsResponse({
  /// The time the certificate becomes invalid.
  required final pulumi.Input<String> expiryTime,

  /// The entity that signed the certificate.
  required final pulumi.Input<String> issuer,

  /// The type of public key in the certificate.
  required final pulumi.Input<String> publicKeyType,

  /// The algorithm used to sign the certificate.
  required final pulumi.Input<String> signatureAlgorithm,

  /// The time the certificate becomes valid.
  required final pulumi.Input<String> startTime,

  /// The entity the certificate and public key belong to.
  required final pulumi.Input<String> subject,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expiryTime': expiryTime,
      'issuer': issuer,
      'publicKeyType': publicKeyType,
      'signatureAlgorithm': signatureAlgorithm,
      'startTime': startTime,
      'subject': subject,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expiryTime: pulumi.decodeInput(map['expiryTime'], pulumi.decodeString),
      issuer: pulumi.decodeInput(map['issuer'], pulumi.decodeString),
      publicKeyType: pulumi.decodeInput(
        map['publicKeyType'],
        pulumi.decodeString,
      ),
      signatureAlgorithm: pulumi.decodeInput(
        map['signatureAlgorithm'],
        pulumi.decodeString,
      ),
      startTime: pulumi.decodeInput(map['startTime'], pulumi.decodeString),
      subject: pulumi.decodeInput(map['subject'], pulumi.decodeString),
    );
  }
}
