// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const KxClusterCode({
  /// Unique name for the S3 bucket.
  required final pulumi.Input<String> s3Bucket,

  /// Full S3 path (excluding bucket) to the .zip file that contains the code to be loaded onto the cluster when it’s started.
  required final pulumi.Input<String> s3Key,

  /// Version of an S3 Object.
  final pulumi.Input<String?>? s3ObjectVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      's3Bucket': s3Bucket,
      's3Key': s3Key,
      's3ObjectVersion': ?s3ObjectVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      s3Bucket: pulumi.decodeInput(map['s3Bucket'], pulumi.decodeString),
      s3Key: pulumi.decodeInput(map['s3Key'], pulumi.decodeString),
      s3ObjectVersion: pulumi.decodeOptionalInput(
        map['s3ObjectVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
