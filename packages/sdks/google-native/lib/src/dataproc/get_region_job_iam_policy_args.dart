// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_dataproc_v1_get_region_job_iam_policy_args_doc}
/// Arguments for getRegionJobIamPolicy.
/// {@endtemplate}
/// {@macro pulumi_dataproc_v1_get_region_job_iam_policy_args_doc}
class const GetRegionJobIamPolicyArgs({
  required final pulumi.Input<String> jobId,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> regionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'jobId': jobId,
      'project': ?project,
      'regionId': regionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      jobId: pulumi.decodeInput(map['jobId'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      regionId: pulumi.decodeInput(map['regionId'], pulumi.decodeString),
    );
  }
}
