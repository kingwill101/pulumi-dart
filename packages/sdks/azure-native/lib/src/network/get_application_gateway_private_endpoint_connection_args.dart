// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_application_gateway_private_endpoint_connection_args_doc}
/// Arguments for getApplicationGatewayPrivateEndpointConnection.
/// {@endtemplate}
/// {@macro pulumi_network_get_application_gateway_private_endpoint_connection_args_doc}
class const GetApplicationGatewayPrivateEndpointConnectionArgs({
  /// The name of the application gateway.
  required final pulumi.Input<String> applicationGatewayName,

  /// The name of the application gateway private endpoint connection.
  required final pulumi.Input<String> connectionName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationGatewayName': applicationGatewayName,
      'connectionName': connectionName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationGatewayName: pulumi.decodeInput(
        map['applicationGatewayName'],
        pulumi.decodeString,
      ),
      connectionName: pulumi.decodeInput(
        map['connectionName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
