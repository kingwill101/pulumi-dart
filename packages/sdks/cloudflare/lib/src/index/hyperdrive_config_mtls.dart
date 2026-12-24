// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const HyperdriveConfigMtls({
  /// Define CA certificate ID obtained after uploading CA cert.
  final pulumi.Input<String?>? caCertificateId,

  /// Define mTLS certificate ID obtained after uploading client cert.
  final pulumi.Input<String?>? mtlsCertificateId,

  /// PostgreSQL accepts `require`, `verify-ca`, and `verify-full`. MySQL accepts `REQUIRED`, `VERIFY_CA`, and `VERIFY_IDENTITY`. The verify modes require a CA certificate; the require modes cannot be used with a CA certificate.
  final pulumi.Input<String?>? sslmode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'caCertificateId': ?caCertificateId,
      'mtlsCertificateId': ?mtlsCertificateId,
      'sslmode': ?sslmode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      caCertificateId: pulumi.decodeOptionalInput(
        map['caCertificateId'],
        pulumi.decodeString,
      ),
      mtlsCertificateId: pulumi.decodeOptionalInput(
        map['mtlsCertificateId'],
        pulumi.decodeString,
      ),
      sslmode: pulumi.decodeOptionalInput(map['sslmode'], pulumi.decodeString),
    );
  }
}
