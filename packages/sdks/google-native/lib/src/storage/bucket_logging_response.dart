// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The bucket's logging configuration, which defines the destination bucket and optional name prefix for the current bucket's logs.
class const BucketLoggingResponse({
  /// The destination bucket where the current bucket's logs should be placed.
  required final pulumi.Input<String> logBucket,

  /// A prefix for log object names.
  required final pulumi.Input<String> logObjectPrefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'logBucket': logBucket,
      'logObjectPrefix': logObjectPrefix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logBucket: pulumi.decodeInput(map['logBucket'], pulumi.decodeString),
      logObjectPrefix: pulumi.decodeInput(
        map['logObjectPrefix'],
        pulumi.decodeString,
      ),
    );
  }
}
