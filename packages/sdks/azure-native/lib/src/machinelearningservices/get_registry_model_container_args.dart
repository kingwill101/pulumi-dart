// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_machinelearningservices_get_registry_model_container_args_doc}
/// Arguments for getRegistryModelContainer.
/// {@endtemplate}
/// {@macro pulumi_machinelearningservices_get_registry_model_container_args_doc}
class const GetRegistryModelContainerArgs({
  /// Container name. This is case-sensitive.
  required final pulumi.Input<String> modelName,

  /// Name of Azure Machine Learning registry. This is case-insensitive
  required final pulumi.Input<String> registryName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'modelName': modelName,
      'registryName': registryName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      modelName: pulumi.decodeInput(map['modelName'], pulumi.decodeString),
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
