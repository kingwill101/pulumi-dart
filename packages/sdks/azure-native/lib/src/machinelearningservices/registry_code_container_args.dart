// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'code_container_properties.dart';

/// {@template pulumi_machinelearningservices_registry_code_container_args_doc}
/// The set of arguments for RegistryCodeContainer.
/// {@endtemplate}
/// {@macro pulumi_machinelearningservices_registry_code_container_args_doc}
class const RegistryCodeContainerArgs({
  /// Container name.
  final pulumi.Input<String?>? codeName,

  /// [Required] Additional attributes of the entity.
  required final pulumi.Input<CodeContainerProperties> properties,

  /// Name of Azure Machine Learning registry. This is case-insensitive
  required final pulumi.Input<String> registryName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'codeName': ?codeName,
      'properties':
          pulumi.Input.mapInputValue<
            CodeContainerProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'registryName': registryName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      codeName: pulumi.decodeOptionalInput(
        map['codeName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeObjectInput(
        map['properties'],
        CodeContainerProperties.fromMap,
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
