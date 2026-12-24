// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_service_gateway_args_doc}
/// Arguments for getServiceGateway.
/// {@endtemplate}
/// {@macro pulumi_network_get_service_gateway_args_doc}
class const GetServiceGatewayArgs({
  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the service gateway.
  required final pulumi.Input<String> serviceGatewayName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'serviceGatewayName': serviceGatewayName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceGatewayName: pulumi.decodeInput(
        map['serviceGatewayName'],
        pulumi.decodeString,
      ),
    );
  }
}
