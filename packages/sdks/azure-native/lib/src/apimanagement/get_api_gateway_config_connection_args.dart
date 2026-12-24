// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apimanagement_get_api_gateway_config_connection_args_doc}
/// Arguments for getApiGatewayConfigConnection.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_get_api_gateway_config_connection_args_doc}
class const GetApiGatewayConfigConnectionArgs({
  /// The name of the API Management gateway config connection.
  required final pulumi.Input<String> configConnectionName,

  /// The name of the API Management gateway.
  required final pulumi.Input<String> gatewayName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configConnectionName': configConnectionName,
      'gatewayName': gatewayName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configConnectionName: pulumi.decodeInput(
        map['configConnectionName'],
        pulumi.decodeString,
      ),
      gatewayName: pulumi.decodeInput(map['gatewayName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
