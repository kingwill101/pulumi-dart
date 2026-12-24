// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EventTargetBatchTarget({
  /// The size of the array, if this is an array batch job. Valid values are integers between 2 and 10,000.
  final pulumi.Input<int?>? arraySize,

  /// The number of times to attempt to retry, if the job fails. Valid values are 1 to 10.
  final pulumi.Input<int?>? jobAttempts,

  /// The ARN or name of the job definition to use if the event target is an AWS Batch job. This job definition must already exist.
  required final pulumi.Input<String> jobDefinition,

  /// The name to use for this execution of the job, if the target is an AWS Batch job.
  required final pulumi.Input<String> jobName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arraySize': ?arraySize,
      'jobAttempts': ?jobAttempts,
      'jobDefinition': jobDefinition,
      'jobName': jobName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arraySize: pulumi.decodeOptionalInput(map['arraySize'], pulumi.decodeInt),
      jobAttempts: pulumi.decodeOptionalInput(
        map['jobAttempts'],
        pulumi.decodeInt,
      ),
      jobDefinition: pulumi.decodeInput(
        map['jobDefinition'],
        pulumi.decodeString,
      ),
      jobName: pulumi.decodeInput(map['jobName'], pulumi.decodeString),
    );
  }
}
