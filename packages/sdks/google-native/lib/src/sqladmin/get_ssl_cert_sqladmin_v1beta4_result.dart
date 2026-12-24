// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getSslCert.
class const GetSslCertSqladminV1beta4Result({
  /// PEM representation.
  final String? cert,

  /// Serial number, as extracted from the certificate.
  final String? certSerialNumber,

  /// User supplied name. Constrained to [a-zA-Z.-_ ]+.
  final String? commonName,

  /// The time when the certificate was created in [RFC 3339](https://tools.ietf.org/html/rfc3339) format, for example `2012-11-15T16:19:00.094Z`.
  final String? createTime,

  /// The time when the certificate expires in [RFC 3339](https://tools.ietf.org/html/rfc3339) format, for example `2012-11-15T16:19:00.094Z`.
  final String? expirationTime,

  /// Name of the database instance.
  final String? instance,

  /// This is always `sql#sslCert`.
  final String? kind,

  /// The URI of this resource.
  final String? selfLink,

  /// Sha1 Fingerprint.
  final String? sha1Fingerprint,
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
      cert: pulumi.decodeOptional(map['cert'], pulumi.decodeString),
      certSerialNumber: pulumi.decodeOptional(
        map['certSerialNumber'],
        pulumi.decodeString,
      ),
      commonName: pulumi.decodeOptional(map['commonName'], pulumi.decodeString),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      expirationTime: pulumi.decodeOptional(
        map['expirationTime'],
        pulumi.decodeString,
      ),
      instance: pulumi.decodeOptional(map['instance'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      selfLink: pulumi.decodeOptional(map['selfLink'], pulumi.decodeString),
      sha1Fingerprint: pulumi.decodeOptional(
        map['sha1Fingerprint'],
        pulumi.decodeString,
      ),
    );
  }
}
