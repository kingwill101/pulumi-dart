// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'drt_access_log_bucket_association_timeouts.dart';

/// Input properties used for looking up and filtering DrtAccessLogBucketAssociation resources.
class const DrtAccessLogBucketAssociationState({
  /// The Amazon S3 bucket that contains the logs that you want to share.
  final pulumi.Input<String?>? logBucket,

  /// The ID of the Role ARN association used for allowing Shield DRT Access.
  final pulumi.Input<String?>? roleArnAssociationId,
  final pulumi.Input<DrtAccessLogBucketAssociationTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'logBucket': ?logBucket,
      'roleArnAssociationId': ?roleArnAssociationId,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            DrtAccessLogBucketAssociationTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logBucket: pulumi.decodeOptionalInput(
        map['logBucket'],
        pulumi.decodeString,
      ),
      roleArnAssociationId: pulumi.decodeOptionalInput(
        map['roleArnAssociationId'],
        pulumi.decodeString,
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        DrtAccessLogBucketAssociationTimeouts.fromMap,
      ),
    );
  }
}
