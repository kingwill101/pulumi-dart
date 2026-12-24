// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_certificate_certificate.dart';

/// Result data returned by getCertificate.
class const GetCertificateResult({
  /// The certificates protecting the site, with the root of the chain first.
  final List<GetCertificateCertificate>? certificates,

  /// The content of the certificate in [PEM (RFC 1421)](https://datatracker.ietf.org/doc/html/rfc1421) format. Cannot be used with `url`.
  final String? content,

  /// Unique identifier of this data source: hashing of the certificates in the chain.
  final String? id,

  /// The URL of the website to get the certificates from. Cannot be used with `content`.
  final String? url,

  /// Whether to verify the certificate chain while parsing it or not (default: `true`). Cannot be used with `content`.
  final bool? verifyChain,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificates': ?switch (certificates) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetCertificateCertificate,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'content': ?content,
      'id': ?id,
      'url': ?url,
      'verifyChain': ?verifyChain,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificates: pulumi.decodeOptional(
        map['certificates'],
        (value) =>
            pulumi.decodeObjectList(value, GetCertificateCertificate.fromMap),
      ),
      content: pulumi.decodeOptional(map['content'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      url: pulumi.decodeOptional(map['url'], pulumi.decodeString),
      verifyChain: pulumi.decodeOptional(map['verifyChain'], pulumi.decodeBool),
    );
  }
}
