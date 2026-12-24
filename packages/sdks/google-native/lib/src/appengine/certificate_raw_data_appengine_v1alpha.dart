// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// An SSL certificate obtained from a certificate authority.
class const CertificateRawDataAppengineV1alpha({
  /// Unencrypted PEM encoded RSA private key. This field is set once on certificate creation and then encrypted. The key size must be 2048 bits or fewer. Must include the header and footer. Example: -----BEGIN RSA PRIVATE KEY----- -----END RSA PRIVATE KEY----- @InputOnly
  final pulumi.Input<String?>? privateKey,

  /// PEM encoded x.509 public key certificate. This field is set once on certificate creation. Must include the header and footer. Example: -----BEGIN CERTIFICATE----- -----END CERTIFICATE-----
  final pulumi.Input<String?>? publicCertificate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'privateKey': ?privateKey,
      'publicCertificate': ?publicCertificate,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      privateKey: pulumi.decodeOptionalInput(
        map['privateKey'],
        pulumi.decodeString,
      ),
      publicCertificate: pulumi.decodeOptionalInput(
        map['publicCertificate'],
        pulumi.decodeString,
      ),
    );
  }
}
