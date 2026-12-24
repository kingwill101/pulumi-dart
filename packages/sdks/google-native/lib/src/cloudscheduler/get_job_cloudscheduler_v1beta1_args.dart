// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloudscheduler_v1beta1_get_job_cloudscheduler_v1beta1_args_doc}
/// Arguments for getJob.
/// {@endtemplate}
/// {@macro pulumi_cloudscheduler_v1beta1_get_job_cloudscheduler_v1beta1_args_doc}
class const GetJobCloudschedulerV1beta1Args({
  required final pulumi.Input<String> jobId,
  required final pulumi.Input<String> location,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'jobId': jobId,
      'location': location,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      jobId: pulumi.decodeInput(map['jobId'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
