// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'certificate_authority_configuration_response.dart';
import 'leaf_certificate_configuration_response.dart';

/// The certificate configuration.
class const CertificateConfigurationResponse({
  /// The configuration to set up an ICA.
  required final pulumi.Input<CertificateAuthorityConfigurationResponse>
  certificateAuthorityConfiguration,

  /// The leaf certificate configuration.
  required final pulumi.Input<LeafCertificateConfigurationResponse>
  leafCertificateConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateAuthorityConfiguration':
          pulumi.Input.mapInputValue<
            CertificateAuthorityConfigurationResponse,
            Map<String, dynamic>
          >(certificateAuthorityConfiguration, (value) => value.toMap()),
      'leafCertificateConfiguration':
          pulumi.Input.mapInputValue<
            LeafCertificateConfigurationResponse,
            Map<String, dynamic>
          >(leafCertificateConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateAuthorityConfiguration: pulumi.decodeObjectInput(
        map['certificateAuthorityConfiguration'],
        CertificateAuthorityConfigurationResponse.fromMap,
      ),
      leafCertificateConfiguration: pulumi.decodeObjectInput(
        map['leafCertificateConfiguration'],
        LeafCertificateConfigurationResponse.fromMap,
      ),
    );
  }
}
