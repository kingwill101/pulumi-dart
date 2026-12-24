// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'route_response.dart';
import 'subnet_response.dart';

/// Result data returned by getRouteTable.
class const GetRouteTableResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Whether to disable the routes learned by BGP on that route table. True means disable.
  final bool? disableBgpRoutePropagation,

  /// A unique read-only string that changes whenever the resource is updated.
  final String? etag,

  /// Resource ID.
  final String? id,

  /// Resource location.
  final String? location,

  /// Resource name.
  final String? name,

  /// The provisioning state of the route table resource.
  final String? provisioningState,

  /// The resource GUID property of the route table.
  final String? resourceGuid,

  /// Collection of routes contained within a route table.
  final List<RouteResponse>? routes,

  /// A collection of references to subnets.
  final List<SubnetResponse>? subnets,

  /// Resource tags.
  final Map<String, String>? tags,

  /// Resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'disableBgpRoutePropagation': ?disableBgpRoutePropagation,
      'etag': ?etag,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'resourceGuid': ?resourceGuid,
      'routes': ?switch (routes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<RouteResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'subnets': ?switch (subnets) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<SubnetResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      disableBgpRoutePropagation: pulumi.decodeOptional(
        map['disableBgpRoutePropagation'],
        pulumi.decodeBool,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      resourceGuid: pulumi.decodeOptional(
        map['resourceGuid'],
        pulumi.decodeString,
      ),
      routes: pulumi.decodeOptional(
        map['routes'],
        (value) => pulumi.decodeObjectList(value, RouteResponse.fromMap),
      ),
      subnets: pulumi.decodeOptional(
        map['subnets'],
        (value) => pulumi.decodeObjectList(value, SubnetResponse.fromMap),
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
