// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_gateway_dynamic_routing_route_deployment.dart';
import 'ai_gateway_dynamic_routing_route_element.dart';
import 'ai_gateway_dynamic_routing_route_version.dart';

class const AiGatewayDynamicRoutingRoute({
  final pulumi.Input<String?>? accountTag,
  final pulumi.Input<String?>? createdAt,
  final pulumi.Input<AiGatewayDynamicRoutingRouteDeployment?>? deployment,
  final pulumi.Input<List<AiGatewayDynamicRoutingRouteElement>?>? elements,
  final pulumi.Input<String?>? gatewayId,
  final pulumi.Input<String?>? id,
  final pulumi.Input<String?>? modifiedAt,
  final pulumi.Input<String?>? name,
  final pulumi.Input<AiGatewayDynamicRoutingRouteVersion?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountTag': ?accountTag,
      'createdAt': ?createdAt,
      'deployment':
          ?pulumi.Input.mapOptionalInputValue<
            AiGatewayDynamicRoutingRouteDeployment,
            Map<String, dynamic>
          >(deployment, (value) => value.toMap()),
      'elements':
          ?pulumi.Input.mapOptionalInputValue<
            List<AiGatewayDynamicRoutingRouteElement>,
            List<Map<String, dynamic>>
          >(
            elements,
            (value) =>
                pulumi.Input.encodeList<
                  AiGatewayDynamicRoutingRouteElement,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'gatewayId': ?gatewayId,
      'id': ?id,
      'modifiedAt': ?modifiedAt,
      'name': ?name,
      'version':
          ?pulumi.Input.mapOptionalInputValue<
            AiGatewayDynamicRoutingRouteVersion,
            Map<String, dynamic>
          >(version, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountTag: pulumi.decodeOptionalInput(
        map['accountTag'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      deployment: pulumi.decodeOptionalObjectInput(
        map['deployment'],
        AiGatewayDynamicRoutingRouteDeployment.fromMap,
      ),
      elements: pulumi.decodeOptionalInput(
        map['elements'],
        (value) => pulumi.decodeObjectList(
          value,
          AiGatewayDynamicRoutingRouteElement.fromMap,
        ),
      ),
      gatewayId: pulumi.decodeOptionalInput(
        map['gatewayId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      modifiedAt: pulumi.decodeOptionalInput(
        map['modifiedAt'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      version: pulumi.decodeOptionalObjectInput(
        map['version'],
        AiGatewayDynamicRoutingRouteVersion.fromMap,
      ),
    );
  }
}
