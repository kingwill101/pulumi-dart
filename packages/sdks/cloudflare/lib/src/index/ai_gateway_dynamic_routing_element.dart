// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_gateway_dynamic_routing_element_outputs.dart';
import 'ai_gateway_dynamic_routing_element_properties.dart';

class const AiGatewayDynamicRoutingElement({
  required final pulumi.Input<String> id,
  required final pulumi.Input<AiGatewayDynamicRoutingElementOutputs> outputs,
  final pulumi.Input<AiGatewayDynamicRoutingElementProperties?>? properties,

  /// Available values: "start", "conditional", "percentage", "rate", "model", "end".
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'outputs':
          pulumi.Input.mapInputValue<
            AiGatewayDynamicRoutingElementOutputs,
            Map<String, dynamic>
          >(outputs, (value) => value.toMap()),
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            AiGatewayDynamicRoutingElementProperties,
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
        AiGatewayDynamicRoutingElementOutputs.fromMap,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        AiGatewayDynamicRoutingElementProperties.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
