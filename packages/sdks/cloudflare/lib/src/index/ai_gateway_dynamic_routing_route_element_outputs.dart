// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_gateway_dynamic_routing_route_element_outputs_fallback.dart';
import 'ai_gateway_dynamic_routing_route_element_outputs_false.dart';
import 'ai_gateway_dynamic_routing_route_element_outputs_next.dart';
import 'ai_gateway_dynamic_routing_route_element_outputs_success.dart';
import 'ai_gateway_dynamic_routing_route_element_outputs_true.dart';

class const AiGatewayDynamicRoutingRouteElementOutputs({
  final pulumi.Input<String?>? elementId,
  final pulumi.Input<AiGatewayDynamicRoutingRouteElementOutputsFallback?>?
  fallback,
  final pulumi.Input<AiGatewayDynamicRoutingRouteElementOutputsFalse?>? false_,
  final pulumi.Input<AiGatewayDynamicRoutingRouteElementOutputsNext?>? next,
  final pulumi.Input<AiGatewayDynamicRoutingRouteElementOutputsSuccess?>?
  success,
  final pulumi.Input<AiGatewayDynamicRoutingRouteElementOutputsTrue?>? true_,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'elementId': ?elementId,
      'fallback':
          ?pulumi.Input.mapOptionalInputValue<
            AiGatewayDynamicRoutingRouteElementOutputsFallback,
            Map<String, dynamic>
          >(fallback, (value) => value.toMap()),
      'false':
          ?pulumi.Input.mapOptionalInputValue<
            AiGatewayDynamicRoutingRouteElementOutputsFalse,
            Map<String, dynamic>
          >(false_, (value) => value.toMap()),
      'next':
          ?pulumi.Input.mapOptionalInputValue<
            AiGatewayDynamicRoutingRouteElementOutputsNext,
            Map<String, dynamic>
          >(next, (value) => value.toMap()),
      'success':
          ?pulumi.Input.mapOptionalInputValue<
            AiGatewayDynamicRoutingRouteElementOutputsSuccess,
            Map<String, dynamic>
          >(success, (value) => value.toMap()),
      'true':
          ?pulumi.Input.mapOptionalInputValue<
            AiGatewayDynamicRoutingRouteElementOutputsTrue,
            Map<String, dynamic>
          >(true_, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      elementId: pulumi.decodeOptionalInput(
        map['elementId'],
        pulumi.decodeString,
      ),
      fallback: pulumi.decodeOptionalObjectInput(
        map['fallback'],
        AiGatewayDynamicRoutingRouteElementOutputsFallback.fromMap,
      ),
      false_: pulumi.decodeOptionalObjectInput(
        map['false'],
        AiGatewayDynamicRoutingRouteElementOutputsFalse.fromMap,
      ),
      next: pulumi.decodeOptionalObjectInput(
        map['next'],
        AiGatewayDynamicRoutingRouteElementOutputsNext.fromMap,
      ),
      success: pulumi.decodeOptionalObjectInput(
        map['success'],
        AiGatewayDynamicRoutingRouteElementOutputsSuccess.fromMap,
      ),
      true_: pulumi.decodeOptionalObjectInput(
        map['true'],
        AiGatewayDynamicRoutingRouteElementOutputsTrue.fromMap,
      ),
    );
  }
}
