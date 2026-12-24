// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'magic_transit_site_lan_static_addressing_dhcp_relay.dart';
import 'magic_transit_site_lan_static_addressing_dhcp_server.dart';

class const MagicTransitSiteLanStaticAddressing({
  /// A valid CIDR notation representing an IP range.
  required final pulumi.Input<String> address,
  final pulumi.Input<MagicTransitSiteLanStaticAddressingDhcpRelay?>? dhcpRelay,
  final pulumi.Input<MagicTransitSiteLanStaticAddressingDhcpServer?>?
  dhcpServer,

  /// A valid CIDR notation representing an IP range.
  final pulumi.Input<String?>? secondaryAddress,

  /// A valid CIDR notation representing an IP range.
  final pulumi.Input<String?>? virtualAddress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'address': address,
      'dhcpRelay':
          ?pulumi.Input.mapOptionalInputValue<
            MagicTransitSiteLanStaticAddressingDhcpRelay,
            Map<String, dynamic>
          >(dhcpRelay, (value) => value.toMap()),
      'dhcpServer':
          ?pulumi.Input.mapOptionalInputValue<
            MagicTransitSiteLanStaticAddressingDhcpServer,
            Map<String, dynamic>
          >(dhcpServer, (value) => value.toMap()),
      'secondaryAddress': ?secondaryAddress,
      'virtualAddress': ?virtualAddress,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address: pulumi.decodeInput(map['address'], pulumi.decodeString),
      dhcpRelay: pulumi.decodeOptionalObjectInput(
        map['dhcpRelay'],
        MagicTransitSiteLanStaticAddressingDhcpRelay.fromMap,
      ),
      dhcpServer: pulumi.decodeOptionalObjectInput(
        map['dhcpServer'],
        MagicTransitSiteLanStaticAddressingDhcpServer.fromMap,
      ),
      secondaryAddress: pulumi.decodeOptionalInput(
        map['secondaryAddress'],
        pulumi.decodeString,
      ),
      virtualAddress: pulumi.decodeOptionalInput(
        map['virtualAddress'],
        pulumi.decodeString,
      ),
    );
  }
}
