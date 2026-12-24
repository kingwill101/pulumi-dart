// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'express_route_circuit_peering_ipv6_microsoft_peering.dart';

class const ExpressRouteCircuitPeeringIpv6({
  /// A boolean value indicating whether the IPv6 peering is enabled. Defaults to `true`.
  final pulumi.Input<bool?>? enabled,

  /// A `microsoftPeering` block as defined below.
  final pulumi.Input<ExpressRouteCircuitPeeringIpv6MicrosoftPeering?>?
  microsoftPeering,

  /// A subnet for the primary link.
  required final pulumi.Input<String> primaryPeerAddressPrefix,

  /// The ID of the Route Filter. Only available when `peeringType` is set to `MicrosoftPeering`.
  ///
  /// &gt; **Note:** `ipv6` can be specified when `peeringType` is `MicrosoftPeering` or `AzurePrivatePeering`
  final pulumi.Input<String?>? routeFilterId,

  /// A subnet for the secondary link.
  required final pulumi.Input<String> secondaryPeerAddressPrefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'microsoftPeering':
          ?pulumi.Input.mapOptionalInputValue<
            ExpressRouteCircuitPeeringIpv6MicrosoftPeering,
            Map<String, dynamic>
          >(microsoftPeering, (value) => value.toMap()),
      'primaryPeerAddressPrefix': primaryPeerAddressPrefix,
      'routeFilterId': ?routeFilterId,
      'secondaryPeerAddressPrefix': secondaryPeerAddressPrefix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      microsoftPeering: pulumi.decodeOptionalObjectInput(
        map['microsoftPeering'],
        ExpressRouteCircuitPeeringIpv6MicrosoftPeering.fromMap,
      ),
      primaryPeerAddressPrefix: pulumi.decodeInput(
        map['primaryPeerAddressPrefix'],
        pulumi.decodeString,
      ),
      routeFilterId: pulumi.decodeOptionalInput(
        map['routeFilterId'],
        pulumi.decodeString,
      ),
      secondaryPeerAddressPrefix: pulumi.decodeInput(
        map['secondaryPeerAddressPrefix'],
        pulumi.decodeString,
      ),
    );
  }
}
