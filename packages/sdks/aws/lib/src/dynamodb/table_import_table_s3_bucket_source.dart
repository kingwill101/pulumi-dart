// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TableImportTableS3BucketSource({
  /// The S3 bucket that is being imported from.
  required final pulumi.Input<String> bucket,

  /// The account number of the S3 bucket that is being imported from.
  final pulumi.Input<String?>? bucketOwner,

  /// The key prefix shared by all S3 Objects that are being imported.
  final pulumi.Input<String?>? keyPrefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': bucket,
      'bucketOwner': ?bucketOwner,
      'keyPrefix': ?keyPrefix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString),
      bucketOwner: pulumi.decodeOptionalInput(
        map['bucketOwner'],
        pulumi.decodeString,
      ),
      keyPrefix: pulumi.decodeOptionalInput(
        map['keyPrefix'],
        pulumi.decodeString,
      ),
    );
  }
}
