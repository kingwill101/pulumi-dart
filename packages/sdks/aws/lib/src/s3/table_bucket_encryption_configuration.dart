// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TableBucketEncryptionConfiguration({
  /// ARN of a KMS Key to be used with `aws:kms` `sseAlgorithm`
  required final pulumi.Input<String> kmsKeyArn,

  /// One of `aws:kms` or `AES256`
  required final pulumi.Input<String> sseAlgorithm,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kmsKeyArn': kmsKeyArn,
      'sseAlgorithm': sseAlgorithm,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kmsKeyArn: pulumi.decodeInput(map['kmsKeyArn'], pulumi.decodeString),
      sseAlgorithm: pulumi.decodeInput(
        map['sseAlgorithm'],
        pulumi.decodeString,
      ),
    );
  }
}
