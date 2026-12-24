// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_sql_get_managed_instance_private_endpoint_connection_args_doc}
/// Arguments for getManagedInstancePrivateEndpointConnection.
/// {@endtemplate}
/// {@macro pulumi_sql_get_managed_instance_private_endpoint_connection_args_doc}
class const GetManagedInstancePrivateEndpointConnectionArgs({
  /// The name of the managed instance.
  required final pulumi.Input<String> managedInstanceName,

  /// The name of the private endpoint connection.
  required final pulumi.Input<String> privateEndpointConnectionName,

  /// The name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'managedInstanceName': managedInstanceName,
      'privateEndpointConnectionName': privateEndpointConnectionName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      managedInstanceName: pulumi.decodeInput(
        map['managedInstanceName'],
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
