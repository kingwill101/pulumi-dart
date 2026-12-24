// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'magic_transit_site_lan_nat.dart';
import 'magic_transit_site_lan_remote_subnet.dart';
import 'magic_transit_site_lan_routed_subnet.dart';
import 'magic_transit_site_lan_static_addressing.dart';

/// {@template pulumi_index_magic_transit_site_lan_magic_transit_site_lan_args_doc}
/// The set of arguments for MagicTransitSiteLan.
/// {@endtemplate}
/// {@macro pulumi_index_magic_transit_site_lan_magic_transit_site_lan_args_doc}
class const MagicTransitSiteLanArgs({
  /// Identifier
  required final pulumi.Input<String> accountId,
  final pulumi.Input<int?>? bondId,

  /// mark true to use this LAN for HA probing. only works for site with HA turned on. only one LAN can be set as the ha_link.
  final pulumi.Input<bool?>? haLink,

  /// mark true to use this LAN for source-based breakout traffic
  final pulumi.Input<bool?>? isBreakout,

  /// mark true to use this LAN for source-based prioritized traffic
  final pulumi.Input<bool?>? isPrioritized,
  final pulumi.Input<String?>? name,
  final pulumi.Input<MagicTransitSiteLanNat?>? nat,
  final pulumi.Input<int?>? physport,
  final pulumi.Input<List<MagicTransitSiteLanRemoteSubnet>?>? remoteSubnets,
  final pulumi.Input<List<MagicTransitSiteLanRoutedSubnet>?>? routedSubnets,

  /// Identifier
  required final pulumi.Input<String> siteId,

  /// If the site is not configured in high availability mode, this configuration is optional (if omitted, use DHCP). However, if in high availability mode, static*address is required along with secondary and virtual address.
  final pulumi.Input<MagicTransitSiteLanStaticAddressing?>? staticAddressing,

  /// VLAN ID. Use zero for untagged.
  final pulumi.Input<int?>? vlanTag,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'bondId': ?bondId,
      'haLink': ?haLink,
      'isBreakout': ?isBreakout,
      'isPrioritized': ?isPrioritized,
      'name': ?name,
      'nat':
          ?pulumi.Input.mapOptionalInputValue<
            MagicTransitSiteLanNat,
            Map<String, dynamic>
          >(nat, (value) => value.toMap()),
      'physport': ?physport,
      'remoteSubnets':
          ?pulumi.Input.mapOptionalInputValue<
            List<MagicTransitSiteLanRemoteSubnet>,
            List<Map<String, dynamic>>
          >(
            remoteSubnets,
            (value) =>
                pulumi.Input.encodeList<
                  MagicTransitSiteLanRemoteSubnet,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'routedSubnets':
          ?pulumi.Input.mapOptionalInputValue<
            List<MagicTransitSiteLanRoutedSubnet>,
            List<Map<String, dynamic>>
          >(
            routedSubnets,
            (value) =>
                pulumi.Input.encodeList<
                  MagicTransitSiteLanRoutedSubnet,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'siteId': siteId,
      'staticAddressing':
          ?pulumi.Input.mapOptionalInputValue<
            MagicTransitSiteLanStaticAddressing,
            Map<String, dynamic>
          >(staticAddressing, (value) => value.toMap()),
      'vlanTag': ?vlanTag,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      bondId: pulumi.decodeOptionalInput(map['bondId'], pulumi.decodeInt),
      haLink: pulumi.decodeOptionalInput(map['haLink'], pulumi.decodeBool),
      isBreakout: pulumi.decodeOptionalInput(
        map['isBreakout'],
        pulumi.decodeBool,
      ),
      isPrioritized: pulumi.decodeOptionalInput(
        map['isPrioritized'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      nat: pulumi.decodeOptionalObjectInput(
        map['nat'],
        MagicTransitSiteLanNat.fromMap,
      ),
      physport: pulumi.decodeOptionalInput(map['physport'], pulumi.decodeInt),
      remoteSubnets: pulumi.decodeOptionalInput(
        map['remoteSubnets'],
        (value) => pulumi.decodeObjectList(
          value,
          MagicTransitSiteLanRemoteSubnet.fromMap,
        ),
      ),
      routedSubnets: pulumi.decodeOptionalInput(
        map['routedSubnets'],
        (value) => pulumi.decodeObjectList(
          value,
          MagicTransitSiteLanRoutedSubnet.fromMap,
        ),
      ),
      siteId: pulumi.decodeInput(map['siteId'], pulumi.decodeString),
      staticAddressing: pulumi.decodeOptionalObjectInput(
        map['staticAddressing'],
        MagicTransitSiteLanStaticAddressing.fromMap,
      ),
      vlanTag: pulumi.decodeOptionalInput(map['vlanTag'], pulumi.decodeInt),
    );
  }
}
