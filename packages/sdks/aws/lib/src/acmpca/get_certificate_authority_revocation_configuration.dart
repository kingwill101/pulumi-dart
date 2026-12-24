// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_certificate_authority_revocation_configuration_crl_configuration.dart';
import 'get_certificate_authority_revocation_configuration_ocsp_configuration.dart';

class const GetCertificateAuthorityRevocationConfiguration({
  /// Nested attribute containing configuration of the certificate revocation list (CRL). See `crlConfiguration` below.
  required final pulumi.Input<
    List<GetCertificateAuthorityRevocationConfigurationCrlConfiguration>
  >
  crlConfigurations,

  /// Nested attribute containing configuration of the Online Certificate Status Protocol (OCSP). See `ocspConfiguration` below.
  required final pulumi.Input<
    List<GetCertificateAuthorityRevocationConfigurationOcspConfiguration>
  >
  ocspConfigurations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'crlConfigurations':
          pulumi.Input.mapInputValue<
            List<
              GetCertificateAuthorityRevocationConfigurationCrlConfiguration
            >,
            List<Map<String, dynamic>>
          >(
            crlConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  GetCertificateAuthorityRevocationConfigurationCrlConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ocspConfigurations':
          pulumi.Input.mapInputValue<
            List<
              GetCertificateAuthorityRevocationConfigurationOcspConfiguration
            >,
            List<Map<String, dynamic>>
          >(
            ocspConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  GetCertificateAuthorityRevocationConfigurationOcspConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      crlConfigurations: pulumi.decodeInput(
        map['crlConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCertificateAuthorityRevocationConfigurationCrlConfiguration
              .fromMap,
        ),
      ),
      ocspConfigurations: pulumi.decodeInput(
        map['ocspConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCertificateAuthorityRevocationConfigurationOcspConfiguration
              .fromMap,
        ),
      ),
    );
  }
}
