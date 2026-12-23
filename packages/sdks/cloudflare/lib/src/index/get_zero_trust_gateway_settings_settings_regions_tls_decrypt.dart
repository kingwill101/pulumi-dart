// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class GetZeroTrustGatewaySettingsSettingsRegionsTlsDecrypt {
  /// Specify whether to inspect encrypted HTTP traffic.
  final pulumi.Input<bool> enabled;

  /// Creates a new [GetZeroTrustGatewaySettingsSettingsRegionsTlsDecrypt].
  /// [enabled] Specify whether to inspect encrypted HTTP traffic.
  const GetZeroTrustGatewaySettingsSettingsRegionsTlsDecrypt({
    required this.enabled,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
    };
  }

  factory GetZeroTrustGatewaySettingsSettingsRegionsTlsDecrypt.fromMap(Map<String, dynamic> map) {
    return GetZeroTrustGatewaySettingsSettingsRegionsTlsDecrypt(
      enabled: pulumi.Input.fromValue(map['enabled'] as bool),
    );
  }
}
