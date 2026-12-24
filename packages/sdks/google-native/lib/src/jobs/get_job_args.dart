// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_jobs_v3_get_job_args_doc}
/// Arguments for getJob.
/// {@endtemplate}
/// {@macro pulumi_jobs_v3_get_job_args_doc}
class const GetJobArgs({
  required final pulumi.Input<String> jobId,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'jobId': jobId, 'project': ?project};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      jobId: pulumi.decodeInput(map['jobId'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
