// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FirewallPolicyDns({
  /// Whether to enable DNS proxy on Firewalls attached to this Firewall Policy? Defaults to `false`.
  final pulumi.Input<bool?>? proxyEnabled,

  /// A list of custom DNS servers' IP addresses.
  final pulumi.Input<List<String>?>? servers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'proxyEnabled': ?proxyEnabled,
      'servers': ?servers,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      proxyEnabled: pulumi.decodeOptionalInput(
        map['proxyEnabled'],
        pulumi.decodeBool,
      ),
      servers: pulumi.decodeOptionalInput(
        map['servers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
