// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'express_route_connection.dart';
import 'express_route_gateway_properties_auto_scale_configuration.dart';
import 'virtual_hub_id.dart';

/// {@template pulumi_network_express_route_gateway_args_doc}
/// The set of arguments for ExpressRouteGateway.
/// {@endtemplate}
/// {@macro pulumi_network_express_route_gateway_args_doc}
class const ExpressRouteGatewayArgs({
  /// Configures this gateway to accept traffic from non Virtual WAN networks.
  final pulumi.Input<bool?>? allowNonVirtualWanTraffic,

  /// Configuration for auto scaling.
  final pulumi.Input<ExpressRouteGatewayPropertiesAutoScaleConfiguration?>?
  autoScaleConfiguration,

  /// List of ExpressRoute connections to the ExpressRoute gateway.
  /// These are also available as standalone resources. Do not mix inline and standalone resource as they will conflict with each other, leading to resources deletion.
  final pulumi.Input<List<ExpressRouteConnection>?>? expressRouteConnections,

  /// The name of the ExpressRoute gateway.
  final pulumi.Input<String?>? expressRouteGatewayName,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Resource location.
  final pulumi.Input<String?>? location,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The Virtual Hub where the ExpressRoute gateway is or will be deployed.
  required final pulumi.Input<VirtualHubId> virtualHub,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowNonVirtualWanTraffic': ?allowNonVirtualWanTraffic,
      'autoScaleConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ExpressRouteGatewayPropertiesAutoScaleConfiguration,
            Map<String, dynamic>
          >(autoScaleConfiguration, (value) => value.toMap()),
      'expressRouteConnections':
          ?pulumi.Input.mapOptionalInputValue<
            List<ExpressRouteConnection>,
            List<Map<String, dynamic>>
          >(
            expressRouteConnections,
            (value) =>
                pulumi.Input.encodeList<
                  ExpressRouteConnection,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'expressRouteGatewayName': ?expressRouteGatewayName,
      'id': ?id,
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'virtualHub':
          pulumi.Input.mapInputValue<VirtualHubId, Map<String, dynamic>>(
            virtualHub,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowNonVirtualWanTraffic: pulumi.decodeOptionalInput(
        map['allowNonVirtualWanTraffic'],
        pulumi.decodeBool,
      ),
      autoScaleConfiguration: pulumi.decodeOptionalObjectInput(
        map['autoScaleConfiguration'],
        ExpressRouteGatewayPropertiesAutoScaleConfiguration.fromMap,
      ),
      expressRouteConnections: pulumi.decodeOptionalInput(
        map['expressRouteConnections'],
        (value) =>
            pulumi.decodeObjectList(value, ExpressRouteConnection.fromMap),
      ),
      expressRouteGatewayName: pulumi.decodeOptionalInput(
        map['expressRouteGatewayName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      virtualHub: pulumi.decodeObjectInput(
        map['virtualHub'],
        VirtualHubId.fromMap,
      ),
    );
  }
}
