// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TaskTaskReportConfigS3Destination({
  /// ARN of the IAM policy that allows DataSync to upload a task report to your S3 bucket.
  required final pulumi.Input<String> bucketAccessRoleArn,

  /// Specifies the ARN of the S3 bucket where DataSync uploads your report.
  required final pulumi.Input<String> s3BucketArn,

  /// Specifies a bucket prefix for your report.
  final pulumi.Input<String?>? subdirectory,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucketAccessRoleArn': bucketAccessRoleArn,
      's3BucketArn': s3BucketArn,
      'subdirectory': ?subdirectory,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucketAccessRoleArn: pulumi.decodeInput(
        map['bucketAccessRoleArn'],
        pulumi.decodeString,
      ),
      s3BucketArn: pulumi.decodeInput(map['s3BucketArn'], pulumi.decodeString),
      subdirectory: pulumi.decodeOptionalInput(
        map['subdirectory'],
        pulumi.decodeString,
      ),
    );
  }
}
