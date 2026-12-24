// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_gateway_settings_settings_regions_certificate.dart';
import 'zero_trust_gateway_settings_settings_regions_tls_decrypt.dart';

class const ZeroTrustGatewaySettingsSettingsRegions({
  /// Specify certificate settings for Gateway TLS interception. If unset, the Cloudflare Root CA handles interception.
  final pulumi.Input<ZeroTrustGatewaySettingsSettingsRegionsCertificate?>?
  certificate,

  /// Specify whether to inspect encrypted HTTP traffic.
  final pulumi.Input<ZeroTrustGatewaySettingsSettingsRegionsTlsDecrypt?>?
  tlsDecrypt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificate':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustGatewaySettingsSettingsRegionsCertificate,
            Map<String, dynamic>
          >(certificate, (value) => value.toMap()),
      'tlsDecrypt':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustGatewaySettingsSettingsRegionsTlsDecrypt,
            Map<String, dynamic>
          >(tlsDecrypt, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificate: pulumi.decodeOptionalObjectInput(
        map['certificate'],
        ZeroTrustGatewaySettingsSettingsRegionsCertificate.fromMap,
      ),
      tlsDecrypt: pulumi.decodeOptionalObjectInput(
        map['tlsDecrypt'],
        ZeroTrustGatewaySettingsSettingsRegionsTlsDecrypt.fromMap,
      ),
    );
  }
}
