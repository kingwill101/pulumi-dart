// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_iotoperations_get_registry_endpoint_args_doc}
/// Arguments for getRegistryEndpoint.
/// {@endtemplate}
/// {@macro pulumi_iotoperations_get_registry_endpoint_args_doc}
class const GetRegistryEndpointArgs({
  /// Name of instance.
  required final pulumi.Input<String> instanceName,

  /// Name of RegistryEndpoint resource
  required final pulumi.Input<String> registryEndpointName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceName': instanceName,
      'registryEndpointName': registryEndpointName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceName: pulumi.decodeInput(
        map['instanceName'],
        pulumi.decodeString,
      ),
      registryEndpointName: pulumi.decodeInput(
        map['registryEndpointName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
