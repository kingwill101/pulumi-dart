// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration and status of a self-managed SSL certificate.
class const SslCertificateSelfManagedSslCertificateResponseComputeBeta({
  /// A local certificate file. The certificate must be in PEM format. The certificate chain must be no greater than 5 certs long. The chain must include at least one intermediate cert.
  required final pulumi.Input<String> certificate,

  /// A write-only private key in PEM format. Only insert requests will include this field.
  required final pulumi.Input<String> privateKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificate': certificate,
      'privateKey': privateKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificate: pulumi.decodeInput(map['certificate'], pulumi.decodeString),
      privateKey: pulumi.decodeInput(map['privateKey'], pulumi.decodeString),
    );
  }
}
