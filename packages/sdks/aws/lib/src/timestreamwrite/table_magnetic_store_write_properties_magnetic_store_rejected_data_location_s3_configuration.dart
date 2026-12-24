// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TableMagneticStoreWritePropertiesMagneticStoreRejectedDataLocationS3Configuration({
  /// Bucket name of the customer S3 bucket.
  final pulumi.Input<String?>? bucketName,

  /// Encryption option for the customer s3 location. Options are S3 server side encryption with an S3-managed key or KMS managed key. Valid values are `SSE_KMS` and `SSE_S3`.
  final pulumi.Input<String?>? encryptionOption,

  /// KMS key ARN for the customer s3 location when encrypting with a KMS managed key.
  final pulumi.Input<String?>? kmsKeyId,

  /// Object key prefix for the customer S3 location.
  final pulumi.Input<String?>? objectKeyPrefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucketName': ?bucketName,
      'encryptionOption': ?encryptionOption,
      'kmsKeyId': ?kmsKeyId,
      'objectKeyPrefix': ?objectKeyPrefix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucketName: pulumi.decodeOptionalInput(
        map['bucketName'],
        pulumi.decodeString,
      ),
      encryptionOption: pulumi.decodeOptionalInput(
        map['encryptionOption'],
        pulumi.decodeString,
      ),
      kmsKeyId: pulumi.decodeOptionalInput(
        map['kmsKeyId'],
        pulumi.decodeString,
      ),
      objectKeyPrefix: pulumi.decodeOptionalInput(
        map['objectKeyPrefix'],
        pulumi.decodeString,
      ),
    );
  }
}
