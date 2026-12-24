// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SecurityConfigurationEncryptionConfigurationS3Encryption({
  /// ARN of the KMS key to be used to encrypt the data.
  final pulumi.Input<String?>? kmsKeyArn,

  /// Encryption mode to use for S3 data. Valid values: `DISABLED`, `SSE-KMS`, `SSE-S3`. Default value: `DISABLED`.
  final pulumi.Input<String?>? s3EncryptionMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kmsKeyArn': ?kmsKeyArn,
      's3EncryptionMode': ?s3EncryptionMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kmsKeyArn: pulumi.decodeOptionalInput(
        map['kmsKeyArn'],
        pulumi.decodeString,
      ),
      s3EncryptionMode: pulumi.decodeOptionalInput(
        map['s3EncryptionMode'],
        pulumi.decodeString,
      ),
    );
  }
}
