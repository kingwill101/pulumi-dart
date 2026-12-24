// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAuthorityUserDefinedAccessUrl({
  /// A list of URLs where this CertificateAuthority's CA certificate is published that is specified by users.
  required final pulumi.Input<List<String>> aiaIssuingCertificateUrls,

  /// A list of URLs where this CertificateAuthority's CRLs are published that is specified by users.
  required final pulumi.Input<List<String>> crlAccessUrls,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aiaIssuingCertificateUrls': aiaIssuingCertificateUrls,
      'crlAccessUrls': crlAccessUrls,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aiaIssuingCertificateUrls: pulumi.decodeInput(
        map['aiaIssuingCertificateUrls'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      crlAccessUrls: pulumi.decodeInput(
        map['crlAccessUrls'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
