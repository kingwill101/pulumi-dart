// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bucket_logging_target_grant_grantee.dart';

class const BucketLoggingTargetGrant({
  /// Configuration block for the person being granted permissions. See below.
  required final pulumi.Input<BucketLoggingTargetGrantGrantee> grantee,

  /// Logging permissions assigned to the grantee for the bucket. Valid values: `FULL_CONTROL`, `READ`, `WRITE`.
  required final pulumi.Input<String> permission,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'grantee':
          pulumi.Input.mapInputValue<
            BucketLoggingTargetGrantGrantee,
            Map<String, dynamic>
          >(grantee, (value) => value.toMap()),
      'permission': permission,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      grantee: pulumi.decodeObjectInput(
        map['grantee'],
        BucketLoggingTargetGrantGrantee.fromMap,
      ),
      permission: pulumi.decodeInput(map['permission'], pulumi.decodeString),
    );
  }
}
