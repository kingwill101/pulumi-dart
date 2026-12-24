// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// SslCerts Resource
class const SslCertResponseSqladminV1beta4({
  /// PEM representation.
  required final pulumi.Input<String> cert,

  /// Serial number, as extracted from the certificate.
  required final pulumi.Input<String> certSerialNumber,

  /// User supplied name. Constrained to [a-zA-Z.-_ ]+.
  required final pulumi.Input<String> commonName,

  /// The time when the certificate was created in [RFC 3339](https://tools.ietf.org/html/rfc3339) format, for example `2012-11-15T16:19:00.094Z`.
  required final pulumi.Input<String> createTime,

  /// The time when the certificate expires in [RFC 3339](https://tools.ietf.org/html/rfc3339) format, for example `2012-11-15T16:19:00.094Z`.
  required final pulumi.Input<String> expirationTime,

  /// Name of the database instance.
  required final pulumi.Input<String> instance,

  /// This is always `sql#sslCert`.
  required final pulumi.Input<String> kind,

  /// The URI of this resource.
  required final pulumi.Input<String> selfLink,

  /// Sha1 Fingerprint.
  required final pulumi.Input<String> sha1Fingerprint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cert': cert,
      'certSerialNumber': certSerialNumber,
      'commonName': commonName,
      'createTime': createTime,
      'expirationTime': expirationTime,
      'instance': instance,
      'kind': kind,
      'selfLink': selfLink,
      'sha1Fingerprint': sha1Fingerprint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cert: pulumi.decodeInput(map['cert'], pulumi.decodeString),
      certSerialNumber: pulumi.decodeInput(
        map['certSerialNumber'],
        pulumi.decodeString,
      ),
      commonName: pulumi.decodeInput(map['commonName'], pulumi.decodeString),
      createTime: pulumi.decodeInput(map['createTime'], pulumi.decodeString),
      expirationTime: pulumi.decodeInput(
        map['expirationTime'],
        pulumi.decodeString,
      ),
      instance: pulumi.decodeInput(map['instance'], pulumi.decodeString),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      selfLink: pulumi.decodeInput(map['selfLink'], pulumi.decodeString),
      sha1Fingerprint: pulumi.decodeInput(
        map['sha1Fingerprint'],
        pulumi.decodeString,
      ),
    );
  }
}
