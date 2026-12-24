// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_gateway_dynamic_routing_route_element_outputs.dart';
import 'ai_gateway_dynamic_routing_route_element_properties.dart';

class const AiGatewayDynamicRoutingRouteElement({
  final pulumi.Input<String?>? id,
  final pulumi.Input<AiGatewayDynamicRoutingRouteElementOutputs?>? outputs,
  final pulumi.Input<AiGatewayDynamicRoutingRouteElementProperties?>?
  properties,

  /// Available values: "start", "conditional", "percentage", "rate", "model", "end".
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'outputs':
          ?pulumi.Input.mapOptionalInputValue<
            AiGatewayDynamicRoutingRouteElementOutputs,
            Map<String, dynamic>
          >(outputs, (value) => value.toMap()),
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            AiGatewayDynamicRoutingRouteElementProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      outputs: pulumi.decodeOptionalObjectInput(
        map['outputs'],
        AiGatewayDynamicRoutingRouteElementOutputs.fromMap,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        AiGatewayDynamicRoutingRouteElementProperties.fromMap,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
