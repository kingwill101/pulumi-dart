// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_ai_gateway_dynamic_routing_element_outputs_fallback.dart';
import 'get_ai_gateway_dynamic_routing_element_outputs_false.dart';
import 'get_ai_gateway_dynamic_routing_element_outputs_next.dart';
import 'get_ai_gateway_dynamic_routing_element_outputs_success.dart';
import 'get_ai_gateway_dynamic_routing_element_outputs_true.dart';

class const GetAiGatewayDynamicRoutingElementOutputs({
  required final pulumi.Input<String> elementId,
  required final pulumi.Input<GetAiGatewayDynamicRoutingElementOutputsFallback>
  fallback,
  required final pulumi.Input<GetAiGatewayDynamicRoutingElementOutputsFalse>
  false_,
  required final pulumi.Input<GetAiGatewayDynamicRoutingElementOutputsNext>
  next,
  required final pulumi.Input<GetAiGatewayDynamicRoutingElementOutputsSuccess>
  success,
  required final pulumi.Input<GetAiGatewayDynamicRoutingElementOutputsTrue>
  true_,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'elementId': elementId,
      'fallback':
          pulumi.Input.mapInputValue<
            GetAiGatewayDynamicRoutingElementOutputsFallback,
            Map<String, dynamic>
          >(fallback, (value) => value.toMap()),
      'false':
          pulumi.Input.mapInputValue<
            GetAiGatewayDynamicRoutingElementOutputsFalse,
            Map<String, dynamic>
          >(false_, (value) => value.toMap()),
      'next':
          pulumi.Input.mapInputValue<
            GetAiGatewayDynamicRoutingElementOutputsNext,
            Map<String, dynamic>
          >(next, (value) => value.toMap()),
      'success':
          pulumi.Input.mapInputValue<
            GetAiGatewayDynamicRoutingElementOutputsSuccess,
            Map<String, dynamic>
          >(success, (value) => value.toMap()),
      'true':
          pulumi.Input.mapInputValue<
            GetAiGatewayDynamicRoutingElementOutputsTrue,
            Map<String, dynamic>
          >(true_, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      elementId: pulumi.decodeInput(map['elementId'], pulumi.decodeString),
      fallback: pulumi.decodeObjectInput(
        map['fallback'],
        GetAiGatewayDynamicRoutingElementOutputsFallback.fromMap,
      ),
      false_: pulumi.decodeObjectInput(
        map['false'],
        GetAiGatewayDynamicRoutingElementOutputsFalse.fromMap,
      ),
      next: pulumi.decodeObjectInput(
        map['next'],
        GetAiGatewayDynamicRoutingElementOutputsNext.fromMap,
      ),
      success: pulumi.decodeObjectInput(
        map['success'],
        GetAiGatewayDynamicRoutingElementOutputsSuccess.fromMap,
      ),
      true_: pulumi.decodeObjectInput(
        map['true'],
        GetAiGatewayDynamicRoutingElementOutputsTrue.fromMap,
      ),
    );
  }
}
