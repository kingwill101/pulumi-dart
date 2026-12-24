// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClassificationExportConfigurationS3Destination({
  /// Amazon S3 bucket name in which Amazon Macie exports the data classification results.
  required final pulumi.Input<String> bucketName,

  /// Object key for the bucket in which Amazon Macie exports the data classification results.
  final pulumi.Input<String?>? keyPrefix,

  /// ARN of the KMS key to be used to encrypt the data.
  required final pulumi.Input<String> kmsKeyArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucketName': bucketName,
      'keyPrefix': ?keyPrefix,
      'kmsKeyArn': kmsKeyArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucketName: pulumi.decodeInput(map['bucketName'], pulumi.decodeString),
      keyPrefix: pulumi.decodeOptionalInput(
        map['keyPrefix'],
        pulumi.decodeString,
      ),
      kmsKeyArn: pulumi.decodeInput(map['kmsKeyArn'], pulumi.decodeString),
    );
  }
}
