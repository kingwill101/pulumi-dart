// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PackagePackageSource({
  /// Name of the Amazon S3 bucket containing the package.
  required final pulumi.Input<String> s3BucketName,

  /// Key (file name) of the package.
  required final pulumi.Input<String> s3Key,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'s3BucketName': s3BucketName, 's3Key': s3Key};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      s3BucketName: pulumi.decodeInput(
        map['s3BucketName'],
        pulumi.decodeString,
      ),
      s3Key: pulumi.decodeInput(map['s3Key'], pulumi.decodeString),
    );
  }
}
