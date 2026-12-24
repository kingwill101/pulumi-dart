// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_coip_pool_filter.dart';

/// Result data returned by getCoipPool.
class const GetCoipPoolResult({
  /// ARN of the CoIP pool
  final String? arn,
  final List<GetCoipPoolFilter>? filters,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? localGatewayRouteTableId,

  /// Set of CIDR blocks in pool
  final List<String>? poolCidrs,
  final String? poolId,
  final String? region,
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetCoipPoolFilter, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'localGatewayRouteTableId': ?localGatewayRouteTableId,
      'poolCidrs': ?poolCidrs,
      'poolId': ?poolId,
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) => pulumi.decodeObjectList(value, GetCoipPoolFilter.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      localGatewayRouteTableId: pulumi.decodeOptional(
        map['localGatewayRouteTableId'],
        pulumi.decodeString,
      ),
      poolCidrs: pulumi.decodeOptional(
        map['poolCidrs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      poolId: pulumi.decodeOptional(map['poolId'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
