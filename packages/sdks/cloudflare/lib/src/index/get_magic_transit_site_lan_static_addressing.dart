// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_magic_transit_site_lan_static_addressing_dhcp_relay.dart';
import 'get_magic_transit_site_lan_static_addressing_dhcp_server.dart';

class const GetMagicTransitSiteLanStaticAddressing({
  /// A valid CIDR notation representing an IP range.
  required final pulumi.Input<String> address,
  required final pulumi.Input<GetMagicTransitSiteLanStaticAddressingDhcpRelay>
  dhcpRelay,
  required final pulumi.Input<GetMagicTransitSiteLanStaticAddressingDhcpServer>
  dhcpServer,

  /// A valid CIDR notation representing an IP range.
  required final pulumi.Input<String> secondaryAddress,

  /// A valid CIDR notation representing an IP range.
  required final pulumi.Input<String> virtualAddress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'address': address,
      'dhcpRelay':
          pulumi.Input.mapInputValue<
            GetMagicTransitSiteLanStaticAddressingDhcpRelay,
            Map<String, dynamic>
          >(dhcpRelay, (value) => value.toMap()),
      'dhcpServer':
          pulumi.Input.mapInputValue<
            GetMagicTransitSiteLanStaticAddressingDhcpServer,
            Map<String, dynamic>
          >(dhcpServer, (value) => value.toMap()),
      'secondaryAddress': secondaryAddress,
      'virtualAddress': virtualAddress,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address: pulumi.decodeInput(map['address'], pulumi.decodeString),
      dhcpRelay: pulumi.decodeObjectInput(
        map['dhcpRelay'],
        GetMagicTransitSiteLanStaticAddressingDhcpRelay.fromMap,
      ),
      dhcpServer: pulumi.decodeObjectInput(
        map['dhcpServer'],
        GetMagicTransitSiteLanStaticAddressingDhcpServer.fromMap,
      ),
      secondaryAddress: pulumi.decodeInput(
        map['secondaryAddress'],
        pulumi.decodeString,
      ),
      virtualAddress: pulumi.decodeInput(
        map['virtualAddress'],
        pulumi.decodeString,
      ),
    );
  }
}
