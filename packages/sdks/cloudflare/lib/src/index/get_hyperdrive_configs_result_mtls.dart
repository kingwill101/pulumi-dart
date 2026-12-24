// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetHyperdriveConfigsResultMtls({
  /// Define CA certificate ID obtained after uploading CA cert.
  required final pulumi.Input<String> caCertificateId,

  /// Define mTLS certificate ID obtained after uploading client cert.
  required final pulumi.Input<String> mtlsCertificateId,

  /// PostgreSQL accepts `require`, `verify-ca`, and `verify-full`. MySQL accepts `REQUIRED`, `VERIFY_CA`, and `VERIFY_IDENTITY`. The verify modes require a CA certificate; the require modes cannot be used with a CA certificate.
  required final pulumi.Input<String> sslmode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'caCertificateId': caCertificateId,
      'mtlsCertificateId': mtlsCertificateId,
      'sslmode': sslmode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      caCertificateId: pulumi.decodeInput(
        map['caCertificateId'],
        pulumi.decodeString,
      ),
      mtlsCertificateId: pulumi.decodeInput(
        map['mtlsCertificateId'],
        pulumi.decodeString,
      ),
      sslmode: pulumi.decodeInput(map['sslmode'], pulumi.decodeString),
    );
  }
}
