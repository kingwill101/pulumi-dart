// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ipaddress_response.dart';

/// DNS Proxy settings for Firewall
class const DNSSettingsResponse({
  /// List of IPs associated with the Firewall
  final pulumi.Input<List<IPAddressResponse>?>? dnsServers,

  /// Enable DNS proxy, disabled by default
  final pulumi.Input<String?>? enableDnsProxy,

  /// Enabled DNS proxy type, disabled by default
  final pulumi.Input<String?>? enabledDnsType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dnsServers':
          ?pulumi.Input.mapOptionalInputValue<
            List<IPAddressResponse>,
            List<Map<String, dynamic>>
          >(
            dnsServers,
            (value) =>
                pulumi.Input.encodeList<
                  IPAddressResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'enableDnsProxy': ?enableDnsProxy,
      'enabledDnsType': ?enabledDnsType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dnsServers: pulumi.decodeOptionalInput(
        map['dnsServers'],
        (value) => pulumi.decodeObjectList(value, IPAddressResponse.fromMap),
      ),
      enableDnsProxy: pulumi.decodeOptionalInput(
        map['enableDnsProxy'],
        pulumi.decodeString,
      ),
      enabledDnsType: pulumi.decodeOptionalInput(
        map['enabledDnsType'],
        pulumi.decodeString,
      ),
    );
  }
}
