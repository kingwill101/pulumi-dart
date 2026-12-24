// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'magic_transit_site_lan_static_addressing_dhcp_server_dhcp_option.dart';

class const MagicTransitSiteLanStaticAddressingDhcpServer({
  /// Optional list of custom DHCP options to include in DHCP responses. Only valid when DHCP server is enabled.
  final pulumi.Input<
    List<MagicTransitSiteLanStaticAddressingDhcpServerDhcpOption>?
  >?
  dhcpOptions,

  /// A valid IPv4 address.
  final pulumi.Input<String?>? dhcpPoolEnd,

  /// A valid IPv4 address.
  final pulumi.Input<String?>? dhcpPoolStart,

  /// A valid IPv4 address.
  final pulumi.Input<String?>? dnsServer,
  final pulumi.Input<List<String>?>? dnsServers,

  /// Mapping of MAC addresses to IP addresses
  final pulumi.Input<Map<String, String>?>? reservations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dhcpOptions':
          ?pulumi.Input.mapOptionalInputValue<
            List<MagicTransitSiteLanStaticAddressingDhcpServerDhcpOption>,
            List<Map<String, dynamic>>
          >(
            dhcpOptions,
            (value) =>
                pulumi.Input.encodeList<
                  MagicTransitSiteLanStaticAddressingDhcpServerDhcpOption,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dhcpPoolEnd': ?dhcpPoolEnd,
      'dhcpPoolStart': ?dhcpPoolStart,
      'dnsServer': ?dnsServer,
      'dnsServers': ?dnsServers,
      'reservations': ?reservations,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dhcpOptions: pulumi.decodeOptionalInput(
        map['dhcpOptions'],
        (value) => pulumi.decodeObjectList(
          value,
          MagicTransitSiteLanStaticAddressingDhcpServerDhcpOption.fromMap,
        ),
      ),
      dhcpPoolEnd: pulumi.decodeOptionalInput(
        map['dhcpPoolEnd'],
        pulumi.decodeString,
      ),
      dhcpPoolStart: pulumi.decodeOptionalInput(
        map['dhcpPoolStart'],
        pulumi.decodeString,
      ),
      dnsServer: pulumi.decodeOptionalInput(
        map['dnsServer'],
        pulumi.decodeString,
      ),
      dnsServers: pulumi.decodeOptionalInput(
        map['dnsServers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      reservations: pulumi.decodeOptionalInput(
        map['reservations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
