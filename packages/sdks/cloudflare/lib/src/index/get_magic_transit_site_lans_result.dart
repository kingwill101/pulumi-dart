// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_magic_transit_site_lans_result_nat.dart';
import 'get_magic_transit_site_lans_result_remote_subnet.dart';
import 'get_magic_transit_site_lans_result_routed_subnet.dart';
import 'get_magic_transit_site_lans_result_static_addressing.dart';

class const GetMagicTransitSiteLansResult({
  required final pulumi.Input<int> bondId,

  /// mark true to use this LAN for HA probing. only works for site with HA turned on. only one LAN can be set as the ha_link.
  required final pulumi.Input<bool> haLink,

  /// Identifier
  required final pulumi.Input<String> id,

  /// mark true to use this LAN for source-based breakout traffic
  required final pulumi.Input<bool> isBreakout,

  /// mark true to use this LAN for source-based prioritized traffic
  required final pulumi.Input<bool> isPrioritized,
  required final pulumi.Input<String> name,
  required final pulumi.Input<GetMagicTransitSiteLansResultNat> nat,
  required final pulumi.Input<int> physport,
  required final pulumi.Input<List<GetMagicTransitSiteLansResultRemoteSubnet>>
  remoteSubnets,
  required final pulumi.Input<List<GetMagicTransitSiteLansResultRoutedSubnet>>
  routedSubnets,

  /// Identifier
  required final pulumi.Input<String> siteId,

  /// If the site is not configured in high availability mode, this configuration is optional (if omitted, use DHCP). However, if in high availability mode, static*address is required along with secondary and virtual address.
  required final pulumi.Input<GetMagicTransitSiteLansResultStaticAddressing>
  staticAddressing,

  /// VLAN ID. Use zero for untagged.
  required final pulumi.Input<int> vlanTag,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bondId': bondId,
      'haLink': haLink,
      'id': id,
      'isBreakout': isBreakout,
      'isPrioritized': isPrioritized,
      'name': name,
      'nat':
          pulumi.Input.mapInputValue<
            GetMagicTransitSiteLansResultNat,
            Map<String, dynamic>
          >(nat, (value) => value.toMap()),
      'physport': physport,
      'remoteSubnets':
          pulumi.Input.mapInputValue<
            List<GetMagicTransitSiteLansResultRemoteSubnet>,
            List<Map<String, dynamic>>
          >(
            remoteSubnets,
            (value) =>
                pulumi.Input.encodeList<
                  GetMagicTransitSiteLansResultRemoteSubnet,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'routedSubnets':
          pulumi.Input.mapInputValue<
            List<GetMagicTransitSiteLansResultRoutedSubnet>,
            List<Map<String, dynamic>>
          >(
            routedSubnets,
            (value) =>
                pulumi.Input.encodeList<
                  GetMagicTransitSiteLansResultRoutedSubnet,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'siteId': siteId,
      'staticAddressing':
          pulumi.Input.mapInputValue<
            GetMagicTransitSiteLansResultStaticAddressing,
            Map<String, dynamic>
          >(staticAddressing, (value) => value.toMap()),
      'vlanTag': vlanTag,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bondId: pulumi.decodeInput(map['bondId'], pulumi.decodeInt),
      haLink: pulumi.decodeInput(map['haLink'], pulumi.decodeBool),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      isBreakout: pulumi.decodeInput(map['isBreakout'], pulumi.decodeBool),
      isPrioritized: pulumi.decodeInput(
        map['isPrioritized'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      nat: pulumi.decodeObjectInput(
        map['nat'],
        GetMagicTransitSiteLansResultNat.fromMap,
      ),
      physport: pulumi.decodeInput(map['physport'], pulumi.decodeInt),
      remoteSubnets: pulumi.decodeInput(
        map['remoteSubnets'],
        (value) => pulumi.decodeObjectList(
          value,
          GetMagicTransitSiteLansResultRemoteSubnet.fromMap,
        ),
      ),
      routedSubnets: pulumi.decodeInput(
        map['routedSubnets'],
        (value) => pulumi.decodeObjectList(
          value,
          GetMagicTransitSiteLansResultRoutedSubnet.fromMap,
        ),
      ),
      siteId: pulumi.decodeInput(map['siteId'], pulumi.decodeString),
      staticAddressing: pulumi.decodeObjectInput(
        map['staticAddressing'],
        GetMagicTransitSiteLansResultStaticAddressing.fromMap,
      ),
      vlanTag: pulumi.decodeInput(map['vlanTag'], pulumi.decodeInt),
    );
  }
}
