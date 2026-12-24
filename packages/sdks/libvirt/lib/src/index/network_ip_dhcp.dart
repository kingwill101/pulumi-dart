// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_ip_dhcp_bootp.dart';
import 'network_ip_dhcp_host.dart';
import 'network_ip_dhcp_range.dart';

class const NetworkIpDhcp({
  /// Configures BOOTP settings for the DHCP configuration.
  final pulumi.Input<List<NetworkIpDhcpBootp>?>? bootps,

  /// Configures host entries for DHCP clients within the network.
  final pulumi.Input<List<NetworkIpDhcpHost>?>? hosts,

  /// Represents the DHCP range for IP addresses to be allocated.
  final pulumi.Input<List<NetworkIpDhcpRange>?>? ranges,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bootps':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkIpDhcpBootp>,
            List<Map<String, dynamic>>
          >(
            bootps,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkIpDhcpBootp,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'hosts':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkIpDhcpHost>,
            List<Map<String, dynamic>>
          >(
            hosts,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkIpDhcpHost,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ranges':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkIpDhcpRange>,
            List<Map<String, dynamic>>
          >(
            ranges,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkIpDhcpRange,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bootps: pulumi.decodeOptionalInput(
        map['bootps'],
        (value) => pulumi.decodeObjectList(value, NetworkIpDhcpBootp.fromMap),
      ),
      hosts: pulumi.decodeOptionalInput(
        map['hosts'],
        (value) => pulumi.decodeObjectList(value, NetworkIpDhcpHost.fromMap),
      ),
      ranges: pulumi.decodeOptionalInput(
        map['ranges'],
        (value) => pulumi.decodeObjectList(value, NetworkIpDhcpRange.fromMap),
      ),
    );
  }
}
