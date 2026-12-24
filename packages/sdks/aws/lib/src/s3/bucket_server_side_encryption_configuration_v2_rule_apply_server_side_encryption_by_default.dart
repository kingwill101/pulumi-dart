// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BucketServerSideEncryptionConfigurationV2RuleApplyServerSideEncryptionByDefault({
  /// AWS KMS master key ID used for the SSE-KMS encryption. This can only be used when you set the value of `sseAlgorithm` as `aws:kms`. The default `aws/s3` AWS KMS master key is used if this element is absent while the `sseAlgorithm` is `aws:kms`.
  final pulumi.Input<String?>? kmsMasterKeyId,

  /// Server-side encryption algorithm to use. Valid values are `AES256`, `aws:kms`, and `aws:kms:dsse`
  required final pulumi.Input<String> sseAlgorithm,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kmsMasterKeyId': ?kmsMasterKeyId,
      'sseAlgorithm': sseAlgorithm,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kmsMasterKeyId: pulumi.decodeOptionalInput(
        map['kmsMasterKeyId'],
        pulumi.decodeString,
      ),
      sseAlgorithm: pulumi.decodeInput(
        map['sseAlgorithm'],
        pulumi.decodeString,
      ),
    );
  }
}
