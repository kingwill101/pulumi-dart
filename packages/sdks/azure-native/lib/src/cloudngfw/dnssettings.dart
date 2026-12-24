// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ipaddress.dart';

/// DNS Proxy settings for Firewall
class const DNSSettings({
  /// List of IPs associated with the Firewall
  final pulumi.Input<List<IPAddress>?>? dnsServers,

  /// Enable DNS proxy, disabled by default
  final pulumi.Input<dynamic>? enableDnsProxy,

  /// Enabled DNS proxy type, disabled by default
  final pulumi.Input<dynamic>? enabledDnsType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dnsServers':
          ?pulumi.Input.mapOptionalInputValue<
            List<IPAddress>,
            List<Map<String, dynamic>>
          >(
            dnsServers,
            (value) => pulumi.Input.encodeList<IPAddress, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'enableDnsProxy': ?enableDnsProxy,
      'enabledDnsType': ?enabledDnsType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dnsServers: pulumi.decodeOptionalInput(
        map['dnsServers'],
        (value) => pulumi.decodeObjectList(value, IPAddress.fromMap),
      ),
      enableDnsProxy: pulumi.decodeOptionalInput(
        map['enableDnsProxy'],
        (value) => value,
      ),
      enabledDnsType: pulumi.decodeOptionalInput(
        map['enabledDnsType'],
        (value) => value,
      ),
    );
  }
}
