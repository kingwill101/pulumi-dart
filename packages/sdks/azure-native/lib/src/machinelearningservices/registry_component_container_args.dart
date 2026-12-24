// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'component_container_properties.dart';

/// {@template pulumi_machinelearningservices_registry_component_container_args_doc}
/// The set of arguments for RegistryComponentContainer.
/// {@endtemplate}
/// {@macro pulumi_machinelearningservices_registry_component_container_args_doc}
class const RegistryComponentContainerArgs({
  /// Container name.
  final pulumi.Input<String?>? componentName,

  /// [Required] Additional attributes of the entity.
  required final pulumi.Input<ComponentContainerProperties> properties,

  /// Name of Azure Machine Learning registry. This is case-insensitive
  required final pulumi.Input<String> registryName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'componentName': ?componentName,
      'properties':
          pulumi.Input.mapInputValue<
            ComponentContainerProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'registryName': registryName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      componentName: pulumi.decodeOptionalInput(
        map['componentName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeObjectInput(
        map['properties'],
        ComponentContainerProperties.fromMap,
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
