// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'model_container_properties.dart';

/// {@template pulumi_machinelearningservices_registry_model_container_args_doc}
/// The set of arguments for RegistryModelContainer.
/// {@endtemplate}
/// {@macro pulumi_machinelearningservices_registry_model_container_args_doc}
class const RegistryModelContainerArgs({
  /// Container name. This is case-sensitive.
  final pulumi.Input<String?>? modelName,

  /// [Required] Additional attributes of the entity.
  required final pulumi.Input<ModelContainerProperties> properties,

  /// Name of Azure Machine Learning registry. This is case-insensitive
  required final pulumi.Input<String> registryName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'modelName': ?modelName,
      'properties':
          pulumi.Input.mapInputValue<
            ModelContainerProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'registryName': registryName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      modelName: pulumi.decodeOptionalInput(
        map['modelName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeObjectInput(
        map['properties'],
        ModelContainerProperties.fromMap,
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
