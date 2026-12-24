// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'environment_container_properties.dart';

/// {@template pulumi_machinelearningservices_registry_environment_container_args_doc}
/// The set of arguments for RegistryEnvironmentContainer.
/// {@endtemplate}
/// {@macro pulumi_machinelearningservices_registry_environment_container_args_doc}
class const RegistryEnvironmentContainerArgs({
  /// Container name. This is case-sensitive.
  final pulumi.Input<String?>? environmentName,

  /// [Required] Additional attributes of the entity.
  required final pulumi.Input<EnvironmentContainerProperties> properties,

  /// Name of Azure Machine Learning registry. This is case-insensitive
  required final pulumi.Input<String> registryName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'environmentName': ?environmentName,
      'properties':
          pulumi.Input.mapInputValue<
            EnvironmentContainerProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'registryName': registryName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      environmentName: pulumi.decodeOptionalInput(
        map['environmentName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeObjectInput(
        map['properties'],
        EnvironmentContainerProperties.fromMap,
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
