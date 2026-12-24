// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'key_vault_certificate_source_parameters_vault_response.dart';

/// Https settings for a domain
class const CustomHttpsConfigurationResponse({
  /// Defines the source of the SSL certificate
  required final pulumi.Input<String> certificateSource,

  /// Defines the type of the certificate used for secure connections to a frontendEndpoint
  final pulumi.Input<String?>? certificateType,

  /// The minimum TLS version required from the clients to establish an SSL handshake with Front Door.
  required final pulumi.Input<String> minimumTlsVersion,

  /// Defines the TLS extension protocol that is used for secure delivery
  required final pulumi.Input<String> protocolType,

  /// The name of the Key Vault secret representing the full certificate PFX
  final pulumi.Input<String?>? secretName,

  /// The version of the Key Vault secret representing the full certificate PFX
  final pulumi.Input<String?>? secretVersion,

  /// The Key Vault containing the SSL certificate
  final pulumi.Input<KeyVaultCertificateSourceParametersVaultResponse?>? vault,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateSource': certificateSource,
      'certificateType': ?certificateType,
      'minimumTlsVersion': minimumTlsVersion,
      'protocolType': protocolType,
      'secretName': ?secretName,
      'secretVersion': ?secretVersion,
      'vault':
          ?pulumi.Input.mapOptionalInputValue<
            KeyVaultCertificateSourceParametersVaultResponse,
            Map<String, dynamic>
          >(vault, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateSource: pulumi.decodeInput(
        map['certificateSource'],
        pulumi.decodeString,
      ),
      certificateType: pulumi.decodeOptionalInput(
        map['certificateType'],
        pulumi.decodeString,
      ),
      minimumTlsVersion: pulumi.decodeInput(
        map['minimumTlsVersion'],
        pulumi.decodeString,
      ),
      protocolType: pulumi.decodeInput(
        map['protocolType'],
        pulumi.decodeString,
      ),
      secretName: pulumi.decodeOptionalInput(
        map['secretName'],
        pulumi.decodeString,
      ),
      secretVersion: pulumi.decodeOptionalInput(
        map['secretVersion'],
        pulumi.decodeString,
      ),
      vault: pulumi.decodeOptionalObjectInput(
        map['vault'],
        KeyVaultCertificateSourceParametersVaultResponse.fromMap,
      ),
    );
  }
}
