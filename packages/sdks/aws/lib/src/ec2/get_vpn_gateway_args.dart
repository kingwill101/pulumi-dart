// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_vpn_gateway_filter.dart';

/// {@template pulumi_ec2_get_vpn_gateway_get_vpn_gateway_args_doc}
/// Arguments for getVpnGateway.
/// {@endtemplate}
/// {@macro pulumi_ec2_get_vpn_gateway_get_vpn_gateway_args_doc}
class const GetVpnGatewayArgs({
  /// Autonomous System Number (ASN) for the Amazon side of the specific VPN Gateway to retrieve.
  final pulumi.Input<String?>? amazonSideAsn,

  /// ID of a VPC attached to the specific VPN Gateway to retrieve.
  final pulumi.Input<String?>? attachedVpcId,

  /// Availability Zone of the specific VPN Gateway to retrieve.
  final pulumi.Input<String?>? availabilityZone,

  /// Custom filter block as described below.
  final pulumi.Input<List<GetVpnGatewayFilter>?>? filters,

  /// ID of the specific VPN Gateway to retrieve.
  final pulumi.Input<String?>? id,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// State of the specific VPN Gateway to retrieve.
  final pulumi.Input<String?>? state,

  /// Map of tags, each pair of which must exactly match a pair on the desired VPN Gateway.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'amazonSideAsn': ?amazonSideAsn,
      'attachedVpcId': ?attachedVpcId,
      'availabilityZone': ?availabilityZone,
      'filters':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetVpnGatewayFilter>,
            List<Map<String, dynamic>>
          >(
            filters,
            (value) =>
                pulumi.Input.encodeList<
                  GetVpnGatewayFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'id': ?id,
      'region': ?region,
      'state': ?state,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      amazonSideAsn: pulumi.decodeOptionalInput(
        map['amazonSideAsn'],
        pulumi.decodeString,
      ),
      attachedVpcId: pulumi.decodeOptionalInput(
        map['attachedVpcId'],
        pulumi.decodeString,
      ),
      availabilityZone: pulumi.decodeOptionalInput(
        map['availabilityZone'],
        pulumi.decodeString,
      ),
      filters: pulumi.decodeOptionalInput(
        map['filters'],
        (value) => pulumi.decodeObjectList(value, GetVpnGatewayFilter.fromMap),
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
