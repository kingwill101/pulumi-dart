// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class ZeroTrustGatewaySettingsSettingsRegionsTlsDecrypt {
  /// Specify whether to inspect encrypted HTTP traffic.
  final pulumi.Input<bool?>? enabled;

  /// Creates a new [ZeroTrustGatewaySettingsSettingsRegionsTlsDecrypt].
  /// [enabled] Specify whether to inspect encrypted HTTP traffic.
  const ZeroTrustGatewaySettingsSettingsRegionsTlsDecrypt({
    this.enabled,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
    };
  }

  factory ZeroTrustGatewaySettingsSettingsRegionsTlsDecrypt.fromMap(Map<String, dynamic> map) {
    return ZeroTrustGatewaySettingsSettingsRegionsTlsDecrypt(
      enabled: (() { final guardedValue = map['enabled']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as bool); })(),
    );
  }
}
