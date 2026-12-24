// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TlsInspectionConfigurationTlsInspectionConfigurationServerCertificateConfigurationCheckCertificateRevocationStatus({
  /// How Network Firewall processes traffic when it determines that the certificate presented by the server in the SSL/TLS connection has a revoked status. See [Checking certificate revocation status](https://docs.aws.amazon.com/network-firewall/latest/developerguide/tls-inspection-certificate-requirements.html#tls-inspection-check-certificate-revocation-status) for details. Valid values: `PASS`, `DROP`, `REJECT`.
  final pulumi.Input<String?>? revokedStatusAction,

  /// How Network Firewall processes traffic when it determines that the certificate presented by the server in the SSL/TLS connection has an unknown status, or a status that cannot be determined for any other reason, including when the service is unable to connect to the OCSP and CRL endpoints for the certificate. See [Checking certificate revocation status](https://docs.aws.amazon.com/network-firewall/latest/developerguide/tls-inspection-certificate-requirements.html#tls-inspection-check-certificate-revocation-status) for details. Valid values: `PASS`, `DROP`, `REJECT`.
  final pulumi.Input<String?>? unknownStatusAction,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'revokedStatusAction': ?revokedStatusAction,
      'unknownStatusAction': ?unknownStatusAction,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      revokedStatusAction: pulumi.decodeOptionalInput(
        map['revokedStatusAction'],
        pulumi.decodeString,
      ),
      unknownStatusAction: pulumi.decodeOptionalInput(
        map['unknownStatusAction'],
        pulumi.decodeString,
      ),
    );
  }
}
