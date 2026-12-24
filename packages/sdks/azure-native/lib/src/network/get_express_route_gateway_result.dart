// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'express_route_connection_response.dart';
import 'express_route_gateway_properties_response_auto_scale_configuration.dart';
import 'virtual_hub_id_response.dart';

/// Result data returned by getExpressRouteGateway.
class const GetExpressRouteGatewayResult({
  /// Configures this gateway to accept traffic from non Virtual WAN networks.
  final bool? allowNonVirtualWanTraffic,

  /// Configuration for auto scaling.
  final ExpressRouteGatewayPropertiesResponseAutoScaleConfiguration?
  autoScaleConfiguration,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// A unique read-only string that changes whenever the resource is updated.
  final String? etag,

  /// List of ExpressRoute connections to the ExpressRoute gateway.
  final List<ExpressRouteConnectionResponse>? expressRouteConnections,

  /// Resource ID.
  final String? id,

  /// Resource location.
  final String? location,

  /// Resource name.
  final String? name,

  /// The provisioning state of the express route gateway resource.
  final String? provisioningState,

  /// Resource tags.
  final Map<String, String>? tags,

  /// Resource type.
  final String? type,

  /// The Virtual Hub where the ExpressRoute gateway is or will be deployed.
  final VirtualHubIdResponse? virtualHub,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowNonVirtualWanTraffic': ?allowNonVirtualWanTraffic,
      'autoScaleConfiguration': ?autoScaleConfiguration?.toMap(),
      'azureApiVersion': ?azureApiVersion,
      'etag': ?etag,
      'expressRouteConnections': ?switch (expressRouteConnections) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ExpressRouteConnectionResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'tags': ?tags,
      'type': ?type,
      'virtualHub': ?virtualHub?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowNonVirtualWanTraffic: pulumi.decodeOptional(
        map['allowNonVirtualWanTraffic'],
        pulumi.decodeBool,
      ),
      autoScaleConfiguration: pulumi.decodeNullableObject(
        map['autoScaleConfiguration'],
        ExpressRouteGatewayPropertiesResponseAutoScaleConfiguration.fromMap,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      expressRouteConnections: pulumi.decodeOptional(
        map['expressRouteConnections'],
        (value) => pulumi.decodeObjectList(
          value,
          ExpressRouteConnectionResponse.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      virtualHub: pulumi.decodeNullableObject(
        map['virtualHub'],
        VirtualHubIdResponse.fromMap,
      ),
    );
  }
}
