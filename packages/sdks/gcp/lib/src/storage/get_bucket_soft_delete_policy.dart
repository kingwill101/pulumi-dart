// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetBucketSoftDeletePolicy({
  /// Server-determined value that indicates the time from which the policy, or one with a greater retention, was effective. This value is in RFC 3339 format.
  required final pulumi.Input<String> effectiveTime,

  /// The duration in seconds that soft-deleted objects in the bucket will be retained and cannot be permanently deleted. Default value is 604800.
  required final pulumi.Input<int> retentionDurationSeconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'effectiveTime': effectiveTime,
      'retentionDurationSeconds': retentionDurationSeconds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      effectiveTime: pulumi.decodeInput(
        map['effectiveTime'],
        pulumi.decodeString,
      ),
      retentionDurationSeconds: pulumi.decodeInput(
        map['retentionDurationSeconds'],
        pulumi.decodeInt,
      ),
    );
  }
}
