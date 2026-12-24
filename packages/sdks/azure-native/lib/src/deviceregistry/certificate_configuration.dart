// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'certificate_authority_configuration.dart';
import 'leaf_certificate_configuration.dart';

/// The certificate configuration.
class const CertificateConfiguration({
  /// The configuration to set up an ICA.
  required final pulumi.Input<CertificateAuthorityConfiguration>
  certificateAuthorityConfiguration,

  /// The leaf certificate configuration.
  required final pulumi.Input<LeafCertificateConfiguration>
  leafCertificateConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateAuthorityConfiguration':
          pulumi.Input.mapInputValue<
            CertificateAuthorityConfiguration,
            Map<String, dynamic>
          >(certificateAuthorityConfiguration, (value) => value.toMap()),
      'leafCertificateConfiguration':
          pulumi.Input.mapInputValue<
            LeafCertificateConfiguration,
            Map<String, dynamic>
          >(leafCertificateConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateAuthorityConfiguration: pulumi.decodeObjectInput(
        map['certificateAuthorityConfiguration'],
        CertificateAuthorityConfiguration.fromMap,
      ),
      leafCertificateConfiguration: pulumi.decodeObjectInput(
        map['leafCertificateConfiguration'],
        LeafCertificateConfiguration.fromMap,
      ),
    );
  }
}
