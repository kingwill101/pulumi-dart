// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VmwareAdminClusterProxy({
  /// A comma-separated list of IP addresses, IP address ranges,
  /// host names, and domain names that should not go through the proxy server.
  final pulumi.Input<String?>? noProxy,

  /// The proxy url.
  required final pulumi.Input<String> url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'noProxy': ?noProxy, 'url': url};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      noProxy: pulumi.decodeOptionalInput(map['noProxy'], pulumi.decodeString),
      url: pulumi.decodeInput(map['url'], pulumi.decodeString),
    );
  }
}
