// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_containerregistry_get_connected_registry_args_doc}
/// Arguments for getConnectedRegistry.
/// {@endtemplate}
/// {@macro pulumi_containerregistry_get_connected_registry_args_doc}
class const GetConnectedRegistryArgs({
  /// The name of the connected registry.
  required final pulumi.Input<String> connectedRegistryName,

  /// The name of the container registry.
  required final pulumi.Input<String> registryName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectedRegistryName': connectedRegistryName,
      'registryName': registryName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectedRegistryName: pulumi.decodeInput(
        map['connectedRegistryName'],
        pulumi.decodeString,
      ),
      registryName: pulumi.decodeInput(
        map['registryName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
