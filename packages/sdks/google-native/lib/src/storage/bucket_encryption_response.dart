// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Encryption configuration for a bucket.
class const BucketEncryptionResponse({
  /// A Cloud KMS key that will be used to encrypt objects inserted into this bucket, if no encryption method is specified.
  required final pulumi.Input<String> defaultKmsKeyName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'defaultKmsKeyName': defaultKmsKeyName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultKmsKeyName: pulumi.decodeInput(
        map['defaultKmsKeyName'],
        pulumi.decodeString,
      ),
    );
  }
}
