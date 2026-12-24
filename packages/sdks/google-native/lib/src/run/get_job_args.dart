// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_run_v1_get_job_args_doc}
/// Arguments for getJob.
/// {@endtemplate}
/// {@macro pulumi_run_v1_get_job_args_doc}
class const GetJobArgs({
  required final pulumi.Input<String> jobId,
  required final pulumi.Input<String> namespaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'jobId': jobId, 'namespaceId': namespaceId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      jobId: pulumi.decodeInput(map['jobId'], pulumi.decodeString),
      namespaceId: pulumi.decodeInput(map['namespaceId'], pulumi.decodeString),
    );
  }
}
