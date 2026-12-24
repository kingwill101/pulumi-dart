// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// An SSL certificate obtained from a certificate authority.
class const CertificateRawDataResponseAppengineV1alpha({
  /// Unencrypted PEM encoded RSA private key. This field is set once on certificate creation and then encrypted. The key size must be 2048 bits or fewer. Must include the header and footer. Example: -----BEGIN RSA PRIVATE KEY----- -----END RSA PRIVATE KEY----- @InputOnly
  required final pulumi.Input<String> privateKey,

  /// PEM encoded x.509 public key certificate. This field is set once on certificate creation. Must include the header and footer. Example: -----BEGIN CERTIFICATE----- -----END CERTIFICATE-----
  required final pulumi.Input<String> publicCertificate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'privateKey': privateKey,
      'publicCertificate': publicCertificate,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      privateKey: pulumi.decodeInput(map['privateKey'], pulumi.decodeString),
      publicCertificate: pulumi.decodeInput(
        map['publicCertificate'],
        pulumi.decodeString,
      ),
    );
  }
}
