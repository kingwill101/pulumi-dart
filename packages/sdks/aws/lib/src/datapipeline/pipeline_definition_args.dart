// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pipeline_definition_parameter_object.dart';
import 'pipeline_definition_parameter_value.dart';
import 'pipeline_definition_pipeline_object.dart';

/// {@template pulumi_datapipeline_pipeline_definition_pipeline_definition_args_doc}
/// The set of arguments for PipelineDefinition.
/// {@endtemplate}
/// {@macro pulumi_datapipeline_pipeline_definition_pipeline_definition_args_doc}
class const PipelineDefinitionArgs({
  /// Configuration block for the parameter objects used in the pipeline definition. See below
  final pulumi.Input<List<PipelineDefinitionParameterObject>?>?
  parameterObjects,

  /// Configuration block for the parameter values used in the pipeline definition. See below
  final pulumi.Input<List<PipelineDefinitionParameterValue>?>? parameterValues,

  /// ID of the pipeline.
  required final pulumi.Input<String> pipelineId,

  /// Configuration block for the objects that define the pipeline. See below
  ///
  /// The following arguments are optional:
  required final pulumi.Input<List<PipelineDefinitionPipelineObject>>
  pipelineObjects,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'parameterObjects':
          ?pulumi.Input.mapOptionalInputValue<
            List<PipelineDefinitionParameterObject>,
            List<Map<String, dynamic>>
          >(
            parameterObjects,
            (value) =>
                pulumi.Input.encodeList<
                  PipelineDefinitionParameterObject,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'parameterValues':
          ?pulumi.Input.mapOptionalInputValue<
            List<PipelineDefinitionParameterValue>,
            List<Map<String, dynamic>>
          >(
            parameterValues,
            (value) =>
                pulumi.Input.encodeList<
                  PipelineDefinitionParameterValue,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'pipelineId': pipelineId,
      'pipelineObjects':
          pulumi.Input.mapInputValue<
            List<PipelineDefinitionPipelineObject>,
            List<Map<String, dynamic>>
          >(
            pipelineObjects,
            (value) =>
                pulumi.Input.encodeList<
                  PipelineDefinitionPipelineObject,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      parameterObjects: pulumi.decodeOptionalInput(
        map['parameterObjects'],
        (value) => pulumi.decodeObjectList(
          value,
          PipelineDefinitionParameterObject.fromMap,
        ),
      ),
      parameterValues: pulumi.decodeOptionalInput(
        map['parameterValues'],
        (value) => pulumi.decodeObjectList(
          value,
          PipelineDefinitionParameterValue.fromMap,
        ),
      ),
      pipelineId: pulumi.decodeInput(map['pipelineId'], pulumi.decodeString),
      pipelineObjects: pulumi.decodeInput(
        map['pipelineObjects'],
        (value) => pulumi.decodeObjectList(
          value,
          PipelineDefinitionPipelineObject.fromMap,
        ),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
