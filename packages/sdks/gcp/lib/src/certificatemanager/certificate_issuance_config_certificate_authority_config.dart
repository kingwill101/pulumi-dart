// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'certificate_issuance_config_certificate_authority_config_certificate_authority_service_config.dart';

class const CertificateIssuanceConfigCertificateAuthorityConfig({
  /// Defines a CertificateAuthorityServiceConfig.
  /// Structure is documented below.
  final pulumi.Input<
    CertificateIssuanceConfigCertificateAuthorityConfigCertificateAuthorityServiceConfig?
  >?
  certificateAuthorityServiceConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateAuthorityServiceConfig':
          ?pulumi.Input.mapOptionalInputValue<
            CertificateIssuanceConfigCertificateAuthorityConfigCertificateAuthorityServiceConfig,
            Map<String, dynamic>
          >(certificateAuthorityServiceConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateAuthorityServiceConfig: pulumi.decodeOptionalObjectInput(
        map['certificateAuthorityServiceConfig'],
        CertificateIssuanceConfigCertificateAuthorityConfigCertificateAuthorityServiceConfig
            .fromMap,
      ),
    );
  }
}
