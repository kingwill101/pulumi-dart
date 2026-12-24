// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apimanagement_gateway_api_gateway_api_args_doc}
/// The set of arguments for GatewayApi.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_gateway_api_gateway_api_args_doc}
class const GatewayApiArgs({
  /// The Identifier of the API Management API within the API Management Service. Changing this forces a new API Management Gateway API to be created.
  required final pulumi.Input<String> apiId,

  /// The Identifier for the API Management Gateway. Changing this forces a new API Management Gateway API to be created.
  required final pulumi.Input<String> gatewayId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'apiId': apiId, 'gatewayId': gatewayId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiId: pulumi.decodeInput(map['apiId'], pulumi.decodeString),
      gatewayId: pulumi.decodeInput(map['gatewayId'], pulumi.decodeString),
    );
  }
}
