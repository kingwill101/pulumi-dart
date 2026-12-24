// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BareMetalAdminClusterProxy({
  /// A list of IPs, hostnames, and domains that should skip the proxy.
  /// For example: ["127.0.0.1", "example.com", ".corp", "localhost"].
  final pulumi.Input<List<String>?>? noProxies,

  /// Specifies the address of your proxy server.
  /// For Example: http://domain
  /// WARNING: Do not provide credentials in the format
  /// of http://(username:password@)domain these will be rejected by the server.
  required final pulumi.Input<String> uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'noProxies': ?noProxies, 'uri': uri};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      noProxies: pulumi.decodeOptionalInput(
        map['noProxies'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      uri: pulumi.decodeInput(map['uri'], pulumi.decodeString),
    );
  }
}
