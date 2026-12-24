// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InfrastructureConfigurationLoggingS3Logs({
  /// Name of the S3 Bucket.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> s3BucketName,

  /// Prefix to use for S3 logs. Defaults to `/`.
  final pulumi.Input<String?>? s3KeyPrefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      's3BucketName': s3BucketName,
      's3KeyPrefix': ?s3KeyPrefix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      s3BucketName: pulumi.decodeInput(
        map['s3BucketName'],
        pulumi.decodeString,
      ),
      s3KeyPrefix: pulumi.decodeOptionalInput(
        map['s3KeyPrefix'],
        pulumi.decodeString,
      ),
    );
  }
}
