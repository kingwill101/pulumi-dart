// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BucketSoftDeletePolicy({
  /// Server-determined value that indicates the time from which the policy, or one with a greater retention, was effective. This value is in RFC 3339 format.
  final pulumi.Input<String?>? effectiveTime,

  /// The duration in seconds that soft-deleted objects in the bucket will be retained and cannot be permanently deleted. Default value is 604800. The value must be in between 604800(7 days) and 7776000(90 days). **Note**: To disable the soft delete policy on a bucket, This field must be set to 0.
  final pulumi.Input<int?>? retentionDurationSeconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'effectiveTime': ?effectiveTime,
      'retentionDurationSeconds': ?retentionDurationSeconds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      effectiveTime: pulumi.decodeOptionalInput(
        map['effectiveTime'],
        pulumi.decodeString,
      ),
      retentionDurationSeconds: pulumi.decodeOptionalInput(
        map['retentionDurationSeconds'],
        pulumi.decodeInt,
      ),
    );
  }
}
