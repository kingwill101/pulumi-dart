// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'job_step_action.dart';
import 'job_step_execution_options.dart';
import 'job_step_output.dart';

/// {@template pulumi_sql_job_step_args_doc}
/// The set of arguments for JobStep.
/// {@endtemplate}
/// {@macro pulumi_sql_job_step_args_doc}
class const JobStepArgs({
  /// The action payload of the job step.
  required final pulumi.Input<JobStepAction> action,

  /// The resource ID of the job credential that will be used to connect to the targets.
  final pulumi.Input<String?>? credential,

  /// Execution options for the job step.
  final pulumi.Input<JobStepExecutionOptions?>? executionOptions,

  /// The name of the job agent.
  required final pulumi.Input<String> jobAgentName,

  /// The name of the job.
  required final pulumi.Input<String> jobName,

  /// Output destination properties of the job step.
  final pulumi.Input<JobStepOutput?>? output,

  /// The name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the server.
  required final pulumi.Input<String> serverName,

  /// The job step's index within the job. If not specified when creating the job step, it will be created as the last step. If not specified when updating the job step, the step id is not modified.
  final pulumi.Input<int?>? stepId,

  /// The name of the job step.
  final pulumi.Input<String?>? stepName,

  /// The resource ID of the target group that the job step will be executed on.
  required final pulumi.Input<String> targetGroup,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': pulumi.Input.mapInputValue<JobStepAction, Map<String, dynamic>>(
        action,
        (value) => value.toMap(),
      ),
      'credential': ?credential,
      'executionOptions':
          ?pulumi.Input.mapOptionalInputValue<
            JobStepExecutionOptions,
            Map<String, dynamic>
          >(executionOptions, (value) => value.toMap()),
      'jobAgentName': jobAgentName,
      'jobName': jobName,
      'output':
          ?pulumi.Input.mapOptionalInputValue<
            JobStepOutput,
            Map<String, dynamic>
          >(output, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'serverName': serverName,
      'stepId': ?stepId,
      'stepName': ?stepName,
      'targetGroup': targetGroup,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeObjectInput(map['action'], JobStepAction.fromMap),
      credential: pulumi.decodeOptionalInput(
        map['credential'],
        pulumi.decodeString,
      ),
      executionOptions: pulumi.decodeOptionalObjectInput(
        map['executionOptions'],
        JobStepExecutionOptions.fromMap,
      ),
      jobAgentName: pulumi.decodeInput(
        map['jobAgentName'],
        pulumi.decodeString,
      ),
      jobName: pulumi.decodeInput(map['jobName'], pulumi.decodeString),
      output: pulumi.decodeOptionalObjectInput(
        map['output'],
        JobStepOutput.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serverName: pulumi.decodeInput(map['serverName'], pulumi.decodeString),
      stepId: pulumi.decodeOptionalInput(map['stepId'], pulumi.decodeInt),
      stepName: pulumi.decodeOptionalInput(
        map['stepName'],
        pulumi.decodeString,
      ),
      targetGroup: pulumi.decodeInput(map['targetGroup'], pulumi.decodeString),
    );
  }
}
