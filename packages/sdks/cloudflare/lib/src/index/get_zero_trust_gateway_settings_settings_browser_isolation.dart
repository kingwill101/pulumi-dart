// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustGatewaySettingsSettingsBrowserIsolation({
  /// Specify whether to enable non-identity onramp support for Browser Isolation.
  required final pulumi.Input<bool> nonIdentityEnabled,

  /// Specify whether to enable Clientless Browser Isolation.
  required final pulumi.Input<bool> urlBrowserIsolationEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nonIdentityEnabled': nonIdentityEnabled,
      'urlBrowserIsolationEnabled': urlBrowserIsolationEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nonIdentityEnabled: pulumi.decodeInput(
        map['nonIdentityEnabled'],
        pulumi.decodeBool,
      ),
      urlBrowserIsolationEnabled: pulumi.decodeInput(
        map['urlBrowserIsolationEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
