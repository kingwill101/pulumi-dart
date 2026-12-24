// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// SslCerts Resource
class const SslCertSqladminV1beta4({
  /// PEM representation.
  final pulumi.Input<String?>? cert,

  /// Serial number, as extracted from the certificate.
  final pulumi.Input<String?>? certSerialNumber,

  /// User supplied name. Constrained to [a-zA-Z.-_ ]+.
  final pulumi.Input<String?>? commonName,

  /// The time when the certificate was created in [RFC 3339](https://tools.ietf.org/html/rfc3339) format, for example `2012-11-15T16:19:00.094Z`.
  final pulumi.Input<String?>? createTime,

  /// The time when the certificate expires in [RFC 3339](https://tools.ietf.org/html/rfc3339) format, for example `2012-11-15T16:19:00.094Z`.
  final pulumi.Input<String?>? expirationTime,

  /// Name of the database instance.
  final pulumi.Input<String?>? instance,

  /// This is always `sql#sslCert`.
  final pulumi.Input<String?>? kind,

  /// The URI of this resource.
  final pulumi.Input<String?>? selfLink,

  /// Sha1 Fingerprint.
  final pulumi.Input<String?>? sha1Fingerprint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cert': ?cert,
      'certSerialNumber': ?certSerialNumber,
      'commonName': ?commonName,
      'createTime': ?createTime,
      'expirationTime': ?expirationTime,
      'instance': ?instance,
      'kind': ?kind,
      'selfLink': ?selfLink,
      'sha1Fingerprint': ?sha1Fingerprint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cert: pulumi.decodeOptionalInput(map['cert'], pulumi.decodeString),
      certSerialNumber: pulumi.decodeOptionalInput(
        map['certSerialNumber'],
        pulumi.decodeString,
      ),
      commonName: pulumi.decodeOptionalInput(
        map['commonName'],
        pulumi.decodeString,
      ),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      expirationTime: pulumi.decodeOptionalInput(
        map['expirationTime'],
        pulumi.decodeString,
      ),
      instance: pulumi.decodeOptionalInput(
        map['instance'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      selfLink: pulumi.decodeOptionalInput(
        map['selfLink'],
        pulumi.decodeString,
      ),
      sha1Fingerprint: pulumi.decodeOptionalInput(
        map['sha1Fingerprint'],
        pulumi.decodeString,
      ),
    );
  }
}
