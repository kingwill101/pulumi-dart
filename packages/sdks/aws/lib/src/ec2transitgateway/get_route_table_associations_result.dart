// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_route_table_associations_filter.dart';

/// Result data returned by getRouteTableAssociations.
class const GetRouteTableAssociationsResult({
  final List<GetRouteTableAssociationsFilter>? filters,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Set of Transit Gateway Route Table Association identifiers.
  final List<String>? ids,
  final String? region,
  final String? transitGatewayRouteTableId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRouteTableAssociationsFilter,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'ids': ?ids,
      'region': ?region,
      'transitGatewayRouteTableId': ?transitGatewayRouteTableId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRouteTableAssociationsFilter.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ids: pulumi.decodeOptional(
        map['ids'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      transitGatewayRouteTableId: pulumi.decodeOptional(
        map['transitGatewayRouteTableId'],
        pulumi.decodeString,
      ),
    );
  }
}
