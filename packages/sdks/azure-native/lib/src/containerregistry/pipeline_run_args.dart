// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pipeline_run_request.dart';

/// {@template pulumi_containerregistry_pipeline_run_args_doc}
/// The set of arguments for PipelineRun.
/// {@endtemplate}
/// {@macro pulumi_containerregistry_pipeline_run_args_doc}
class const PipelineRunArgs({
  /// How the pipeline run should be forced to recreate even if the pipeline run configuration has not changed.
  final pulumi.Input<String?>? forceUpdateTag,

  /// The name of the pipeline run.
  final pulumi.Input<String?>? pipelineRunName,

  /// The name of the container registry.
  required final pulumi.Input<String> registryName,

  /// The request parameters for a pipeline run.
  final pulumi.Input<PipelineRunRequest?>? request,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'forceUpdateTag': ?forceUpdateTag,
      'pipelineRunName': ?pipelineRunName,
      'registryName': registryName,
      'request':
          ?pulumi.Input.mapOptionalInputValue<
            PipelineRunRequest,
            Map<String, dynamic>
          >(request, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      forceUpdateTag: pulumi.decodeOptionalInput(
        map['forceUpdateTag'],
        pulumi.decodeString,
      ),
      pipelineRunName: pulumi.decodeOptionalInput(
        map['pipelineRunName'],
        pulumi.decodeString,
      ),
      registryName: pulumi.decodeInput(
        map['registryName'],
        pulumi.decodeString,
      ),
      request: pulumi.decodeOptionalObjectInput(
        map['request'],
        PipelineRunRequest.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
