// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetTableMagneticStoreWritePropertyMagneticStoreRejectedDataLocationS3Configuration({
  /// Name of S3 bucket.
  required final pulumi.Input<String> bucketName,

  /// Encryption option for S3 location.
  required final pulumi.Input<String> encryptionOption,

  /// AWS KMS key ID for S3 location with AWS managed key.
  required final pulumi.Input<String> kmsKeyId,

  /// Object key prefix for S3 location.
  required final pulumi.Input<String> objectKeyPrefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucketName': bucketName,
      'encryptionOption': encryptionOption,
      'kmsKeyId': kmsKeyId,
      'objectKeyPrefix': objectKeyPrefix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucketName: pulumi.decodeInput(map['bucketName'], pulumi.decodeString),
      encryptionOption: pulumi.decodeInput(
        map['encryptionOption'],
        pulumi.decodeString,
      ),
      kmsKeyId: pulumi.decodeInput(map['kmsKeyId'], pulumi.decodeString),
      objectKeyPrefix: pulumi.decodeInput(
        map['objectKeyPrefix'],
        pulumi.decodeString,
      ),
    );
  }
}
