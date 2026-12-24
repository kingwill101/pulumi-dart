// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_networkmanager_transit_gateway_peering_transit_gateway_peering_args_doc}
/// The set of arguments for TransitGatewayPeering.
/// {@endtemplate}
/// {@macro pulumi_networkmanager_transit_gateway_peering_transit_gateway_peering_args_doc}
class const TransitGatewayPeeringArgs({
  /// ID of a core network.
  required final pulumi.Input<String> coreNetworkId,

  /// Key-value tags for the peering. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// ARN of the transit gateway for the peering request.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> transitGatewayArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'coreNetworkId': coreNetworkId,
      'tags': ?tags,
      'transitGatewayArn': transitGatewayArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      coreNetworkId: pulumi.decodeInput(
        map['coreNetworkId'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      transitGatewayArn: pulumi.decodeInput(
        map['transitGatewayArn'],
        pulumi.decodeString,
      ),
    );
  }
}
