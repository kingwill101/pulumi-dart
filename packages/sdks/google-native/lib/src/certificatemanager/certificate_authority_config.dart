// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'certificate_authority_service_config.dart';

/// The CA that issues the workload certificate. It includes CA address, type, authentication to CA service, etc.
class const CertificateAuthorityConfig({
  /// Defines a CertificateAuthorityServiceConfig.
  final pulumi.Input<CertificateAuthorityServiceConfig?>?
  certificateAuthorityServiceConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateAuthorityServiceConfig':
          ?pulumi.Input.mapOptionalInputValue<
            CertificateAuthorityServiceConfig,
            Map<String, dynamic>
          >(certificateAuthorityServiceConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateAuthorityServiceConfig: pulumi.decodeOptionalObjectInput(
        map['certificateAuthorityServiceConfig'],
        CertificateAuthorityServiceConfig.fromMap,
      ),
    );
  }
}
