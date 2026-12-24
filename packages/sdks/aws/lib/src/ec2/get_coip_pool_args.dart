// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_coip_pool_filter.dart';

/// {@template pulumi_ec2_get_coip_pool_get_coip_pool_args_doc}
/// Arguments for getCoipPool.
/// {@endtemplate}
/// {@macro pulumi_ec2_get_coip_pool_get_coip_pool_args_doc}
class const GetCoipPoolArgs({
  final pulumi.Input<List<GetCoipPoolFilter>?>? filters,

  /// Local Gateway Route Table ID assigned to desired CoIP Pool
  final pulumi.Input<String?>? localGatewayRouteTableId,

  /// ID of the specific CoIP Pool to retrieve.
  final pulumi.Input<String?>? poolId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Mapping of tags, each pair of which must exactly match
  /// a pair on the desired CoIP Pool.
  ///
  /// More complex filters can be expressed using one or more `filter` sub-blocks,
  /// which take the following arguments:
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filters':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetCoipPoolFilter>,
            List<Map<String, dynamic>>
          >(
            filters,
            (value) =>
                pulumi.Input.encodeList<
                  GetCoipPoolFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'localGatewayRouteTableId': ?localGatewayRouteTableId,
      'poolId': ?poolId,
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filters: pulumi.decodeOptionalInput(
        map['filters'],
        (value) => pulumi.decodeObjectList(value, GetCoipPoolFilter.fromMap),
      ),
      localGatewayRouteTableId: pulumi.decodeOptionalInput(
        map['localGatewayRouteTableId'],
        pulumi.decodeString,
      ),
      poolId: pulumi.decodeOptionalInput(map['poolId'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
