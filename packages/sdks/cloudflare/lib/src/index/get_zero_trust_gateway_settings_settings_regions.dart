// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'get_zero_trust_gateway_settings_settings_regions_certificate.dart';
import 'get_zero_trust_gateway_settings_settings_regions_tls_decrypt.dart';

class GetZeroTrustGatewaySettingsSettingsRegions {
  /// Specify certificate settings for Gateway TLS interception. If unset, the Cloudflare Root CA handles interception.
  final pulumi.Input<GetZeroTrustGatewaySettingsSettingsRegionsCertificate> certificate;
  /// Specify whether to inspect encrypted HTTP traffic.
  final pulumi.Input<GetZeroTrustGatewaySettingsSettingsRegionsTlsDecrypt> tlsDecrypt;

  /// Creates a new [GetZeroTrustGatewaySettingsSettingsRegions].
  /// [certificate] Specify certificate settings for Gateway TLS interception. If unset, the Cloudflare Root CA handles interception.
  /// [tlsDecrypt] Specify whether to inspect encrypted HTTP traffic.
  const GetZeroTrustGatewaySettingsSettingsRegions({
    required this.certificate,
    required this.tlsDecrypt,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificate': pulumi.Input.mapInputValue<GetZeroTrustGatewaySettingsSettingsRegionsCertificate, Map<String, dynamic>>(certificate, (value) => value.toMap()),
      'tlsDecrypt': pulumi.Input.mapInputValue<GetZeroTrustGatewaySettingsSettingsRegionsTlsDecrypt, Map<String, dynamic>>(tlsDecrypt, (value) => value.toMap()),
    };
  }

  factory GetZeroTrustGatewaySettingsSettingsRegions.fromMap(Map<String, dynamic> map) {
    return GetZeroTrustGatewaySettingsSettingsRegions(
      certificate: pulumi.Input.fromValue(GetZeroTrustGatewaySettingsSettingsRegionsCertificate.fromMap((map['certificate']! as Map).cast<String, dynamic>())),
      tlsDecrypt: pulumi.Input.fromValue(GetZeroTrustGatewaySettingsSettingsRegionsTlsDecrypt.fromMap((map['tlsDecrypt']! as Map).cast<String, dynamic>())),
    );
  }
}
