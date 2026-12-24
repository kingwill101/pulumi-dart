// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_gateway_dynamic_routing_element_outputs_fallback.dart';
import 'ai_gateway_dynamic_routing_element_outputs_false.dart';
import 'ai_gateway_dynamic_routing_element_outputs_next.dart';
import 'ai_gateway_dynamic_routing_element_outputs_success.dart';
import 'ai_gateway_dynamic_routing_element_outputs_true.dart';

class const AiGatewayDynamicRoutingElementOutputs({
  final pulumi.Input<String?>? elementId,
  final pulumi.Input<AiGatewayDynamicRoutingElementOutputsFallback?>? fallback,
  final pulumi.Input<AiGatewayDynamicRoutingElementOutputsFalse?>? false_,
  final pulumi.Input<AiGatewayDynamicRoutingElementOutputsNext?>? next,
  final pulumi.Input<AiGatewayDynamicRoutingElementOutputsSuccess?>? success,
  final pulumi.Input<AiGatewayDynamicRoutingElementOutputsTrue?>? true_,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'elementId': ?elementId,
      'fallback':
          ?pulumi.Input.mapOptionalInputValue<
            AiGatewayDynamicRoutingElementOutputsFallback,
            Map<String, dynamic>
          >(fallback, (value) => value.toMap()),
      'false':
          ?pulumi.Input.mapOptionalInputValue<
            AiGatewayDynamicRoutingElementOutputsFalse,
            Map<String, dynamic>
          >(false_, (value) => value.toMap()),
      'next':
          ?pulumi.Input.mapOptionalInputValue<
            AiGatewayDynamicRoutingElementOutputsNext,
            Map<String, dynamic>
          >(next, (value) => value.toMap()),
      'success':
          ?pulumi.Input.mapOptionalInputValue<
            AiGatewayDynamicRoutingElementOutputsSuccess,
            Map<String, dynamic>
          >(success, (value) => value.toMap()),
      'true':
          ?pulumi.Input.mapOptionalInputValue<
            AiGatewayDynamicRoutingElementOutputsTrue,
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
        AiGatewayDynamicRoutingElementOutputsFallback.fromMap,
      ),
      false_: pulumi.decodeOptionalObjectInput(
        map['false'],
        AiGatewayDynamicRoutingElementOutputsFalse.fromMap,
      ),
      next: pulumi.decodeOptionalObjectInput(
        map['next'],
        AiGatewayDynamicRoutingElementOutputsNext.fromMap,
      ),
      success: pulumi.decodeOptionalObjectInput(
        map['success'],
        AiGatewayDynamicRoutingElementOutputsSuccess.fromMap,
      ),
      true_: pulumi.decodeOptionalObjectInput(
        map['true'],
        AiGatewayDynamicRoutingElementOutputsTrue.fromMap,
      ),
    );
  }
}
