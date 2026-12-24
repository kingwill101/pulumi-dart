// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_spaces_bucket_logging_spaces_bucket_logging_args_doc}
/// The set of arguments for SpacesBucketLogging.
/// {@endtemplate}
/// {@macro pulumi_index_spaces_bucket_logging_spaces_bucket_logging_args_doc}
class const SpacesBucketLoggingArgs({
  /// The name of the bucket which will be logged.
  required final pulumi.Input<String> bucket,

  /// The region where the bucket resides.
  required final pulumi.Input<String> region,

  /// The name of the bucket which will store the logs.
  required final pulumi.Input<String> targetBucket,

  /// The prefix for the log files.
  required final pulumi.Input<String> targetPrefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': bucket,
      'region': region,
      'targetBucket': targetBucket,
      'targetPrefix': targetPrefix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
      targetBucket: pulumi.decodeInput(
        map['targetBucket'],
        pulumi.decodeString,
      ),
      targetPrefix: pulumi.decodeInput(
        map['targetPrefix'],
        pulumi.decodeString,
      ),
    );
  }
}
