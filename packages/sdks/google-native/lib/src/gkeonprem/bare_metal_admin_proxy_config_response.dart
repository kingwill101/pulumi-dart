// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// BareMetalAdminProxyConfig specifies the cluster proxy configuration.
class const BareMetalAdminProxyConfigResponse({
  /// A list of IPs, hostnames, and domains that should skip the proxy. Examples: ["127.0.0.1", "example.com", ".corp", "localhost"].
  required final pulumi.Input<List<String>> noProxy,

  /// Specifies the address of your proxy server. Examples: `http://domain` WARNING: Do not provide credentials in the format `http://(username:password@)domain` these will be rejected by the server.
  required final pulumi.Input<String> uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'noProxy': noProxy, 'uri': uri};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      noProxy: pulumi.decodeInput(
        map['noProxy'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      uri: pulumi.decodeInput(map['uri'], pulumi.decodeString),
    );
  }
}
