// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_transit_gateway_filter.dart';

/// {@template pulumi_ec2transitgateway_get_transit_gateway_get_transit_gateway_args_doc}
/// Arguments for getTransitGateway.
/// {@endtemplate}
/// {@macro pulumi_ec2transitgateway_get_transit_gateway_get_transit_gateway_args_doc}
class const GetTransitGatewayArgs({
  /// One or more configuration blocks containing name-values filters. Detailed below.
  final pulumi.Input<List<GetTransitGatewayFilter>?>? filters,

  /// Identifier of the EC2 Transit Gateway.
  final pulumi.Input<String?>? id,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Key-value tags for the EC2 Transit Gateway
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filters':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetTransitGatewayFilter>,
            List<Map<String, dynamic>>
          >(
            filters,
            (value) =>
                pulumi.Input.encodeList<
                  GetTransitGatewayFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'id': ?id,
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filters: pulumi.decodeOptionalInput(
        map['filters'],
        (value) =>
            pulumi.decodeObjectList(value, GetTransitGatewayFilter.fromMap),
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
