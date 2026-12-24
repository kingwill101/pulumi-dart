// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering SpacesBucketLogging resources.
class const SpacesBucketLoggingState({
  /// The name of the bucket which will be logged.
  final pulumi.Input<String?>? bucket,

  /// The region where the bucket resides.
  final pulumi.Input<String?>? region,

  /// The name of the bucket which will store the logs.
  final pulumi.Input<String?>? targetBucket,

  /// The prefix for the log files.
  final pulumi.Input<String?>? targetPrefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': ?bucket,
      'region': ?region,
      'targetBucket': ?targetBucket,
      'targetPrefix': ?targetPrefix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeOptionalInput(map['bucket'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      targetBucket: pulumi.decodeOptionalInput(
        map['targetBucket'],
        pulumi.decodeString,
      ),
      targetPrefix: pulumi.decodeOptionalInput(
        map['targetPrefix'],
        pulumi.decodeString,
      ),
    );
  }
}
