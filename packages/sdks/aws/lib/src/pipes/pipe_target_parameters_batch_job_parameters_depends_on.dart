// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PipeTargetParametersBatchJobParametersDependsOn({
  /// Job ID of the AWS Batch job that's associated with this dependency.
  final pulumi.Input<String?>? jobId,

  /// Type of the job dependency. Valid Values: N_TO_N, SEQUENTIAL.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'jobId': ?jobId, 'type': ?type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      jobId: pulumi.decodeOptionalInput(map['jobId'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
