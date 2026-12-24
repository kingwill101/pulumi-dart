// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_network_gateway_bgp_settings_peering_address.dart';

class const VirtualNetworkGatewayBgpSettings({
  /// The Autonomous System Number (ASN) to use as part of the BGP.
  final pulumi.Input<int?>? asn,

  /// The weight added to routes which have been learned through BGP peering. Valid values can be between `0` and `100`.
  final pulumi.Input<int?>? peerWeight,

  /// A list of `peeringAddresses` blocks as defined below. Only one `peeringAddresses` block can be specified except when `activeActive` of this Virtual Network Gateway is `true`.
  final pulumi.Input<List<VirtualNetworkGatewayBgpSettingsPeeringAddress>?>?
  peeringAddresses,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'asn': ?asn,
      'peerWeight': ?peerWeight,
      'peeringAddresses':
          ?pulumi.Input.mapOptionalInputValue<
            List<VirtualNetworkGatewayBgpSettingsPeeringAddress>,
            List<Map<String, dynamic>>
          >(
            peeringAddresses,
            (value) =>
                pulumi.Input.encodeList<
                  VirtualNetworkGatewayBgpSettingsPeeringAddress,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      asn: pulumi.decodeOptionalInput(map['asn'], pulumi.decodeInt),
      peerWeight: pulumi.decodeOptionalInput(
        map['peerWeight'],
        pulumi.decodeInt,
      ),
      peeringAddresses: pulumi.decodeOptionalInput(
        map['peeringAddresses'],
        (value) => pulumi.decodeObjectList(
          value,
          VirtualNetworkGatewayBgpSettingsPeeringAddress.fromMap,
        ),
      ),
    );
  }
}
