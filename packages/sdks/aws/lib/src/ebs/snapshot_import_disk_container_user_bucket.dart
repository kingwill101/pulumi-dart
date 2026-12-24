// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SnapshotImportDiskContainerUserBucket({
  /// The name of the Amazon S3 bucket where the disk image is located.
  required final pulumi.Input<String> s3Bucket,

  /// The file name of the disk image.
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
