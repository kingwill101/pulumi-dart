// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'tls_inspection_configuration_tls_inspection_configuration_server_certificate_configuration_check_certificate_revocation_status.dart';
import 'tls_inspection_configuration_tls_inspection_configuration_server_certificate_configuration_scope.dart';
import 'tls_inspection_configuration_tls_inspection_configuration_server_certificate_configuration_server_certificate.dart';

class const TlsInspectionConfigurationTlsInspectionConfigurationServerCertificateConfiguration({
  /// ARN of the imported certificate authority (CA) certificate within Certificate Manager (ACM) to use for outbound SSL/TLS inspection. See [Using SSL/TLS certificates with TLS inspection configurations](https://docs.aws.amazon.com/network-firewall/latest/developerguide/tls-inspection-certificate-requirements.html) for limitations on CA certificates.
  final pulumi.Input<String?>? certificateAuthorityArn,

  /// Check Certificate Revocation Status block. Detailed below.
  final pulumi.Input<
    TlsInspectionConfigurationTlsInspectionConfigurationServerCertificateConfigurationCheckCertificateRevocationStatus?
  >?
  checkCertificateRevocationStatus,

  /// Scope block. Detailed below.
  required final pulumi.Input<
    List<
      TlsInspectionConfigurationTlsInspectionConfigurationServerCertificateConfigurationScope
    >
  >
  scopes,

  /// Server certificates to use for inbound SSL/TLS inspection. See [Using SSL/TLS certificates with TLS inspection configurations](https://docs.aws.amazon.com/network-firewall/latest/developerguide/tls-inspection-certificate-requirements.html).
  final pulumi.Input<
    List<
      TlsInspectionConfigurationTlsInspectionConfigurationServerCertificateConfigurationServerCertificate
    >?
  >?
  serverCertificates,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateAuthorityArn': ?certificateAuthorityArn,
      'checkCertificateRevocationStatus':
          ?pulumi.Input.mapOptionalInputValue<
            TlsInspectionConfigurationTlsInspectionConfigurationServerCertificateConfigurationCheckCertificateRevocationStatus,
            Map<String, dynamic>
          >(checkCertificateRevocationStatus, (value) => value.toMap()),
      'scopes':
          pulumi.Input.mapInputValue<
            List<
              TlsInspectionConfigurationTlsInspectionConfigurationServerCertificateConfigurationScope
            >,
            List<Map<String, dynamic>>
          >(
            scopes,
            (value) =>
                pulumi.Input.encodeList<
                  TlsInspectionConfigurationTlsInspectionConfigurationServerCertificateConfigurationScope,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'serverCertificates':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              TlsInspectionConfigurationTlsInspectionConfigurationServerCertificateConfigurationServerCertificate
            >,
            List<Map<String, dynamic>>
          >(
            serverCertificates,
            (value) =>
                pulumi.Input.encodeList<
                  TlsInspectionConfigurationTlsInspectionConfigurationServerCertificateConfigurationServerCertificate,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateAuthorityArn: pulumi.decodeOptionalInput(
        map['certificateAuthorityArn'],
        pulumi.decodeString,
      ),
      checkCertificateRevocationStatus: pulumi.decodeOptionalObjectInput(
        map['checkCertificateRevocationStatus'],
        TlsInspectionConfigurationTlsInspectionConfigurationServerCertificateConfigurationCheckCertificateRevocationStatus
            .fromMap,
      ),
      scopes: pulumi.decodeInput(
        map['scopes'],
        (value) => pulumi.decodeObjectList(
          value,
          TlsInspectionConfigurationTlsInspectionConfigurationServerCertificateConfigurationScope
              .fromMap,
        ),
      ),
      serverCertificates: pulumi.decodeOptionalInput(
        map['serverCertificates'],
        (value) => pulumi.decodeObjectList(
          value,
          TlsInspectionConfigurationTlsInspectionConfigurationServerCertificateConfigurationServerCertificate
              .fromMap,
        ),
      ),
    );
  }
}
