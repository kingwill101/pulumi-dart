// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The bucket's soft delete policy, which defines the period of time that soft-deleted objects will be retained, and cannot be permanently deleted.
class const BucketSoftDeletePolicyResponse({
  /// Server-determined value that indicates the time from which the policy, or one with a greater retention, was effective. This value is in RFC 3339 format.
  required final pulumi.Input<String> effectiveTime,

  /// The duration in seconds that soft-deleted objects in the bucket will be retained and cannot be permanently deleted.
  required final pulumi.Input<String> retentionDurationSeconds,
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
        pulumi.decodeString,
      ),
    );
  }
}
