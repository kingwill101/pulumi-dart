// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_route_table_filter.dart';

/// Result data returned by getRouteTable.
class const GetRouteTableResult({
  /// EC2 Transit Gateway Route Table ARN.
  final String? arn,

  /// Boolean whether this is the default association route table for the EC2 Transit Gateway
  final bool? defaultAssociationRouteTable,

  /// Boolean whether this is the default propagation route table for the EC2 Transit Gateway
  final bool? defaultPropagationRouteTable,
  final List<GetRouteTableFilter>? filters,

  /// EC2 Transit Gateway Route Table identifier
  final String? id,
  final String? region,

  /// Key-value tags for the EC2 Transit Gateway Route Table
  final Map<String, String>? tags,

  /// EC2 Transit Gateway identifier
  final String? transitGatewayId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'defaultAssociationRouteTable': ?defaultAssociationRouteTable,
      'defaultPropagationRouteTable': ?defaultPropagationRouteTable,
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetRouteTableFilter, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'region': ?region,
      'tags': ?tags,
      'transitGatewayId': ?transitGatewayId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      defaultAssociationRouteTable: pulumi.decodeOptional(
        map['defaultAssociationRouteTable'],
        pulumi.decodeBool,
      ),
      defaultPropagationRouteTable: pulumi.decodeOptional(
        map['defaultPropagationRouteTable'],
        pulumi.decodeBool,
      ),
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) => pulumi.decodeObjectList(value, GetRouteTableFilter.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      transitGatewayId: pulumi.decodeOptional(
        map['transitGatewayId'],
        pulumi.decodeString,
      ),
    );
  }
}
