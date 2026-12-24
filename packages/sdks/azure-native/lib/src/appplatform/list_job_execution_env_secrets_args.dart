// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_appplatform_list_job_execution_env_secrets_args_doc}
/// Arguments for listJobExecutionEnvSecrets.
/// {@endtemplate}
/// {@macro pulumi_appplatform_list_job_execution_env_secrets_args_doc}
class const ListJobExecutionEnvSecretsArgs({
  /// The name of the Job execution.
  required final pulumi.Input<String> jobExecutionName,

  /// The name of the Job resource.
  required final pulumi.Input<String> jobName,

  /// The name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Service resource.
  required final pulumi.Input<String> serviceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'jobExecutionName': jobExecutionName,
      'jobName': jobName,
      'resourceGroupName': resourceGroupName,
      'serviceName': serviceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      jobExecutionName: pulumi.decodeInput(
        map['jobExecutionName'],
        pulumi.decodeString,
      ),
      jobName: pulumi.decodeInput(map['jobName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
    );
  }
}
