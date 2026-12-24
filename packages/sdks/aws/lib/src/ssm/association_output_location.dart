// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AssociationOutputLocation({
  /// The S3 bucket name.
  required final pulumi.Input<String> s3BucketName,

  /// The S3 bucket prefix. Results stored in the root if not configured.
  final pulumi.Input<String?>? s3KeyPrefix,

  /// The S3 bucket region.
  ///
  /// Targets specify what instance IDs or tags to apply the document to and has these keys:
  final pulumi.Input<String?>? s3Region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      's3BucketName': s3BucketName,
      's3KeyPrefix': ?s3KeyPrefix,
      's3Region': ?s3Region,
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
      s3Region: pulumi.decodeOptionalInput(
        map['s3Region'],
        pulumi.decodeString,
      ),
    );
  }
}
