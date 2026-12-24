// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_containerregistry_get_export_pipeline_args_doc}
/// Arguments for getExportPipeline.
/// {@endtemplate}
/// {@macro pulumi_containerregistry_get_export_pipeline_args_doc}
class const GetExportPipelineArgs({
  /// The name of the export pipeline.
  required final pulumi.Input<String> exportPipelineName,

  /// The name of the container registry.
  required final pulumi.Input<String> registryName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exportPipelineName': exportPipelineName,
      'registryName': registryName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exportPipelineName: pulumi.decodeInput(
        map['exportPipelineName'],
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
