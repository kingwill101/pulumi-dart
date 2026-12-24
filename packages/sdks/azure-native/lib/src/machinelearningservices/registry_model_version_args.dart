// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'model_version_properties.dart';

/// {@template pulumi_machinelearningservices_registry_model_version_args_doc}
/// The set of arguments for RegistryModelVersion.
/// {@endtemplate}
/// {@macro pulumi_machinelearningservices_registry_model_version_args_doc}
class const RegistryModelVersionArgs({
  /// Container name. This is case-sensitive.
  required final pulumi.Input<String> modelName,

  /// [Required] Additional attributes of the entity.
  required final pulumi.Input<ModelVersionProperties> properties,

  /// Name of Azure Machine Learning registry. This is case-insensitive
  required final pulumi.Input<String> registryName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Version identifier. This is case-sensitive.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'modelName': modelName,
      'properties':
          pulumi.Input.mapInputValue<
            ModelVersionProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'registryName': registryName,
      'resourceGroupName': resourceGroupName,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      modelName: pulumi.decodeInput(map['modelName'], pulumi.decodeString),
      properties: pulumi.decodeObjectInput(
        map['properties'],
        ModelVersionProperties.fromMap,
      ),
      registryName: pulumi.decodeInput(
        map['registryName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
