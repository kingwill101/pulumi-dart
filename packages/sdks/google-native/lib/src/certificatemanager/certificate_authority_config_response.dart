// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'certificate_authority_service_config_response.dart';

/// The CA that issues the workload certificate. It includes CA address, type, authentication to CA service, etc.
class const CertificateAuthorityConfigResponse({
  /// Defines a CertificateAuthorityServiceConfig.
  required final pulumi.Input<CertificateAuthorityServiceConfigResponse>
  certificateAuthorityServiceConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateAuthorityServiceConfig':
          pulumi.Input.mapInputValue<
            CertificateAuthorityServiceConfigResponse,
            Map<String, dynamic>
          >(certificateAuthorityServiceConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateAuthorityServiceConfig: pulumi.decodeObjectInput(
        map['certificateAuthorityServiceConfig'],
        CertificateAuthorityServiceConfigResponse.fromMap,
      ),
    );
  }
}
