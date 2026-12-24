// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_machinelearningservices_get_registry_model_version_args_doc}
/// Arguments for getRegistryModelVersion.
/// {@endtemplate}
/// {@macro pulumi_machinelearningservices_get_registry_model_version_args_doc}
class const GetRegistryModelVersionArgs({
  /// Container name. This is case-sensitive.
  required final pulumi.Input<String> modelName,

  /// Name of Azure Machine Learning registry. This is case-insensitive
  required final pulumi.Input<String> registryName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Version identifier. This is case-sensitive.
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'modelName': modelName,
      'registryName': registryName,
      'resourceGroupName': resourceGroupName,
      'version': version,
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
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
