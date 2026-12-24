// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetCertificateCertificate({
  /// Certificate data in [PEM (RFC 1421)](https://datatracker.ietf.org/doc/html/rfc1421) format. **NOTE**: the [underlying](https://pkg.go.dev/encoding/pem#Encode) [libraries](https://pkg.go.dev/golang.org/x/crypto/ssh#MarshalAuthorizedKey) that generate this value append a `\n` at the end of the PEM. In case this disrupts your use case, we recommend using `trimspace()`.
  required final pulumi.Input<String> certPem,

  /// `true` if the certificate is of a CA (Certificate Authority).
  required final pulumi.Input<bool> isCa,

  /// Who verified and signed the certificate, roughly following [RFC2253](https://tools.ietf.org/html/rfc2253).
  required final pulumi.Input<String> issuer,

  /// The maximum number of intermediate certificates that can follow this certificate in a valid certification path. If `isCa` is `false`, this value is `-1`.
  required final pulumi.Input<int> maxPathLength,

  /// The time until which the certificate is invalid, as an [RFC3339](https://tools.ietf.org/html/rfc3339) timestamp.
  required final pulumi.Input<String> notAfter,

  /// The time after which the certificate is valid, as an [RFC3339](https://tools.ietf.org/html/rfc3339) timestamp.
  required final pulumi.Input<String> notBefore,

  /// The key algorithm used to create the certificate.
  required final pulumi.Input<String> publicKeyAlgorithm,

  /// Number that uniquely identifies the certificate with the CA's system.
  /// The `format` function can be used to convert this *base 10* number into other bases, such as hex.
  required final pulumi.Input<String> serialNumber,

  /// The SHA1 fingerprint of the public key of the certificate.
  required final pulumi.Input<String> sha1Fingerprint,

  /// The algorithm used to sign the certificate.
  required final pulumi.Input<String> signatureAlgorithm,

  /// The entity the certificate belongs to, roughly following [RFC2253](https://tools.ietf.org/html/rfc2253).
  required final pulumi.Input<String> subject,

  /// The version the certificate is in.
  required final pulumi.Input<int> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certPem': certPem,
      'isCa': isCa,
      'issuer': issuer,
      'maxPathLength': maxPathLength,
      'notAfter': notAfter,
      'notBefore': notBefore,
      'publicKeyAlgorithm': publicKeyAlgorithm,
      'serialNumber': serialNumber,
      'sha1Fingerprint': sha1Fingerprint,
      'signatureAlgorithm': signatureAlgorithm,
      'subject': subject,
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certPem: pulumi.decodeInput(map['certPem'], pulumi.decodeString),
      isCa: pulumi.decodeInput(map['isCa'], pulumi.decodeBool),
      issuer: pulumi.decodeInput(map['issuer'], pulumi.decodeString),
      maxPathLength: pulumi.decodeInput(map['maxPathLength'], pulumi.decodeInt),
      notAfter: pulumi.decodeInput(map['notAfter'], pulumi.decodeString),
      notBefore: pulumi.decodeInput(map['notBefore'], pulumi.decodeString),
      publicKeyAlgorithm: pulumi.decodeInput(
        map['publicKeyAlgorithm'],
        pulumi.decodeString,
      ),
      serialNumber: pulumi.decodeInput(
        map['serialNumber'],
        pulumi.decodeString,
      ),
      sha1Fingerprint: pulumi.decodeInput(
        map['sha1Fingerprint'],
        pulumi.decodeString,
      ),
      signatureAlgorithm: pulumi.decodeInput(
        map['signatureAlgorithm'],
        pulumi.decodeString,
      ),
      subject: pulumi.decodeInput(map['subject'], pulumi.decodeString),
      version: pulumi.decodeInput(map['version'], pulumi.decodeInt),
    );
  }
}
