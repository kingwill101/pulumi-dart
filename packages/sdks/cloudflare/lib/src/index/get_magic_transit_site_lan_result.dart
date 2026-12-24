// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_magic_transit_site_lan_nat.dart';
import 'get_magic_transit_site_lan_remote_subnet.dart';
import 'get_magic_transit_site_lan_routed_subnet.dart';
import 'get_magic_transit_site_lan_static_addressing.dart';

/// Result data returned by getMagicTransitSiteLan.
class const GetMagicTransitSiteLanResult({
  /// Identifier
  final String? accountId,
  final int? bondId,

  /// mark true to use this LAN for HA probing. only works for site with HA turned on. only one LAN can be set as the ha_link.
  final bool? haLink,

  /// Identifier
  final String? id,

  /// mark true to use this LAN for source-based breakout traffic
  final bool? isBreakout,

  /// mark true to use this LAN for source-based prioritized traffic
  final bool? isPrioritized,

  /// Identifier
  final String? lanId,
  final String? name,
  final GetMagicTransitSiteLanNat? nat,
  final int? physport,
  final List<GetMagicTransitSiteLanRemoteSubnet>? remoteSubnets,
  final List<GetMagicTransitSiteLanRoutedSubnet>? routedSubnets,

  /// Identifier
  final String? siteId,

  /// If the site is not configured in high availability mode, this configuration is optional (if omitted, use DHCP). However, if in high availability mode, static*address is required along with secondary and virtual address.
  final GetMagicTransitSiteLanStaticAddressing? staticAddressing,

  /// VLAN ID. Use zero for untagged.
  final int? vlanTag,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'bondId': ?bondId,
      'haLink': ?haLink,
      'id': ?id,
      'isBreakout': ?isBreakout,
      'isPrioritized': ?isPrioritized,
      'lanId': ?lanId,
      'name': ?name,
      'nat': ?nat?.toMap(),
      'physport': ?physport,
      'remoteSubnets': ?switch (remoteSubnets) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetMagicTransitSiteLanRemoteSubnet,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'routedSubnets': ?switch (routedSubnets) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetMagicTransitSiteLanRoutedSubnet,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'siteId': ?siteId,
      'staticAddressing': ?staticAddressing?.toMap(),
      'vlanTag': ?vlanTag,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      bondId: pulumi.decodeOptional(map['bondId'], pulumi.decodeInt),
      haLink: pulumi.decodeOptional(map['haLink'], pulumi.decodeBool),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      isBreakout: pulumi.decodeOptional(map['isBreakout'], pulumi.decodeBool),
      isPrioritized: pulumi.decodeOptional(
        map['isPrioritized'],
        pulumi.decodeBool,
      ),
      lanId: pulumi.decodeOptional(map['lanId'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      nat: pulumi.decodeNullableObject(
        map['nat'],
        GetMagicTransitSiteLanNat.fromMap,
      ),
      physport: pulumi.decodeOptional(map['physport'], pulumi.decodeInt),
      remoteSubnets: pulumi.decodeOptional(
        map['remoteSubnets'],
        (value) => pulumi.decodeObjectList(
          value,
          GetMagicTransitSiteLanRemoteSubnet.fromMap,
        ),
      ),
      routedSubnets: pulumi.decodeOptional(
        map['routedSubnets'],
        (value) => pulumi.decodeObjectList(
          value,
          GetMagicTransitSiteLanRoutedSubnet.fromMap,
        ),
      ),
      siteId: pulumi.decodeOptional(map['siteId'], pulumi.decodeString),
      staticAddressing: pulumi.decodeNullableObject(
        map['staticAddressing'],
        GetMagicTransitSiteLanStaticAddressing.fromMap,
      ),
      vlanTag: pulumi.decodeOptional(map['vlanTag'], pulumi.decodeInt),
    );
  }
}
