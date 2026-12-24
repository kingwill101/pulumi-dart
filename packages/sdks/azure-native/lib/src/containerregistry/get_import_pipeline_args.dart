// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_containerregistry_get_import_pipeline_args_doc}
/// Arguments for getImportPipeline.
/// {@endtemplate}
/// {@macro pulumi_containerregistry_get_import_pipeline_args_doc}
class const GetImportPipelineArgs({
  /// The name of the import pipeline.
  required final pulumi.Input<String> importPipelineName,

  /// The name of the container registry.
  required final pulumi.Input<String> registryName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'importPipelineName': importPipelineName,
      'registryName': registryName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      importPipelineName: pulumi.decodeInput(
        map['importPipelineName'],
        pulumi.decodeString,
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
