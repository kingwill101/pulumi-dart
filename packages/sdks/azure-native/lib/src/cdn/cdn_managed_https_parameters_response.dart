// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cdn_certificate_source_parameters_response.dart';

/// Defines the certificate source parameters using CDN managed certificate for enabling SSL.
class const CdnManagedHttpsParametersResponse({
  /// Defines the source of the SSL certificate.
  /// Expected value is 'Cdn'.
  required final pulumi.Input<String> certificateSource,

  /// Defines the certificate source parameters using CDN managed certificate for enabling SSL.
  required final pulumi.Input<CdnCertificateSourceParametersResponse>
  certificateSourceParameters,

  /// TLS protocol version that will be used for Https
  final pulumi.Input<String?>? minimumTlsVersion,

  /// Defines the TLS extension protocol that is used for secure delivery.
  required final pulumi.Input<String> protocolType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateSource': certificateSource,
      'certificateSourceParameters':
          pulumi.Input.mapInputValue<
            CdnCertificateSourceParametersResponse,
            Map<String, dynamic>
          >(certificateSourceParameters, (value) => value.toMap()),
      'minimumTlsVersion': ?minimumTlsVersion,
      'protocolType': protocolType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateSource: pulumi.decodeInput(
        map['certificateSource'],
        pulumi.decodeString,
      ),
      certificateSourceParameters: pulumi.decodeObjectInput(
        map['certificateSourceParameters'],
        CdnCertificateSourceParametersResponse.fromMap,
      ),
      minimumTlsVersion: pulumi.decodeOptionalInput(
        map['minimumTlsVersion'],
        pulumi.decodeString,
      ),
      protocolType: pulumi.decodeInput(
        map['protocolType'],
        pulumi.decodeString,
      ),
    );
  }
}
