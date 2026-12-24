// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_transit_gateway_route_tables_filter.dart';

/// Result data returned by getTransitGatewayRouteTables.
class const GetTransitGatewayRouteTablesResult({
  final List<GetTransitGatewayRouteTablesFilter>? filters,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Set of Transit Gateway Route Table identifiers.
  final List<String>? ids,
  final String? region,
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetTransitGatewayRouteTablesFilter,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'ids': ?ids,
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) => pulumi.decodeObjectList(
          value,
          GetTransitGatewayRouteTablesFilter.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ids: pulumi.decodeOptional(
        map['ids'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
