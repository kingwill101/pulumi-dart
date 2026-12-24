// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const S3LocationS3Config({
  /// ARN of the IAM Role used to connect to the S3 Bucket.
  required final pulumi.Input<String> bucketAccessRoleArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'bucketAccessRoleArn': bucketAccessRoleArn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucketAccessRoleArn: pulumi.decodeInput(
        map['bucketAccessRoleArn'],
        pulumi.decodeString,
      ),
    );
  }
}
