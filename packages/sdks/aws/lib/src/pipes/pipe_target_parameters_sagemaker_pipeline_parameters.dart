// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pipe_target_parameters_sagemaker_pipeline_parameters_pipeline_parameter.dart';

class const PipeTargetParametersSagemakerPipelineParameters({
  /// List of Parameter names and values for SageMaker AI Model Building Pipeline execution. See `pipelineParameter` Block for details.
  final pulumi.Input<
    List<PipeTargetParametersSagemakerPipelineParametersPipelineParameter>?
  >?
  pipelineParameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'pipelineParameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              PipeTargetParametersSagemakerPipelineParametersPipelineParameter
            >,
            List<Map<String, dynamic>>
          >(
            pipelineParameters,
            (value) =>
                pulumi.Input.encodeList<
                  PipeTargetParametersSagemakerPipelineParametersPipelineParameter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pipelineParameters: pulumi.decodeOptionalInput(
        map['pipelineParameters'],
        (value) => pulumi.decodeObjectList(
          value,
          PipeTargetParametersSagemakerPipelineParametersPipelineParameter
              .fromMap,
        ),
      ),
    );
  }
}
