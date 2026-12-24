// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_app_list_job_secrets_args_doc}
/// Arguments for listJobSecrets.
/// {@endtemplate}
/// {@macro pulumi_app_list_job_secrets_args_doc}
class const ListJobSecretsArgs({
  /// Job Name
  required final pulumi.Input<String> jobName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'jobName': jobName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      jobName: pulumi.decodeInput(map['jobName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
