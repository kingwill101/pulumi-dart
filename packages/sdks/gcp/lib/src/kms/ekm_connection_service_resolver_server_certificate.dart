// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EkmConnectionServiceResolverServerCertificate({
  /// (Output)
  /// Output only. The issuer distinguished name in RFC 2253 format. Only present if parsed is true.
  final pulumi.Input<String?>? issuer,

  /// (Output)
  /// Output only. The certificate is not valid after this time. Only present if parsed is true.
  /// A timestamp in RFC3339 UTC "Zulu" format, with nanosecond resolution and up to nine fractional digits. Examples: "2014-10-02T15:01:23Z" and "2014-10-02T15:01:23.045123456Z".
  final pulumi.Input<String?>? notAfterTime,

  /// (Output)
  /// Output only. The certificate is not valid before this time. Only present if parsed is true.
  /// A timestamp in RFC3339 UTC "Zulu" format, with nanosecond resolution and up to nine fractional digits. Examples: "2014-10-02T15:01:23Z" and "2014-10-02T15:01:23.045123456Z".
  final pulumi.Input<String?>? notBeforeTime,

  /// (Output)
  /// Output only. True if the certificate was parsed successfully.
  final pulumi.Input<bool?>? parsed,

  /// Required. The raw certificate bytes in DER format. A base64-encoded string.
  required final pulumi.Input<String> rawDer,

  /// (Output)
  /// Output only. The certificate serial number as a hex string. Only present if parsed is true.
  final pulumi.Input<String?>? serialNumber,

  /// (Output)
  /// Output only. The SHA-256 certificate fingerprint as a hex string. Only present if parsed is true.
  final pulumi.Input<String?>? sha256Fingerprint,

  /// (Output)
  /// Output only. The subject distinguished name in RFC 2253 format. Only present if parsed is true.
  final pulumi.Input<String?>? subject,

  /// (Output)
  /// Output only. The subject Alternative DNS names. Only present if parsed is true.
  final pulumi.Input<List<String>?>? subjectAlternativeDnsNames,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'issuer': ?issuer,
      'notAfterTime': ?notAfterTime,
      'notBeforeTime': ?notBeforeTime,
      'parsed': ?parsed,
      'rawDer': rawDer,
      'serialNumber': ?serialNumber,
      'sha256Fingerprint': ?sha256Fingerprint,
      'subject': ?subject,
      'subjectAlternativeDnsNames': ?subjectAlternativeDnsNames,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      issuer: pulumi.decodeOptionalInput(map['issuer'], pulumi.decodeString),
      notAfterTime: pulumi.decodeOptionalInput(
        map['notAfterTime'],
        pulumi.decodeString,
      ),
      notBeforeTime: pulumi.decodeOptionalInput(
        map['notBeforeTime'],
        pulumi.decodeString,
      ),
      parsed: pulumi.decodeOptionalInput(map['parsed'], pulumi.decodeBool),
      rawDer: pulumi.decodeInput(map['rawDer'], pulumi.decodeString),
      serialNumber: pulumi.decodeOptionalInput(
        map['serialNumber'],
        pulumi.decodeString,
      ),
      sha256Fingerprint: pulumi.decodeOptionalInput(
        map['sha256Fingerprint'],
        pulumi.decodeString,
      ),
      subject: pulumi.decodeOptionalInput(map['subject'], pulumi.decodeString),
      subjectAlternativeDnsNames: pulumi.decodeOptionalInput(
        map['subjectAlternativeDnsNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
