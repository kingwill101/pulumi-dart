// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Cluster HTTP proxy configuration.
class const ManagedClusterHTTPProxyConfigResponse({
  /// The HTTP proxy server endpoint to use.
  final pulumi.Input<String?>? httpProxy,

  /// The HTTPS proxy server endpoint to use.
  final pulumi.Input<String?>? httpsProxy,

  /// The endpoints that should not go through proxy.
  final pulumi.Input<List<String>?>? noProxy,

  /// Alternative CA cert to use for connecting to proxy servers.
  final pulumi.Input<String?>? trustedCa,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'httpProxy': ?httpProxy,
      'httpsProxy': ?httpsProxy,
      'noProxy': ?noProxy,
      'trustedCa': ?trustedCa,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      httpProxy: pulumi.decodeOptionalInput(
        map['httpProxy'],
        pulumi.decodeString,
      ),
      httpsProxy: pulumi.decodeOptionalInput(
        map['httpsProxy'],
        pulumi.decodeString,
      ),
      noProxy: pulumi.decodeOptionalInput(
        map['noProxy'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      trustedCa: pulumi.decodeOptionalInput(
        map['trustedCa'],
        pulumi.decodeString,
      ),
    );
  }
}
