// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AuthorityAccessUrl({
  /// (Output)
  /// The URL where this CertificateAuthority's CA certificate is published. This will only be
  /// set for CAs that have been activated.
  final pulumi.Input<String?>? caCertificateAccessUrl,

  /// (Output)
  /// The URL where this CertificateAuthority's CRLs are published. This will only be set for
  /// CAs that have been activated.
  final pulumi.Input<List<String>?>? crlAccessUrls,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'caCertificateAccessUrl': ?caCertificateAccessUrl,
      'crlAccessUrls': ?crlAccessUrls,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      caCertificateAccessUrl: pulumi.decodeOptionalInput(
        map['caCertificateAccessUrl'],
        pulumi.decodeString,
      ),
      crlAccessUrls: pulumi.decodeOptionalInput(
        map['crlAccessUrls'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
