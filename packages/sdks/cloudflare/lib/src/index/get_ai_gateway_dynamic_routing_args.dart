// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_ai_gateway_dynamic_routing_get_ai_gateway_dynamic_routing_args_doc}
/// Arguments for getAiGatewayDynamicRouting.
/// {@endtemplate}
/// {@macro pulumi_index_get_ai_gateway_dynamic_routing_get_ai_gateway_dynamic_routing_args_doc}
class const GetAiGatewayDynamicRoutingArgs({
  final pulumi.Input<String?>? accountId,
  required final pulumi.Input<String> gatewayId,

  /// The ID of this resource.
  required final pulumi.Input<String> id,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'gatewayId': gatewayId,
      'id': id,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      gatewayId: pulumi.decodeInput(map['gatewayId'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
    );
  }
}
