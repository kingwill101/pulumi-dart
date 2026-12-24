// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_gateway_dynamic_routing_element.dart';

/// {@template pulumi_index_ai_gateway_dynamic_routing_ai_gateway_dynamic_routing_args_doc}
/// The set of arguments for AiGatewayDynamicRouting.
/// {@endtemplate}
/// {@macro pulumi_index_ai_gateway_dynamic_routing_ai_gateway_dynamic_routing_args_doc}
class const AiGatewayDynamicRoutingArgs({
  required final pulumi.Input<String> accountId,
  required final pulumi.Input<List<AiGatewayDynamicRoutingElement>> elements,
  required final pulumi.Input<String> gatewayId,
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'elements':
          pulumi.Input.mapInputValue<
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
      'gatewayId': gatewayId,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      elements: pulumi.decodeInput(
        map['elements'],
        (value) => pulumi.decodeObjectList(
          value,
          AiGatewayDynamicRoutingElement.fromMap,
        ),
      ),
      gatewayId: pulumi.decodeInput(map['gatewayId'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
