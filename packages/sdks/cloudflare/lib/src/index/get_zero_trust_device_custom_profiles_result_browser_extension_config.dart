// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustDeviceCustomProfilesResultBrowserExtensionConfig({
  /// Whether the user may disable the browser extension proxy.
  /// Available values: "unlocked", "locked".
  required final pulumi.Input<String> proxyControl,

  /// Whether the browser extension proxy is active.
  required final pulumi.Input<bool> proxyEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'proxyControl': proxyControl,
      'proxyEnabled': proxyEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      proxyControl: pulumi.decodeInput(
        map['proxyControl'],
        pulumi.decodeString,
      ),
      proxyEnabled: pulumi.decodeInput(map['proxyEnabled'], pulumi.decodeBool),
    );
  }
}
