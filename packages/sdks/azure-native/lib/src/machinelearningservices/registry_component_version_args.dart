// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'component_version_properties.dart';

/// {@template pulumi_machinelearningservices_registry_component_version_args_doc}
/// The set of arguments for RegistryComponentVersion.
/// {@endtemplate}
/// {@macro pulumi_machinelearningservices_registry_component_version_args_doc}
class const RegistryComponentVersionArgs({
  /// Container name.
  required final pulumi.Input<String> componentName,

  /// [Required] Additional attributes of the entity.
  required final pulumi.Input<ComponentVersionProperties> properties,

  /// Name of Azure Machine Learning registry. This is case-insensitive
  required final pulumi.Input<String> registryName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Version identifier.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'componentName': componentName,
      'properties':
          pulumi.Input.mapInputValue<
            ComponentVersionProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'registryName': registryName,
      'resourceGroupName': resourceGroupName,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      componentName: pulumi.decodeInput(
        map['componentName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeObjectInput(
        map['properties'],
        ComponentVersionProperties.fromMap,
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
