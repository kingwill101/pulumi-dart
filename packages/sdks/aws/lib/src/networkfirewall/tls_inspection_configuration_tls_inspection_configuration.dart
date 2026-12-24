// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'tls_inspection_configuration_tls_inspection_configuration_server_certificate_configuration.dart';

class const TlsInspectionConfigurationTlsInspectionConfiguration({
  /// Server certificate configurations that are associated with the TLS configuration. Detailed below.
  required final pulumi.Input<
    TlsInspectionConfigurationTlsInspectionConfigurationServerCertificateConfiguration
  >
  serverCertificateConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'serverCertificateConfiguration':
          pulumi.Input.mapInputValue<
            TlsInspectionConfigurationTlsInspectionConfigurationServerCertificateConfiguration,
            Map<String, dynamic>
          >(serverCertificateConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      serverCertificateConfiguration: pulumi.decodeObjectInput(
        map['serverCertificateConfiguration'],
        TlsInspectionConfigurationTlsInspectionConfigurationServerCertificateConfiguration
            .fromMap,
      ),
    );
  }
}
