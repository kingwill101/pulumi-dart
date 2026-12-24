// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_sql_get_job_step_args_doc}
/// Arguments for getJobStep.
/// {@endtemplate}
/// {@macro pulumi_sql_get_job_step_args_doc}
class const GetJobStepArgs({
  /// The name of the job agent.
  required final pulumi.Input<String> jobAgentName,

  /// The name of the job.
  required final pulumi.Input<String> jobName,

  /// The name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the server.
  required final pulumi.Input<String> serverName,

  /// The name of the job step.
  required final pulumi.Input<String> stepName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'jobAgentName': jobAgentName,
      'jobName': jobName,
      'resourceGroupName': resourceGroupName,
      'serverName': serverName,
      'stepName': stepName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      jobAgentName: pulumi.decodeInput(
        map['jobAgentName'],
        pulumi.decodeString,
      ),
      jobName: pulumi.decodeInput(map['jobName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serverName: pulumi.decodeInput(map['serverName'], pulumi.decodeString),
      stepName: pulumi.decodeInput(map['stepName'], pulumi.decodeString),
    );
  }
}
