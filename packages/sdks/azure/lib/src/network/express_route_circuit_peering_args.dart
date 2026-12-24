// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'express_route_circuit_peering_ipv6.dart';
import 'express_route_circuit_peering_microsoft_peering_config.dart';

/// {@template pulumi_network_express_route_circuit_peering_express_route_circuit_peering_args_doc}
/// The set of arguments for ExpressRouteCircuitPeering.
/// {@endtemplate}
/// {@macro pulumi_network_express_route_circuit_peering_express_route_circuit_peering_args_doc}
class const ExpressRouteCircuitPeeringArgs({
  /// The name of the ExpressRoute Circuit in which to create the Peering. Changing this forces a new resource to be created.
  required final pulumi.Input<String> expressRouteCircuitName,

  /// A boolean value indicating whether the IPv4 peering is enabled. Defaults to `true`.
  final pulumi.Input<bool?>? ipv4Enabled,

  /// A `ipv6` block as defined below.
  final pulumi.Input<ExpressRouteCircuitPeeringIpv6?>? ipv6,

  /// A `microsoftPeeringConfig` block as defined below. Required when `peeringType` is set to `MicrosoftPeering` and config for IPv4.
  final pulumi.Input<ExpressRouteCircuitPeeringMicrosoftPeeringConfig?>?
  microsoftPeeringConfig,

  /// The Either a 16-bit or a 32-bit ASN. Can either be public or private.
  final pulumi.Input<int?>? peerAsn,

  /// The type of the ExpressRoute Circuit Peering. Acceptable values include `AzurePrivatePeering`, `AzurePublicPeering` and `MicrosoftPeering`.
  ///
  /// &gt; **Note:** only one Peering of each Type can be created. Attempting to create multiple peerings of the same type will overwrite the original peering.
  required final pulumi.Input<String> peeringType,

  /// A subnet for the primary link.
  final pulumi.Input<String?>? primaryPeerAddressPrefix,

  /// The name of the resource group in which to create the Express Route Circuit Peering. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// The ID of the Route Filter. Only available when `peeringType` is set to `MicrosoftPeering`.
  ///
  /// &gt; **Note:** `ipv6` can be specified when `peeringType` is `MicrosoftPeering` or `AzurePrivatePeering`
  final pulumi.Input<String?>? routeFilterId,

  /// A subnet for the secondary link.
  final pulumi.Input<String?>? secondaryPeerAddressPrefix,

  /// The shared key. Can be a maximum of 25 characters.
  final pulumi.Input<String?>? sharedKey,

  /// A valid VLAN ID to establish this peering on.
  required final pulumi.Input<int> vlanId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expressRouteCircuitName': expressRouteCircuitName,
      'ipv4Enabled': ?ipv4Enabled,
      'ipv6':
          ?pulumi.Input.mapOptionalInputValue<
            ExpressRouteCircuitPeeringIpv6,
            Map<String, dynamic>
          >(ipv6, (value) => value.toMap()),
      'microsoftPeeringConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ExpressRouteCircuitPeeringMicrosoftPeeringConfig,
            Map<String, dynamic>
          >(microsoftPeeringConfig, (value) => value.toMap()),
      'peerAsn': ?peerAsn,
      'peeringType': peeringType,
      'primaryPeerAddressPrefix': ?primaryPeerAddressPrefix,
      'resourceGroupName': resourceGroupName,
      'routeFilterId': ?routeFilterId,
      'secondaryPeerAddressPrefix': ?secondaryPeerAddressPrefix,
      'sharedKey': ?sharedKey,
      'vlanId': vlanId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expressRouteCircuitName: pulumi.decodeInput(
        map['expressRouteCircuitName'],
        pulumi.decodeString,
      ),
      ipv4Enabled: pulumi.decodeOptionalInput(
        map['ipv4Enabled'],
        pulumi.decodeBool,
      ),
      ipv6: pulumi.decodeOptionalObjectInput(
        map['ipv6'],
        ExpressRouteCircuitPeeringIpv6.fromMap,
      ),
      microsoftPeeringConfig: pulumi.decodeOptionalObjectInput(
        map['microsoftPeeringConfig'],
        ExpressRouteCircuitPeeringMicrosoftPeeringConfig.fromMap,
      ),
      peerAsn: pulumi.decodeOptionalInput(map['peerAsn'], pulumi.decodeInt),
      peeringType: pulumi.decodeInput(map['peeringType'], pulumi.decodeString),
      primaryPeerAddressPrefix: pulumi.decodeOptionalInput(
        map['primaryPeerAddressPrefix'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      routeFilterId: pulumi.decodeOptionalInput(
        map['routeFilterId'],
        pulumi.decodeString,
      ),
      secondaryPeerAddressPrefix: pulumi.decodeOptionalInput(
        map['secondaryPeerAddressPrefix'],
        pulumi.decodeString,
      ),
      sharedKey: pulumi.decodeOptionalInput(
        map['sharedKey'],
        pulumi.decodeString,
      ),
      vlanId: pulumi.decodeInput(map['vlanId'], pulumi.decodeInt),
    );
  }
}
