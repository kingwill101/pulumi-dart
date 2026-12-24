// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_kusto_get_managed_private_endpoint_args_doc}
/// Arguments for getManagedPrivateEndpoint.
/// {@endtemplate}
/// {@macro pulumi_kusto_get_managed_private_endpoint_args_doc}
class const GetManagedPrivateEndpointArgs({
  /// The name of the Kusto cluster.
  required final pulumi.Input<String> clusterName,

  /// The name of the managed private endpoint.
  required final pulumi.Input<String> managedPrivateEndpointName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterName': clusterName,
      'managedPrivateEndpointName': managedPrivateEndpointName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterName: pulumi.decodeInput(map['clusterName'], pulumi.decodeString),
      managedPrivateEndpointName: pulumi.decodeInput(
        map['managedPrivateEndpointName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
