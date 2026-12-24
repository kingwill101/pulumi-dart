// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ipconfiguration_bgp_peering_address_response.dart';

/// BGP settings details.
class const BgpSettingsResponse({
  /// The BGP speaker's ASN.
  final pulumi.Input<double?>? asn,

  /// The BGP peering address and BGP identifier of this BGP speaker.
  final pulumi.Input<String?>? bgpPeeringAddress,

  /// BGP peering address with IP configuration ID for virtual network gateway.
  final pulumi.Input<List<IPConfigurationBgpPeeringAddressResponse>?>?
  bgpPeeringAddresses,

  /// The weight added to routes learned from this BGP speaker.
  final pulumi.Input<int?>? peerWeight,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'asn': ?asn,
      'bgpPeeringAddress': ?bgpPeeringAddress,
      'bgpPeeringAddresses':
          ?pulumi.Input.mapOptionalInputValue<
            List<IPConfigurationBgpPeeringAddressResponse>,
            List<Map<String, dynamic>>
          >(
            bgpPeeringAddresses,
            (value) =>
                pulumi.Input.encodeList<
                  IPConfigurationBgpPeeringAddressResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'peerWeight': ?peerWeight,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      asn: pulumi.decodeOptionalInput(map['asn'], pulumi.decodeNumber),
      bgpPeeringAddress: pulumi.decodeOptionalInput(
        map['bgpPeeringAddress'],
        pulumi.decodeString,
      ),
      bgpPeeringAddresses: pulumi.decodeOptionalInput(
        map['bgpPeeringAddresses'],
        (value) => pulumi.decodeObjectList(
          value,
          IPConfigurationBgpPeeringAddressResponse.fromMap,
        ),
      ),
      peerWeight: pulumi.decodeOptionalInput(
        map['peerWeight'],
        pulumi.decodeInt,
      ),
    );
  }
}
