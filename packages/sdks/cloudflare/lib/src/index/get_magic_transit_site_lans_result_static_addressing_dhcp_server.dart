// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_magic_transit_site_lans_result_static_addressing_dhcp_server_dhcp_option.dart';

class const GetMagicTransitSiteLansResultStaticAddressingDhcpServer({
  /// Optional list of custom DHCP options to include in DHCP responses. Only valid when DHCP server is enabled.
  required final pulumi.Input<
    List<GetMagicTransitSiteLansResultStaticAddressingDhcpServerDhcpOption>
  >
  dhcpOptions,

  /// A valid IPv4 address.
  required final pulumi.Input<String> dhcpPoolEnd,

  /// A valid IPv4 address.
  required final pulumi.Input<String> dhcpPoolStart,

  /// A valid IPv4 address.
  required final pulumi.Input<String> dnsServer,
  required final pulumi.Input<List<String>> dnsServers,

  /// Mapping of MAC addresses to IP addresses
  required final pulumi.Input<Map<String, String>> reservations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dhcpOptions':
          pulumi.Input.mapInputValue<
            List<
              GetMagicTransitSiteLansResultStaticAddressingDhcpServerDhcpOption
            >,
            List<Map<String, dynamic>>
          >(
            dhcpOptions,
            (value) =>
                pulumi.Input.encodeList<
                  GetMagicTransitSiteLansResultStaticAddressingDhcpServerDhcpOption,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dhcpPoolEnd': dhcpPoolEnd,
      'dhcpPoolStart': dhcpPoolStart,
      'dnsServer': dnsServer,
      'dnsServers': dnsServers,
      'reservations': reservations,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dhcpOptions: pulumi.decodeInput(
        map['dhcpOptions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetMagicTransitSiteLansResultStaticAddressingDhcpServerDhcpOption
              .fromMap,
        ),
      ),
      dhcpPoolEnd: pulumi.decodeInput(map['dhcpPoolEnd'], pulumi.decodeString),
      dhcpPoolStart: pulumi.decodeInput(
        map['dhcpPoolStart'],
        pulumi.decodeString,
      ),
      dnsServer: pulumi.decodeInput(map['dnsServer'], pulumi.decodeString),
      dnsServers: pulumi.decodeInput(
        map['dnsServers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      reservations: pulumi.decodeInput(
        map['reservations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
