// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A Certificate represents an X.509 certificate used to authenticate HTTPS connections to EKM replicas.
class const CertificateResponse({
  /// The issuer distinguished name in RFC 2253 format. Only present if parsed is true.
  required final pulumi.Input<String> issuer,

  /// The certificate is not valid after this time. Only present if parsed is true.
  required final pulumi.Input<String> notAfterTime,

  /// The certificate is not valid before this time. Only present if parsed is true.
  required final pulumi.Input<String> notBeforeTime,

  /// True if the certificate was parsed successfully.
  required final pulumi.Input<bool> parsed,

  /// The raw certificate bytes in DER format.
  required final pulumi.Input<String> rawDer,

  /// The certificate serial number as a hex string. Only present if parsed is true.
  required final pulumi.Input<String> serialNumber,

  /// The SHA-256 certificate fingerprint as a hex string. Only present if parsed is true.
  required final pulumi.Input<String> sha256Fingerprint,

  /// The subject distinguished name in RFC 2253 format. Only present if parsed is true.
  required final pulumi.Input<String> subject,

  /// The subject Alternative DNS names. Only present if parsed is true.
  required final pulumi.Input<List<String>> subjectAlternativeDnsNames,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'issuer': issuer,
      'notAfterTime': notAfterTime,
      'notBeforeTime': notBeforeTime,
      'parsed': parsed,
      'rawDer': rawDer,
      'serialNumber': serialNumber,
      'sha256Fingerprint': sha256Fingerprint,
      'subject': subject,
      'subjectAlternativeDnsNames': subjectAlternativeDnsNames,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      issuer: pulumi.decodeInput(map['issuer'], pulumi.decodeString),
      notAfterTime: pulumi.decodeInput(
        map['notAfterTime'],
        pulumi.decodeString,
      ),
      notBeforeTime: pulumi.decodeInput(
        map['notBeforeTime'],
        pulumi.decodeString,
      ),
      parsed: pulumi.decodeInput(map['parsed'], pulumi.decodeBool),
      rawDer: pulumi.decodeInput(map['rawDer'], pulumi.decodeString),
      serialNumber: pulumi.decodeInput(
        map['serialNumber'],
        pulumi.decodeString,
      ),
      sha256Fingerprint: pulumi.decodeInput(
        map['sha256Fingerprint'],
        pulumi.decodeString,
      ),
      subject: pulumi.decodeInput(map['subject'], pulumi.decodeString),
      subjectAlternativeDnsNames: pulumi.decodeInput(
        map['subjectAlternativeDnsNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
