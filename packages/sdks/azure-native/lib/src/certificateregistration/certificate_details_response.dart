// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// SSL certificate details.
class const CertificateDetailsResponse({
  /// Certificate Issuer.
  required final pulumi.Input<String> issuer,

  /// Date Certificate is valid to.
  required final pulumi.Input<String> notAfter,

  /// Date Certificate is valid from.
  required final pulumi.Input<String> notBefore,

  /// Raw certificate data.
  required final pulumi.Input<String> rawData,

  /// Certificate Serial Number.
  required final pulumi.Input<String> serialNumber,

  /// Certificate Signature algorithm.
  required final pulumi.Input<String> signatureAlgorithm,

  /// Certificate Subject.
  required final pulumi.Input<String> subject,

  /// Certificate Thumbprint.
  required final pulumi.Input<String> thumbprint,

  /// Certificate Version.
  required final pulumi.Input<int> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'issuer': issuer,
      'notAfter': notAfter,
      'notBefore': notBefore,
      'rawData': rawData,
      'serialNumber': serialNumber,
      'signatureAlgorithm': signatureAlgorithm,
      'subject': subject,
      'thumbprint': thumbprint,
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      issuer: pulumi.decodeInput(map['issuer'], pulumi.decodeString),
      notAfter: pulumi.decodeInput(map['notAfter'], pulumi.decodeString),
      notBefore: pulumi.decodeInput(map['notBefore'], pulumi.decodeString),
      rawData: pulumi.decodeInput(map['rawData'], pulumi.decodeString),
      serialNumber: pulumi.decodeInput(
        map['serialNumber'],
        pulumi.decodeString,
      ),
      signatureAlgorithm: pulumi.decodeInput(
        map['signatureAlgorithm'],
        pulumi.decodeString,
      ),
      subject: pulumi.decodeInput(map['subject'], pulumi.decodeString),
      thumbprint: pulumi.decodeInput(map['thumbprint'], pulumi.decodeString),
      version: pulumi.decodeInput(map['version'], pulumi.decodeInt),
    );
  }
}
