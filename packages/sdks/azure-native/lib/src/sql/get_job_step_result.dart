// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'job_step_action_response.dart';
import 'job_step_execution_options_response.dart';
import 'job_step_output_response.dart';

/// Result data returned by getJobStep.
class const GetJobStepResult({
  /// The action payload of the job step.
  final JobStepActionResponse? action,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The resource ID of the job credential that will be used to connect to the targets.
  final String? credential,

  /// Execution options for the job step.
  final JobStepExecutionOptionsResponse? executionOptions,

  /// Resource ID.
  final String? id,

  /// Resource name.
  final String? name,

  /// Output destination properties of the job step.
  final JobStepOutputResponse? output,

  /// The job step's index within the job. If not specified when creating the job step, it will be created as the last step. If not specified when updating the job step, the step id is not modified.
  final int? stepId,

  /// The resource ID of the target group that the job step will be executed on.
  final String? targetGroup,

  /// Resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': ?action?.toMap(),
      'azureApiVersion': ?azureApiVersion,
      'credential': ?credential,
      'executionOptions': ?executionOptions?.toMap(),
      'id': ?id,
      'name': ?name,
      'output': ?output?.toMap(),
      'stepId': ?stepId,
      'targetGroup': ?targetGroup,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeNullableObject(
        map['action'],
        JobStepActionResponse.fromMap,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      credential: pulumi.decodeOptional(map['credential'], pulumi.decodeString),
      executionOptions: pulumi.decodeNullableObject(
        map['executionOptions'],
        JobStepExecutionOptionsResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      output: pulumi.decodeNullableObject(
        map['output'],
        JobStepOutputResponse.fromMap,
      ),
      stepId: pulumi.decodeOptional(map['stepId'], pulumi.decodeInt),
      targetGroup: pulumi.decodeOptional(
        map['targetGroup'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
