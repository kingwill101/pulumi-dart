// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_gateway_settings_settings_regions_certificate.dart';
import 'get_zero_trust_gateway_settings_settings_regions_tls_decrypt.dart';

class const GetZeroTrustGatewaySettingsSettingsRegions({
  /// Specify certificate settings for Gateway TLS interception. If unset, the Cloudflare Root CA handles interception.
  required final pulumi.Input<
    GetZeroTrustGatewaySettingsSettingsRegionsCertificate
  >
  certificate,

  /// Specify whether to inspect encrypted HTTP traffic.
  required final pulumi.Input<
    GetZeroTrustGatewaySettingsSettingsRegionsTlsDecrypt
  >
  tlsDecrypt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificate':
          pulumi.Input.mapInputValue<
            GetZeroTrustGatewaySettingsSettingsRegionsCertificate,
            Map<String, dynamic>
          >(certificate, (value) => value.toMap()),
      'tlsDecrypt':
          pulumi.Input.mapInputValue<
            GetZeroTrustGatewaySettingsSettingsRegionsTlsDecrypt,
            Map<String, dynamic>
          >(tlsDecrypt, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificate: pulumi.decodeObjectInput(
        map['certificate'],
        GetZeroTrustGatewaySettingsSettingsRegionsCertificate.fromMap,
      ),
      tlsDecrypt: pulumi.decodeObjectInput(
        map['tlsDecrypt'],
        GetZeroTrustGatewaySettingsSettingsRegionsTlsDecrypt.fromMap,
      ),
    );
  }
}
