// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_vpn_gateway_bgp_setting_instance0_bgp_peering_address.dart';
import 'get_vpn_gateway_bgp_setting_instance1_bgp_peering_address.dart';

class const GetVpnGatewayBgpSetting({
  /// The ASN of the BGP Speaker.
  required final pulumi.Input<int> asn,

  /// The Address which should be used for the BGP Peering.
  required final pulumi.Input<String> bgpPeeringAddress,

  /// an `instanceBgpPeeringAddress` block as defined below.
  required final pulumi.Input<
    List<GetVpnGatewayBgpSettingInstance0BgpPeeringAddress>
  >
  instance0BgpPeeringAddresses,

  /// an `instanceBgpPeeringAddress` block as defined below.
  required final pulumi.Input<
    List<GetVpnGatewayBgpSettingInstance1BgpPeeringAddress>
  >
  instance1BgpPeeringAddresses,

  /// The weight added to Routes learned from this BGP Speaker.
  required final pulumi.Input<int> peerWeight,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'asn': asn,
      'bgpPeeringAddress': bgpPeeringAddress,
      'instance0BgpPeeringAddresses':
          pulumi.Input.mapInputValue<
            List<GetVpnGatewayBgpSettingInstance0BgpPeeringAddress>,
            List<Map<String, dynamic>>
          >(
            instance0BgpPeeringAddresses,
            (value) =>
                pulumi.Input.encodeList<
                  GetVpnGatewayBgpSettingInstance0BgpPeeringAddress,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'instance1BgpPeeringAddresses':
          pulumi.Input.mapInputValue<
            List<GetVpnGatewayBgpSettingInstance1BgpPeeringAddress>,
            List<Map<String, dynamic>>
          >(
            instance1BgpPeeringAddresses,
            (value) =>
                pulumi.Input.encodeList<
                  GetVpnGatewayBgpSettingInstance1BgpPeeringAddress,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'peerWeight': peerWeight,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      asn: pulumi.decodeInput(map['asn'], pulumi.decodeInt),
      bgpPeeringAddress: pulumi.decodeInput(
        map['bgpPeeringAddress'],
        pulumi.decodeString,
      ),
      instance0BgpPeeringAddresses: pulumi.decodeInput(
        map['instance0BgpPeeringAddresses'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVpnGatewayBgpSettingInstance0BgpPeeringAddress.fromMap,
        ),
      ),
      instance1BgpPeeringAddresses: pulumi.decodeInput(
        map['instance1BgpPeeringAddresses'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVpnGatewayBgpSettingInstance1BgpPeeringAddress.fromMap,
        ),
      ),
      peerWeight: pulumi.decodeInput(map['peerWeight'], pulumi.decodeInt),
    );
  }
}
