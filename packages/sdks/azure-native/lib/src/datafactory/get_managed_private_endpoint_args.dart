// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_datafactory_get_managed_private_endpoint_args_doc}
/// Arguments for getManagedPrivateEndpoint.
/// {@endtemplate}
/// {@macro pulumi_datafactory_get_managed_private_endpoint_args_doc}
class const GetManagedPrivateEndpointArgs({
  /// The factory name.
  required final pulumi.Input<String> factoryName,

  /// Managed private endpoint name
  required final pulumi.Input<String> managedPrivateEndpointName,

  /// Managed virtual network name
  required final pulumi.Input<String> managedVirtualNetworkName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'factoryName': factoryName,
      'managedPrivateEndpointName': managedPrivateEndpointName,
      'managedVirtualNetworkName': managedVirtualNetworkName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      factoryName: pulumi.decodeInput(map['factoryName'], pulumi.decodeString),
      managedPrivateEndpointName: pulumi.decodeInput(
        map['managedPrivateEndpointName'],
        pulumi.decodeString,
      ),
      managedVirtualNetworkName: pulumi.decodeInput(
        map['managedVirtualNetworkName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
