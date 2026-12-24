// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_service_connect_configuration_service_tls_issuer_cert_authority.dart';

class const ServiceServiceConnectConfigurationServiceTls({
  /// Details of the certificate authority which will issue the certificate.
  required final pulumi.Input<
    ServiceServiceConnectConfigurationServiceTlsIssuerCertAuthority
  >
  issuerCertAuthority,

  /// KMS key used to encrypt the private key in Secrets Manager.
  final pulumi.Input<String?>? kmsKey,

  /// ARN of the IAM Role that's associated with the Service Connect TLS.
  final pulumi.Input<String?>? roleArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'issuerCertAuthority':
          pulumi.Input.mapInputValue<
            ServiceServiceConnectConfigurationServiceTlsIssuerCertAuthority,
            Map<String, dynamic>
          >(issuerCertAuthority, (value) => value.toMap()),
      'kmsKey': ?kmsKey,
      'roleArn': ?roleArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      issuerCertAuthority: pulumi.decodeObjectInput(
        map['issuerCertAuthority'],
        ServiceServiceConnectConfigurationServiceTlsIssuerCertAuthority.fromMap,
      ),
      kmsKey: pulumi.decodeOptionalInput(map['kmsKey'], pulumi.decodeString),
      roleArn: pulumi.decodeOptionalInput(map['roleArn'], pulumi.decodeString),
    );
  }
}
