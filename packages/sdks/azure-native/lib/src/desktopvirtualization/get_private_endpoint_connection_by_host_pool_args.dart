// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_desktopvirtualization_get_private_endpoint_connection_by_host_pool_args_doc}
/// Arguments for getPrivateEndpointConnectionByHostPool.
/// {@endtemplate}
/// {@macro pulumi_desktopvirtualization_get_private_endpoint_connection_by_host_pool_args_doc}
class const GetPrivateEndpointConnectionByHostPoolArgs({
  /// The name of the host pool within the specified resource group
  required final pulumi.Input<String> hostPoolName,

  /// The name of the private endpoint connection associated with the Azure resource.
  required final pulumi.Input<String> privateEndpointConnectionName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hostPoolName': hostPoolName,
      'privateEndpointConnectionName': privateEndpointConnectionName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hostPoolName: pulumi.decodeInput(
        map['hostPoolName'],
        pulumi.decodeString,
      ),
      privateEndpointConnectionName: pulumi.decodeInput(
        map['privateEndpointConnectionName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
