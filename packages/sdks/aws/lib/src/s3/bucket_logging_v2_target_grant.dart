// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bucket_logging_v2_target_grant_grantee.dart';

class const BucketLoggingV2TargetGrant({
  /// Configuration block for the person being granted permissions. See below.
  required final pulumi.Input<BucketLoggingV2TargetGrantGrantee> grantee,

  /// Logging permissions assigned to the grantee for the bucket. Valid values: `FULL_CONTROL`, `READ`, `WRITE`.
  required final pulumi.Input<String> permission,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'grantee':
          pulumi.Input.mapInputValue<
            BucketLoggingV2TargetGrantGrantee,
            Map<String, dynamic>
          >(grantee, (value) => value.toMap()),
      'permission': permission,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      grantee: pulumi.decodeObjectInput(
        map['grantee'],
        BucketLoggingV2TargetGrantGrantee.fromMap,
      ),
      permission: pulumi.decodeInput(map['permission'], pulumi.decodeString),
    );
  }
}
