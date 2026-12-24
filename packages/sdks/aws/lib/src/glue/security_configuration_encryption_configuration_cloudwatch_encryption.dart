// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SecurityConfigurationEncryptionConfigurationCloudwatchEncryption({
  /// Encryption mode to use for CloudWatch data. Valid values: `DISABLED`, `SSE-KMS`. Default value: `DISABLED`.
  final pulumi.Input<String?>? cloudwatchEncryptionMode,

  /// ARN of the KMS key to be used to encrypt the data.
  final pulumi.Input<String?>? kmsKeyArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudwatchEncryptionMode': ?cloudwatchEncryptionMode,
      'kmsKeyArn': ?kmsKeyArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudwatchEncryptionMode: pulumi.decodeOptionalInput(
        map['cloudwatchEncryptionMode'],
        pulumi.decodeString,
      ),
      kmsKeyArn: pulumi.decodeOptionalInput(
        map['kmsKeyArn'],
        pulumi.decodeString,
      ),
    );
  }
}
