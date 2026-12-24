// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'parameter_specification.dart';
import 'pipeline_folder.dart';
import 'pipeline_policy.dart';
import 'variable_specification.dart';

/// {@template pulumi_datafactory_pipeline_args_doc}
/// The set of arguments for Pipeline.
/// {@endtemplate}
/// {@macro pulumi_datafactory_pipeline_args_doc}
class const PipelineArgs({
  /// List of activities in pipeline.
  final pulumi.Input<List<dynamic>?>? activities,

  /// List of tags that can be used for describing the Pipeline.
  final pulumi.Input<List<dynamic>?>? annotations,

  /// The max number of concurrent runs for the pipeline.
  final pulumi.Input<int?>? concurrency,

  /// The description of the pipeline.
  final pulumi.Input<String?>? description,

  /// The factory name.
  required final pulumi.Input<String> factoryName,

  /// The folder that this Pipeline is in. If not specified, Pipeline will appear at the root level.
  final pulumi.Input<PipelineFolder?>? folder,

  /// List of parameters for pipeline.
  final pulumi.Input<Map<String, ParameterSpecification>?>? parameters,

  /// The pipeline name.
  final pulumi.Input<String?>? pipelineName,

  /// Pipeline Policy.
  final pulumi.Input<PipelinePolicy?>? policy,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Dimensions emitted by Pipeline.
  final pulumi.Input<dynamic>? runDimensions,

  /// List of variables for pipeline.
  final pulumi.Input<Map<String, VariableSpecification>?>? variables,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activities': ?activities,
      'annotations': ?annotations,
      'concurrency': ?concurrency,
      'description': ?description,
      'factoryName': factoryName,
      'folder':
          ?pulumi.Input.mapOptionalInputValue<
            PipelineFolder,
            Map<String, dynamic>
          >(folder, (value) => value.toMap()),
      'parameters':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, ParameterSpecification>,
            Map<String, Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeMapValues<
                  ParameterSpecification,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'pipelineName': ?pipelineName,
      'policy':
          ?pulumi.Input.mapOptionalInputValue<
            PipelinePolicy,
            Map<String, dynamic>
          >(policy, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'runDimensions': ?runDimensions,
      'variables':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, VariableSpecification>,
            Map<String, Map<String, dynamic>>
          >(
            variables,
            (value) =>
                pulumi.Input.encodeMapValues<
                  VariableSpecification,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activities: pulumi.decodeOptionalInput(
        map['activities'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      concurrency: pulumi.decodeOptionalInput(
        map['concurrency'],
        pulumi.decodeInt,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      factoryName: pulumi.decodeInput(map['factoryName'], pulumi.decodeString),
      folder: pulumi.decodeOptionalObjectInput(
        map['folder'],
        PipelineFolder.fromMap,
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) =>
            pulumi.decodeObjectMap(value, ParameterSpecification.fromMap),
      ),
      pipelineName: pulumi.decodeOptionalInput(
        map['pipelineName'],
        pulumi.decodeString,
      ),
      policy: pulumi.decodeOptionalObjectInput(
        map['policy'],
        PipelinePolicy.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      runDimensions: pulumi.decodeOptionalInput(
        map['runDimensions'],
        (value) => value,
      ),
      variables: pulumi.decodeOptionalInput(
        map['variables'],
        (value) => pulumi.decodeObjectMap(value, VariableSpecification.fromMap),
      ),
    );
  }
}
