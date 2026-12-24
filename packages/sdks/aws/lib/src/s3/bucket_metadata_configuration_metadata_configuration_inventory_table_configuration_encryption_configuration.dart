// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BucketMetadataConfigurationMetadataConfigurationInventoryTableConfigurationEncryptionConfiguration({
  /// KMS key ARN when `sseAlgorithm` is `aws:kms`.
  final pulumi.Input<String?>? kmsKeyArn,

  /// Encryption type for the metadata table. Valid values: `aws:kms`, `AES256`.
  required final pulumi.Input<String> sseAlgorithm,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kmsKeyArn': ?kmsKeyArn,
      'sseAlgorithm': sseAlgorithm,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kmsKeyArn: pulumi.decodeOptionalInput(
        map['kmsKeyArn'],
        pulumi.decodeString,
      ),
      sseAlgorithm: pulumi.decodeInput(
        map['sseAlgorithm'],
        pulumi.decodeString,
      ),
    );
  }
}
