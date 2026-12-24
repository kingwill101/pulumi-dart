// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PipeTargetParametersBatchJobParametersRetryStrategy({
  /// Number of times to move a job to the RUNNABLE status. If the value of attempts is greater than one, the job is retried on failure the same number of attempts as the value. Maximum value of 10.
  final pulumi.Input<int?>? attempts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'attempts': ?attempts};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attempts: pulumi.decodeOptionalInput(map['attempts'], pulumi.decodeInt),
    );
  }
}
