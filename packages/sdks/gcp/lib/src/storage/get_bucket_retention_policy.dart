// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetBucketRetentionPolicy({
  /// If set to true, the bucket will be locked and permanently restrict edits to the bucket's retention policy.  Caution: Locking a bucket is an irreversible action.
  required final pulumi.Input<bool> isLocked,

  /// The period of time, in seconds, that objects in the bucket must be retained and cannot be deleted, overwritten, or archived. The value must be less than 3,155,760,000 seconds.
  required final pulumi.Input<String> retentionPeriod,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'isLocked': isLocked,
      'retentionPeriod': retentionPeriod,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      isLocked: pulumi.decodeInput(map['isLocked'], pulumi.decodeBool),
      retentionPeriod: pulumi.decodeInput(
        map['retentionPeriod'],
        pulumi.decodeString,
      ),
    );
  }
}
