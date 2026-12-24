// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of EncryptionConfiguration
class const EncryptionConfigurationS3BucketResponse({
  /// Specifies the ID (Key ARN or Alias ARN) of the customer managed AWS KMS key stored in AWS Key Management Service (KMS) for the destination bucket. Amazon S3 uses this key to encrypt replica objects. Amazon S3 only supports symmetric encryption KMS keys. For more information, see [Asymmetric keys in KMS](https://docs.aws.amazon.com//kms/latest/developerguide/symmetric-asymmetric.html) in the *Key Management Service Developer Guide*.
  final pulumi.Input<String?>? replicaKmsKeyID,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'replicaKmsKeyID': ?replicaKmsKeyID};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      replicaKmsKeyID: pulumi.decodeOptionalInput(
        map['replicaKmsKeyID'],
        pulumi.decodeString,
      ),
    );
  }
}
