// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pipe_target_parameters_ecs_task_parameters_overrides_container_override.dart';
import 'pipe_target_parameters_ecs_task_parameters_overrides_ephemeral_storage.dart';
import 'pipe_target_parameters_ecs_task_parameters_overrides_inference_accelerator_override.dart';

class const PipeTargetParametersEcsTaskParametersOverrides({
  /// One or more container overrides that are sent to a task. See `containerOverride` Block for details.
  final pulumi.Input<
    List<PipeTargetParametersEcsTaskParametersOverridesContainerOverride>?
  >?
  containerOverrides,

  /// CPU override for the task.
  final pulumi.Input<String?>? cpu,

  /// Ephemeral storage setting override for the task. See `ephemeralStorage` Block for details.
  final pulumi.Input<
    PipeTargetParametersEcsTaskParametersOverridesEphemeralStorage?
  >?
  ephemeralStorage,

  /// ARN of the task execution IAM role override for the task.
  final pulumi.Input<String?>? executionRoleArn,

  /// List of Elastic Inference accelerator overrides for the task. See `inferenceAcceleratorOverride` Block for details.
  final pulumi.Input<
    List<
      PipeTargetParametersEcsTaskParametersOverridesInferenceAcceleratorOverride
    >?
  >?
  inferenceAcceleratorOverrides,

  /// Memory override for the task.
  final pulumi.Input<String?>? memory,

  /// ARN of the IAM role that containers in this task can assume. All containers in this task are granted the permissions that are specified in this role.
  final pulumi.Input<String?>? taskRoleArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerOverrides':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              PipeTargetParametersEcsTaskParametersOverridesContainerOverride
            >,
            List<Map<String, dynamic>>
          >(
            containerOverrides,
            (value) =>
                pulumi.Input.encodeList<
                  PipeTargetParametersEcsTaskParametersOverridesContainerOverride,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'cpu': ?cpu,
      'ephemeralStorage':
          ?pulumi.Input.mapOptionalInputValue<
            PipeTargetParametersEcsTaskParametersOverridesEphemeralStorage,
            Map<String, dynamic>
          >(ephemeralStorage, (value) => value.toMap()),
      'executionRoleArn': ?executionRoleArn,
      'inferenceAcceleratorOverrides':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              PipeTargetParametersEcsTaskParametersOverridesInferenceAcceleratorOverride
            >,
            List<Map<String, dynamic>>
          >(
            inferenceAcceleratorOverrides,
            (value) =>
                pulumi.Input.encodeList<
                  PipeTargetParametersEcsTaskParametersOverridesInferenceAcceleratorOverride,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'memory': ?memory,
      'taskRoleArn': ?taskRoleArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerOverrides: pulumi.decodeOptionalInput(
        map['containerOverrides'],
        (value) => pulumi.decodeObjectList(
          value,
          PipeTargetParametersEcsTaskParametersOverridesContainerOverride
              .fromMap,
        ),
      ),
      cpu: pulumi.decodeOptionalInput(map['cpu'], pulumi.decodeString),
      ephemeralStorage: pulumi.decodeOptionalObjectInput(
        map['ephemeralStorage'],
        PipeTargetParametersEcsTaskParametersOverridesEphemeralStorage.fromMap,
      ),
      executionRoleArn: pulumi.decodeOptionalInput(
        map['executionRoleArn'],
        pulumi.decodeString,
      ),
      inferenceAcceleratorOverrides: pulumi.decodeOptionalInput(
        map['inferenceAcceleratorOverrides'],
        (value) => pulumi.decodeObjectList(
          value,
          PipeTargetParametersEcsTaskParametersOverridesInferenceAcceleratorOverride
              .fromMap,
        ),
      ),
      memory: pulumi.decodeOptionalInput(map['memory'], pulumi.decodeString),
      taskRoleArn: pulumi.decodeOptionalInput(
        map['taskRoleArn'],
        pulumi.decodeString,
      ),
    );
  }
}
