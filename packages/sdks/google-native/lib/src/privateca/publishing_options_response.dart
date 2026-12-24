// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Options relating to the publication of each CertificateAuthority's CA certificate and CRLs and their inclusion as extensions in issued Certificates. The options set here apply to certificates issued by any CertificateAuthority in the CaPool.
class const PublishingOptionsResponse({
  /// Optional. Specifies the encoding format of each CertificateAuthority's CA certificate and CRLs. If this is omitted, CA certificates and CRLs will be published in PEM.
  required final pulumi.Input<String> encodingFormat,

  /// Optional. When true, publishes each CertificateAuthority's CA certificate and includes its URL in the "Authority Information Access" X.509 extension in all issued Certificates. If this is false, the CA certificate will not be published and the corresponding X.509 extension will not be written in issued certificates.
  required final pulumi.Input<bool> publishCaCert,

  /// Optional. When true, publishes each CertificateAuthority's CRL and includes its URL in the "CRL Distribution Points" X.509 extension in all issued Certificates. If this is false, CRLs will not be published and the corresponding X.509 extension will not be written in issued certificates. CRLs will expire 7 days from their creation. However, we will rebuild daily. CRLs are also rebuilt shortly after a certificate is revoked.
  required final pulumi.Input<bool> publishCrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encodingFormat': encodingFormat,
      'publishCaCert': publishCaCert,
      'publishCrl': publishCrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encodingFormat: pulumi.decodeInput(
        map['encodingFormat'],
        pulumi.decodeString,
      ),
      publishCaCert: pulumi.decodeInput(
        map['publishCaCert'],
        pulumi.decodeBool,
      ),
      publishCrl: pulumi.decodeInput(map['publishCrl'], pulumi.decodeBool),
    );
  }
}
