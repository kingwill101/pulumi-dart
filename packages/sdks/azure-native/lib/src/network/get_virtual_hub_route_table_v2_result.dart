// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_hub_route_v2_response.dart';

/// Result data returned by getVirtualHubRouteTableV2.
class const GetVirtualHubRouteTableV2Result({
  /// List of all connections attached to this route table v2.
  final List<String>? attachedConnections,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// A unique read-only string that changes whenever the resource is updated.
  final String? etag,

  /// Resource ID.
  final String? id,

  /// The name of the resource that is unique within a resource group. This name can be used to access the resource.
  final String? name,

  /// The provisioning state of the virtual hub route table v2 resource.
  final String? provisioningState,

  /// List of all routes.
  final List<VirtualHubRouteV2Response>? routes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attachedConnections': ?attachedConnections,
      'azureApiVersion': ?azureApiVersion,
      'etag': ?etag,
      'id': ?id,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'routes': ?switch (routes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            VirtualHubRouteV2Response,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attachedConnections: pulumi.decodeOptional(
        map['attachedConnections'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      routes: pulumi.decodeOptional(
        map['routes'],
        (value) =>
            pulumi.decodeObjectList(value, VirtualHubRouteV2Response.fromMap),
      ),
    );
  }
}
