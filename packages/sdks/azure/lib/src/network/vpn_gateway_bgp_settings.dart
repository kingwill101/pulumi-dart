// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vpn_gateway_bgp_settings_instance0_bgp_peering_address.dart';
import 'vpn_gateway_bgp_settings_instance1_bgp_peering_address.dart';

class const VpnGatewayBgpSettings({
  /// The ASN of the BGP Speaker. Changing this forces a new resource to be created.
  required final pulumi.Input<int> asn,

  /// The Address which should be used for the BGP Peering.
  final pulumi.Input<String?>? bgpPeeringAddress,

  /// An `instanceBgpPeeringAddress` block as defined below.
  final pulumi.Input<VpnGatewayBgpSettingsInstance0BgpPeeringAddress?>?
  instance0BgpPeeringAddress,

  /// An `instanceBgpPeeringAddress` block as defined below.
  final pulumi.Input<VpnGatewayBgpSettingsInstance1BgpPeeringAddress?>?
  instance1BgpPeeringAddress,

  /// The weight added to Routes learned from this BGP Speaker. Changing this forces a new resource to be created.
  required final pulumi.Input<int> peerWeight,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'asn': asn,
      'bgpPeeringAddress': ?bgpPeeringAddress,
      'instance0BgpPeeringAddress':
          ?pulumi.Input.mapOptionalInputValue<
            VpnGatewayBgpSettingsInstance0BgpPeeringAddress,
            Map<String, dynamic>
          >(instance0BgpPeeringAddress, (value) => value.toMap()),
      'instance1BgpPeeringAddress':
          ?pulumi.Input.mapOptionalInputValue<
            VpnGatewayBgpSettingsInstance1BgpPeeringAddress,
            Map<String, dynamic>
          >(instance1BgpPeeringAddress, (value) => value.toMap()),
      'peerWeight': peerWeight,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      asn: pulumi.decodeInput(map['asn'], pulumi.decodeInt),
      bgpPeeringAddress: pulumi.decodeOptionalInput(
        map['bgpPeeringAddress'],
        pulumi.decodeString,
      ),
      instance0BgpPeeringAddress: pulumi.decodeOptionalObjectInput(
        map['instance0BgpPeeringAddress'],
        VpnGatewayBgpSettingsInstance0BgpPeeringAddress.fromMap,
      ),
      instance1BgpPeeringAddress: pulumi.decodeOptionalObjectInput(
        map['instance1BgpPeeringAddress'],
        VpnGatewayBgpSettingsInstance1BgpPeeringAddress.fromMap,
      ),
      peerWeight: pulumi.decodeInput(map['peerWeight'], pulumi.decodeInt),
    );
  }
}
