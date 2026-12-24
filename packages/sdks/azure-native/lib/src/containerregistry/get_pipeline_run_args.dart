// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_containerregistry_get_pipeline_run_args_doc}
/// Arguments for getPipelineRun.
/// {@endtemplate}
/// {@macro pulumi_containerregistry_get_pipeline_run_args_doc}
class const GetPipelineRunArgs({
  /// The name of the pipeline run.
  required final pulumi.Input<String> pipelineRunName,

  /// The name of the container registry.
  required final pulumi.Input<String> registryName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'pipelineRunName': pipelineRunName,
      'registryName': registryName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pipelineRunName: pulumi.decodeInput(
        map['pipelineRunName'],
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
