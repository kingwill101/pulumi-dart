// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'key_vault_certificate_source_parameters_response.dart';

/// Defines the certificate source parameters using user's keyvault certificate for enabling SSL.
class const UserManagedHttpsParametersResponse({
  /// Defines the source of the SSL certificate.
  /// Expected value is 'AzureKeyVault'.
  required final pulumi.Input<String> certificateSource,

  /// Defines the certificate source parameters using user's keyvault certificate for enabling SSL.
  required final pulumi.Input<KeyVaultCertificateSourceParametersResponse>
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
            KeyVaultCertificateSourceParametersResponse,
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
        KeyVaultCertificateSourceParametersResponse.fromMap,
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
