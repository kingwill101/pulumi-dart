// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_route_table_association.dart';
import 'get_route_table_filter.dart';
import 'get_route_table_route.dart';

/// Result data returned by getRouteTable.
class const GetRouteTableResult({
  /// ARN of the route table.
  final String? arn,

  /// List of associations with attributes detailed below.
  final List<GetRouteTableAssociation>? associations,
  final List<GetRouteTableFilter>? filters,

  /// Gateway ID. Only set when associated with an Internet Gateway or Virtual Private Gateway.
  final String? gatewayId,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// ID of the AWS account that owns the route table.
  final String? ownerId,
  final String? region,

  /// Route Table ID.
  final String? routeTableId,

  /// List of routes with attributes detailed below.
  final List<GetRouteTableRoute>? routes,

  /// Subnet ID. Only set when associated with a subnet.
  final String? subnetId,
  final Map<String, String>? tags,
  final String? vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'associations': ?switch (associations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRouteTableAssociation,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetRouteTableFilter, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'gatewayId': ?gatewayId,
      'id': ?id,
      'ownerId': ?ownerId,
      'region': ?region,
      'routeTableId': ?routeTableId,
      'routes': ?switch (routes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetRouteTableRoute, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'subnetId': ?subnetId,
      'tags': ?tags,
      'vpcId': ?vpcId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      associations: pulumi.decodeOptional(
        map['associations'],
        (value) =>
            pulumi.decodeObjectList(value, GetRouteTableAssociation.fromMap),
      ),
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) => pulumi.decodeObjectList(value, GetRouteTableFilter.fromMap),
      ),
      gatewayId: pulumi.decodeOptional(map['gatewayId'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ownerId: pulumi.decodeOptional(map['ownerId'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      routeTableId: pulumi.decodeOptional(
        map['routeTableId'],
        pulumi.decodeString,
      ),
      routes: pulumi.decodeOptional(
        map['routes'],
        (value) => pulumi.decodeObjectList(value, GetRouteTableRoute.fromMap),
      ),
      subnetId: pulumi.decodeOptional(map['subnetId'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vpcId: pulumi.decodeOptional(map['vpcId'], pulumi.decodeString),
    );
  }
}
