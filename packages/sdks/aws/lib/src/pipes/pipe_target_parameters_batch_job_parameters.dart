// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pipe_target_parameters_batch_job_parameters_array_properties.dart';
import 'pipe_target_parameters_batch_job_parameters_container_overrides.dart';
import 'pipe_target_parameters_batch_job_parameters_depends_on.dart';
import 'pipe_target_parameters_batch_job_parameters_retry_strategy.dart';

class const PipeTargetParametersBatchJobParameters({
  /// Array properties for the submitted job, such as the size of the array. The array size can be between 2 and 10,000. If you specify array properties for a job, it becomes an array job. This parameter is used only if the target is an AWS Batch job. See `arrayProperties` Block for details.
  final pulumi.Input<PipeTargetParametersBatchJobParametersArrayProperties?>?
  arrayProperties,

  /// Overrides that are sent to a container. See `containerOverrides` Block for details.
  final pulumi.Input<PipeTargetParametersBatchJobParametersContainerOverrides?>?
  containerOverrides,

  /// List of dependencies for the job. A job can depend upon a maximum of 20 jobs. You can specify a SEQUENTIAL type dependency without specifying a job ID for array jobs so that each child array job completes sequentially, starting at index 0. You can also specify an N_TO_N type dependency with a job ID for array jobs. In that case, each index child of this job must wait for the corresponding index child of each dependency to complete before it can begin. See `dependsOn` Block for details.
  final pulumi.Input<List<PipeTargetParametersBatchJobParametersDependsOn>?>?
  dependsOns,

  /// Job definition used by this job. This value can be one of name, name:revision, or the ARN for the job definition. If name is specified without a revision then the latest active revision is used.
  required final pulumi.Input<String> jobDefinition,

  /// Name of the job. It can be up to 128 letters long.
  required final pulumi.Input<String> jobName,

  /// Additional parameters passed to the job that replace parameter substitution placeholders that are set in the job definition. Parameters are specified as a key and value pair mapping. Parameters included here override any corresponding parameter defaults from the job definition.
  final pulumi.Input<Map<String, String>?>? parameters,

  /// Retry strategy to use for failed jobs. When a retry strategy is specified here, it overrides the retry strategy defined in the job definition. See `retryStrategy` Block for details.
  final pulumi.Input<PipeTargetParametersBatchJobParametersRetryStrategy?>?
  retryStrategy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arrayProperties':
          ?pulumi.Input.mapOptionalInputValue<
            PipeTargetParametersBatchJobParametersArrayProperties,
            Map<String, dynamic>
          >(arrayProperties, (value) => value.toMap()),
      'containerOverrides':
          ?pulumi.Input.mapOptionalInputValue<
            PipeTargetParametersBatchJobParametersContainerOverrides,
            Map<String, dynamic>
          >(containerOverrides, (value) => value.toMap()),
      'dependsOns':
          ?pulumi.Input.mapOptionalInputValue<
            List<PipeTargetParametersBatchJobParametersDependsOn>,
            List<Map<String, dynamic>>
          >(
            dependsOns,
            (value) =>
                pulumi.Input.encodeList<
                  PipeTargetParametersBatchJobParametersDependsOn,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'jobDefinition': jobDefinition,
      'jobName': jobName,
      'parameters': ?parameters,
      'retryStrategy':
          ?pulumi.Input.mapOptionalInputValue<
            PipeTargetParametersBatchJobParametersRetryStrategy,
            Map<String, dynamic>
          >(retryStrategy, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arrayProperties: pulumi.decodeOptionalObjectInput(
        map['arrayProperties'],
        PipeTargetParametersBatchJobParametersArrayProperties.fromMap,
      ),
      containerOverrides: pulumi.decodeOptionalObjectInput(
        map['containerOverrides'],
        PipeTargetParametersBatchJobParametersContainerOverrides.fromMap,
      ),
      dependsOns: pulumi.decodeOptionalInput(
        map['dependsOns'],
        (value) => pulumi.decodeObjectList(
          value,
          PipeTargetParametersBatchJobParametersDependsOn.fromMap,
        ),
      ),
      jobDefinition: pulumi.decodeInput(
        map['jobDefinition'],
        pulumi.decodeString,
      ),
      jobName: pulumi.decodeInput(map['jobName'], pulumi.decodeString),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      retryStrategy: pulumi.decodeOptionalObjectInput(
        map['retryStrategy'],
        PipeTargetParametersBatchJobParametersRetryStrategy.fromMap,
      ),
    );
  }
}
