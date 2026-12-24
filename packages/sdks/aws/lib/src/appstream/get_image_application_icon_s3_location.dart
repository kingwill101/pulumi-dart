// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetImageApplicationIconS3Location({
  /// Name of the S3 bucket containing the icon.
  required final pulumi.Input<String> s3Bucket,

  /// S3 key of the icon.
  required final pulumi.Input<String> s3Key,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'s3Bucket': s3Bucket, 's3Key': s3Key};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      s3Bucket: pulumi.decodeInput(map['s3Bucket'], pulumi.decodeString),
      s3Key: pulumi.decodeInput(map['s3Key'], pulumi.decodeString),
    );
  }
}
