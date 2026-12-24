// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServiceServiceConnectConfigurationServiceTlsIssuerCertAuthority({
  /// ARN of the `aws.acmpca.CertificateAuthority` used to create the TLS Certificates.
  required final pulumi.Input<String> awsPcaAuthorityArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'awsPcaAuthorityArn': awsPcaAuthorityArn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      awsPcaAuthorityArn: pulumi.decodeInput(
        map['awsPcaAuthorityArn'],
        pulumi.decodeString,
      ),
    );
  }
}
