// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_privatelink_get_service_endpoint_connections_get_service_endpoint_connections_args_doc}
/// Arguments for getServiceEndpointConnections.
/// {@endtemplate}
/// {@macro pulumi_privatelink_get_service_endpoint_connections_get_service_endpoint_connections_args_doc}
class const GetServiceEndpointConnectionsArgs({
  /// The name of the resource group in which the private link service resides.
  required final pulumi.Input<String> resourceGroupName,

  /// The resource ID of the private link service.
  required final pulumi.Input<String> serviceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'serviceId': serviceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceId: pulumi.decodeInput(map['serviceId'], pulumi.decodeString),
    );
  }
}
