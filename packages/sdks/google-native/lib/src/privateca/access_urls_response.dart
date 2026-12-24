// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// URLs where a CertificateAuthority will publish content.
class const AccessUrlsResponse({
  /// The URL where this CertificateAuthority's CA certificate is published. This will only be set for CAs that have been activated.
  required final pulumi.Input<String> caCertificateAccessUrl,

  /// The URLs where this CertificateAuthority's CRLs are published. This will only be set for CAs that have been activated.
  required final pulumi.Input<List<String>> crlAccessUrls,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'caCertificateAccessUrl': caCertificateAccessUrl,
      'crlAccessUrls': crlAccessUrls,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      caCertificateAccessUrl: pulumi.decodeInput(
        map['caCertificateAccessUrl'],
        pulumi.decodeString,
      ),
      crlAccessUrls: pulumi.decodeInput(
        map['crlAccessUrls'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
