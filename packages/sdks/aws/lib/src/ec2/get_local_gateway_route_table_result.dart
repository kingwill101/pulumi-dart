// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_local_gateway_route_table_filter.dart';

/// Result data returned by getLocalGatewayRouteTable.
class const GetLocalGatewayRouteTableResult({
  final List<GetLocalGatewayRouteTableFilter>? filters,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? localGatewayId,
  final String? localGatewayRouteTableId,
  final String? outpostArn,
  final String? region,
  final String? state,
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetLocalGatewayRouteTableFilter,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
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
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) => pulumi.decodeObjectList(
          value,
          GetLocalGatewayRouteTableFilter.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      localGatewayId: pulumi.decodeOptional(
        map['localGatewayId'],
        pulumi.decodeString,
      ),
      localGatewayRouteTableId: pulumi.decodeOptional(
        map['localGatewayRouteTableId'],
        pulumi.decodeString,
      ),
      outpostArn: pulumi.decodeOptional(map['outpostArn'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
