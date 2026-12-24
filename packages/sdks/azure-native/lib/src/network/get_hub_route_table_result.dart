// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hub_route_response.dart';

/// Result data returned by getHubRouteTable.
class const GetHubRouteTableResult({
  /// List of all connections associated with this route table.
  final List<String>? associatedConnections,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// A unique read-only string that changes whenever the resource is updated.
  final String? etag,

  /// Resource ID.
  final String? id,

  /// List of labels associated with this route table.
  final List<String>? labels,

  /// The name of the resource that is unique within a resource group. This name can be used to access the resource.
  final String? name,

  /// List of all connections that advertise to this route table.
  final List<String>? propagatingConnections,

  /// The provisioning state of the RouteTable resource.
  final String? provisioningState,

  /// List of all routes.
  final List<HubRouteResponse>? routes,

  /// Resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'associatedConnections': ?associatedConnections,
      'azureApiVersion': ?azureApiVersion,
      'etag': ?etag,
      'id': ?id,
      'labels': ?labels,
      'name': ?name,
      'propagatingConnections': ?propagatingConnections,
      'provisioningState': ?provisioningState,
      'routes': ?switch (routes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<HubRouteResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      associatedConnections: pulumi.decodeOptional(
        map['associatedConnections'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      propagatingConnections: pulumi.decodeOptional(
        map['propagatingConnections'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      routes: pulumi.decodeOptional(
        map['routes'],
        (value) => pulumi.decodeObjectList(value, HubRouteResponse.fromMap),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
