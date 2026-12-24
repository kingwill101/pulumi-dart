// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_signer_get_signing_job_get_signing_job_args_doc}
/// Arguments for getSigningJob.
/// {@endtemplate}
/// {@macro pulumi_signer_get_signing_job_get_signing_job_args_doc}
class const GetSigningJobArgs({
  /// ID of the signing job on output.
  required final pulumi.Input<String> jobId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'jobId': jobId, 'region': ?region};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      jobId: pulumi.decodeInput(map['jobId'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
