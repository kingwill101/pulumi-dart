// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_hub_route_v2_response.dart';

/// VirtualHubRouteTableV2 Resource.
class const VirtualHubRouteTableV2Response({
  /// List of all connections attached to this route table v2.
  final pulumi.Input<List<String>?>? attachedConnections,

  /// A unique read-only string that changes whenever the resource is updated.
  required final pulumi.Input<String> etag,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// The name of the resource that is unique within a resource group. This name can be used to access the resource.
  final pulumi.Input<String?>? name,

  /// The provisioning state of the virtual hub route table v2 resource.
  required final pulumi.Input<String> provisioningState,

  /// List of all routes.
  final pulumi.Input<List<VirtualHubRouteV2Response>?>? routes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attachedConnections': ?attachedConnections,
      'etag': etag,
      'id': ?id,
      'name': ?name,
      'provisioningState': provisioningState,
      'routes':
          ?pulumi.Input.mapOptionalInputValue<
            List<VirtualHubRouteV2Response>,
            List<Map<String, dynamic>>
          >(
            routes,
            (value) =>
                pulumi.Input.encodeList<
                  VirtualHubRouteV2Response,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attachedConnections: pulumi.decodeOptionalInput(
        map['attachedConnections'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      etag: pulumi.decodeInput(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      routes: pulumi.decodeOptionalInput(
        map['routes'],
        (value) =>
            pulumi.decodeObjectList(value, VirtualHubRouteV2Response.fromMap),
      ),
    );
  }
}
