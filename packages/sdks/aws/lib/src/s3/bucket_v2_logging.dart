// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BucketV2Logging({
  /// Name of the bucket that will receive the log objects.
  required final pulumi.Input<String> targetBucket,

  /// To specify a key prefix for log objects.
  final pulumi.Input<String?>? targetPrefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'targetBucket': targetBucket,
      'targetPrefix': ?targetPrefix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      targetBucket: pulumi.decodeInput(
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
