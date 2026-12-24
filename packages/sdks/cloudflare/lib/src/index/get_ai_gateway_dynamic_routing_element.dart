// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_ai_gateway_dynamic_routing_element_outputs.dart';
import 'get_ai_gateway_dynamic_routing_element_properties.dart';

class const GetAiGatewayDynamicRoutingElement({
  required final pulumi.Input<String> id,
  required final pulumi.Input<GetAiGatewayDynamicRoutingElementOutputs> outputs,
  required final pulumi.Input<GetAiGatewayDynamicRoutingElementProperties>
  properties,

  /// Available values: "start", "conditional", "percentage", "rate", "model", "end".
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'outputs':
          pulumi.Input.mapInputValue<
            GetAiGatewayDynamicRoutingElementOutputs,
            Map<String, dynamic>
          >(outputs, (value) => value.toMap()),
      'properties':
          pulumi.Input.mapInputValue<
            GetAiGatewayDynamicRoutingElementProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      outputs: pulumi.decodeObjectInput(
        map['outputs'],
        GetAiGatewayDynamicRoutingElementOutputs.fromMap,
      ),
      properties: pulumi.decodeObjectInput(
        map['properties'],
        GetAiGatewayDynamicRoutingElementProperties.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
