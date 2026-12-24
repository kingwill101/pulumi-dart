// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pipeline_ready_condition_response.dart';
import 'targets_present_condition_response.dart';
import 'targets_type_condition_response.dart';

/// PipelineCondition contains all conditions relevant to a Delivery Pipeline.
class const PipelineConditionResponse({
  /// Details around the Pipeline's overall status.
  required final pulumi.Input<PipelineReadyConditionResponse>
  pipelineReadyCondition,

  /// Details around targets enumerated in the pipeline.
  required final pulumi.Input<TargetsPresentConditionResponse>
  targetsPresentCondition,

  /// Details on the whether the targets enumerated in the pipeline are of the same type.
  required final pulumi.Input<TargetsTypeConditionResponse>
  targetsTypeCondition,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'pipelineReadyCondition':
          pulumi.Input.mapInputValue<
            PipelineReadyConditionResponse,
            Map<String, dynamic>
          >(pipelineReadyCondition, (value) => value.toMap()),
      'targetsPresentCondition':
          pulumi.Input.mapInputValue<
            TargetsPresentConditionResponse,
            Map<String, dynamic>
          >(targetsPresentCondition, (value) => value.toMap()),
      'targetsTypeCondition':
          pulumi.Input.mapInputValue<
            TargetsTypeConditionResponse,
            Map<String, dynamic>
          >(targetsTypeCondition, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pipelineReadyCondition: pulumi.decodeObjectInput(
        map['pipelineReadyCondition'],
        PipelineReadyConditionResponse.fromMap,
      ),
      targetsPresentCondition: pulumi.decodeObjectInput(
        map['targetsPresentCondition'],
        TargetsPresentConditionResponse.fromMap,
      ),
      targetsTypeCondition: pulumi.decodeObjectInput(
        map['targetsTypeCondition'],
        TargetsTypeConditionResponse.fromMap,
      ),
    );
  }
}
