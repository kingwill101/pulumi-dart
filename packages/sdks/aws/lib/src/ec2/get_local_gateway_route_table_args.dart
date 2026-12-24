// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_local_gateway_route_table_filter.dart';

/// {@template pulumi_ec2_get_local_gateway_route_table_get_local_gateway_route_table_args_doc}
/// Arguments for getLocalGatewayRouteTable.
/// {@endtemplate}
/// {@macro pulumi_ec2_get_local_gateway_route_table_get_local_gateway_route_table_args_doc}
class const GetLocalGatewayRouteTableArgs({
  final pulumi.Input<List<GetLocalGatewayRouteTableFilter>?>? filters,

  /// ID of the specific local gateway route table to retrieve.
  final pulumi.Input<String?>? localGatewayId,

  /// Local Gateway Route Table ID assigned to desired local gateway route table
  final pulumi.Input<String?>? localGatewayRouteTableId,

  /// ARN of the Outpost the local gateway route table is associated with.
  final pulumi.Input<String?>? outpostArn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// State of the local gateway route table.
  final pulumi.Input<String?>? state,

  /// Mapping of tags, each pair of which must exactly match
  /// a pair on the desired local gateway route table.
  ///
  /// The arguments of this data source act as filters for querying the available
  /// Local Gateway Route Tables in the current region. The given filters must match exactly one
  /// Local Gateway Route Table whose data will be exported as attributes.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filters':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetLocalGatewayRouteTableFilter>,
            List<Map<String, dynamic>>
          >(
            filters,
            (value) =>
                pulumi.Input.encodeList<
                  GetLocalGatewayRouteTableFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'localGatewayId': ?localGatewayId,
      'localGatewayRouteTableId': ?localGatewayRouteTableId,
      'outpostArn': ?outpostArn,
      'region': ?region,
      'state': ?state,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filters: pulumi.decodeOptionalInput(
        map['filters'],
        (value) => pulumi.decodeObjectList(
          value,
          GetLocalGatewayRouteTableFilter.fromMap,
        ),
      ),
      localGatewayId: pulumi.decodeOptionalInput(
        map['localGatewayId'],
        pulumi.decodeString,
      ),
      localGatewayRouteTableId: pulumi.decodeOptionalInput(
        map['localGatewayRouteTableId'],
        pulumi.decodeString,
      ),
      outpostArn: pulumi.decodeOptionalInput(
        map['outpostArn'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
