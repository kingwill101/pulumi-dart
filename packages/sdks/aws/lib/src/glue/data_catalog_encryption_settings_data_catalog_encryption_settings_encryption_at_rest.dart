// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataCatalogEncryptionSettingsDataCatalogEncryptionSettingsEncryptionAtRest({
  /// Encryption-at-rest mode for encrypting Data Catalog data. Valid values: `DISABLED`, `SSE-KMS`, `SSE-KMS-WITH-SERVICE-ROLE`.
  required final pulumi.Input<String> catalogEncryptionMode,

  /// ARN of the AWS IAM role used for accessing encrypted Data Catalog data.
  final pulumi.Input<String?>? catalogEncryptionServiceRole,

  /// ARN of the AWS KMS key to use for encryption at rest.
  final pulumi.Input<String?>? sseAwsKmsKeyId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'catalogEncryptionMode': catalogEncryptionMode,
      'catalogEncryptionServiceRole': ?catalogEncryptionServiceRole,
      'sseAwsKmsKeyId': ?sseAwsKmsKeyId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      catalogEncryptionMode: pulumi.decodeInput(
        map['catalogEncryptionMode'],
        pulumi.decodeString,
      ),
      catalogEncryptionServiceRole: pulumi.decodeOptionalInput(
        map['catalogEncryptionServiceRole'],
        pulumi.decodeString,
      ),
      sseAwsKmsKeyId: pulumi.decodeOptionalInput(
        map['sseAwsKmsKeyId'],
        pulumi.decodeString,
      ),
    );
  }
}
