// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// DNS Proxy Settings in Firewall Policy.
class const DnsSettingsResponse({
  /// Enable DNS Proxy on Firewalls attached to the Firewall Policy.
  final pulumi.Input<bool?>? enableProxy,

  /// FQDNs in Network Rules are supported when set to true.
  final pulumi.Input<bool?>? requireProxyForNetworkRules,

  /// List of Custom DNS Servers.
  final pulumi.Input<List<String>?>? servers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableProxy': ?enableProxy,
      'requireProxyForNetworkRules': ?requireProxyForNetworkRules,
      'servers': ?servers,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableProxy: pulumi.decodeOptionalInput(
        map['enableProxy'],
        pulumi.decodeBool,
      ),
      requireProxyForNetworkRules: pulumi.decodeOptionalInput(
        map['requireProxyForNetworkRules'],
        pulumi.decodeBool,
      ),
      servers: pulumi.decodeOptionalInput(
        map['servers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
