// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'code_version_properties.dart';

/// {@template pulumi_machinelearningservices_registry_code_version_args_doc}
/// The set of arguments for RegistryCodeVersion.
/// {@endtemplate}
/// {@macro pulumi_machinelearningservices_registry_code_version_args_doc}
class const RegistryCodeVersionArgs({
  /// Container name.
  required final pulumi.Input<String> codeName,

  /// [Required] Additional attributes of the entity.
  required final pulumi.Input<CodeVersionProperties> properties,

  /// Name of Azure Machine Learning registry. This is case-insensitive
  required final pulumi.Input<String> registryName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Version identifier.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'codeName': codeName,
      'properties':
          pulumi.Input.mapInputValue<
            CodeVersionProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'registryName': registryName,
      'resourceGroupName': resourceGroupName,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      codeName: pulumi.decodeInput(map['codeName'], pulumi.decodeString),
      properties: pulumi.decodeObjectInput(
        map['properties'],
        CodeVersionProperties.fromMap,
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
