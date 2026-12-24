// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_dataproc_get_job_iam_policy_get_job_iam_policy_args_doc}
/// Arguments for getJobIamPolicy.
/// {@endtemplate}
/// {@macro pulumi_dataproc_get_job_iam_policy_get_job_iam_policy_args_doc}
class const GetJobIamPolicyArgs({
  /// The name or relative resource id of the job to manage IAM policies for.
  required final pulumi.Input<String> jobId,

  /// The project in which the job belongs. If it
  /// is not provided, Terraform will use the provider default.
  final pulumi.Input<String?>? project,

  /// The region in which the job belongs. If it
  /// is not provided, Terraform will use the provider default.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'jobId': jobId,
      'project': ?project,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      jobId: pulumi.decodeInput(map['jobId'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
