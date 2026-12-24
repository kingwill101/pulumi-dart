// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_connect_tls_certificate_authority.dart';

/// Definition of ServiceConnectTlsConfiguration
class const ServiceConnectTlsConfiguration({
  /// The signer certificate authority. An object that represents the AWS Private Certificate Authority certificate.
  final pulumi.Input<ServiceConnectTlsCertificateAuthority?>?
  issuerCertificateAuthority,

  /// The AWS Key Management Service key.
  final pulumi.Input<String?>? kmsKey,

  /// The Amazon Resource Name (ARN) of the IAM role that's associated with the Service Connect TLS.
  final pulumi.Input<String?>? roleArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'issuerCertificateAuthority':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceConnectTlsCertificateAuthority,
            Map<String, dynamic>
          >(issuerCertificateAuthority, (value) => value.toMap()),
      'kmsKey': ?kmsKey,
      'roleArn': ?roleArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      issuerCertificateAuthority: pulumi.decodeOptionalObjectInput(
        map['issuerCertificateAuthority'],
        ServiceConnectTlsCertificateAuthority.fromMap,
      ),
      kmsKey: pulumi.decodeOptionalInput(map['kmsKey'], pulumi.decodeString),
      roleArn: pulumi.decodeOptionalInput(map['roleArn'], pulumi.decodeString),
    );
  }
}
