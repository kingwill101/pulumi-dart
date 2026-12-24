// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ProjectLogsConfigS3Logs({
  /// Specifies the bucket owner's access for objects that another account uploads to
  /// their Amazon S3 bucket. By default, only the account that uploads the objects to the bucket has access to these
  /// objects. This property allows you to give the bucket owner access to these objects. Valid values are `NONE`,
  /// `READ_ONLY`, and `FULL`. your CodeBuild service role must have the `s3:PutBucketAcl` permission. This permission
  /// allows CodeBuild to modify the access control list for the bucket.
  final pulumi.Input<String?>? bucketOwnerAccess,

  /// Whether to disable encrypting S3 logs. Defaults to `false`.
  final pulumi.Input<bool?>? encryptionDisabled,

  /// Name of the S3 bucket and the path prefix for S3 logs. Must be set if status is `ENABLED`,
  /// otherwise it must be empty.
  final pulumi.Input<String?>? location,

  /// Current status of logs in S3 for a build project. Valid values: `ENABLED`, `DISABLED`. Defaults
  /// to `DISABLED`.
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucketOwnerAccess': ?bucketOwnerAccess,
      'encryptionDisabled': ?encryptionDisabled,
      'location': ?location,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucketOwnerAccess: pulumi.decodeOptionalInput(
        map['bucketOwnerAccess'],
        pulumi.decodeString,
      ),
      encryptionDisabled: pulumi.decodeOptionalInput(
        map['encryptionDisabled'],
        pulumi.decodeBool,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
