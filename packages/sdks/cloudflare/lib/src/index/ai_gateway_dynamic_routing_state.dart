// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_gateway_dynamic_routing_deployment.dart';
import 'ai_gateway_dynamic_routing_element.dart';
import 'ai_gateway_dynamic_routing_route.dart';
import 'ai_gateway_dynamic_routing_version.dart';

/// Input properties used for looking up and filtering AiGatewayDynamicRouting resources.
class const AiGatewayDynamicRoutingState({
  final pulumi.Input<String?>? accountId,
  final pulumi.Input<String?>? createdAt,
  final pulumi.Input<AiGatewayDynamicRoutingDeployment?>? deployment,
  final pulumi.Input<List<AiGatewayDynamicRoutingElement>?>? elements,
  final pulumi.Input<String?>? gatewayId,
  final pulumi.Input<String?>? modifiedAt,
  final pulumi.Input<String?>? name,
  final pulumi.Input<AiGatewayDynamicRoutingRoute?>? route,
  final pulumi.Input<bool?>? success,
  final pulumi.Input<AiGatewayDynamicRoutingVersion?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'createdAt': ?createdAt,
      'deployment':
          ?pulumi.Input.mapOptionalInputValue<
            AiGatewayDynamicRoutingDeployment,
            Map<String, dynamic>
          >(deployment, (value) => value.toMap()),
      'elements':
          ?pulumi.Input.mapOptionalInputValue<
            List<AiGatewayDynamicRoutingElement>,
            List<Map<String, dynamic>>
          >(
            elements,
            (value) =>
                pulumi.Input.encodeList<
                  AiGatewayDynamicRoutingElement,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'gatewayId': ?gatewayId,
      'modifiedAt': ?modifiedAt,
      'name': ?name,
      'route':
          ?pulumi.Input.mapOptionalInputValue<
            AiGatewayDynamicRoutingRoute,
            Map<String, dynamic>
          >(route, (value) => value.toMap()),
      'success': ?success,
      'version':
          ?pulumi.Input.mapOptionalInputValue<
            AiGatewayDynamicRoutingVersion,
            Map<String, dynamic>
          >(version, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      deployment: pulumi.decodeOptionalObjectInput(
        map['deployment'],
        AiGatewayDynamicRoutingDeployment.fromMap,
      ),
      elements: pulumi.decodeOptionalInput(
        map['elements'],
        (value) => pulumi.decodeObjectList(
          value,
          AiGatewayDynamicRoutingElement.fromMap,
        ),
      ),
      gatewayId: pulumi.decodeOptionalInput(
        map['gatewayId'],
        pulumi.decodeString,
      ),
      modifiedAt: pulumi.decodeOptionalInput(
        map['modifiedAt'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      route: pulumi.decodeOptionalObjectInput(
        map['route'],
        AiGatewayDynamicRoutingRoute.fromMap,
      ),
      success: pulumi.decodeOptionalInput(map['success'], pulumi.decodeBool),
      version: pulumi.decodeOptionalObjectInput(
        map['version'],
        AiGatewayDynamicRoutingVersion.fromMap,
      ),
    );
  }
}
