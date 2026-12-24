// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetBrokerEncryptionOption({
  /// ARN of KMS Customer Master Key (CMK) to use for encryption at rest.
  required final pulumi.Input<String> kmsKeyId,

  /// Whether to enable an AWS-owned KMS CMK that is not in your account.
  required final pulumi.Input<bool> useAwsOwnedKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kmsKeyId': kmsKeyId,
      'useAwsOwnedKey': useAwsOwnedKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kmsKeyId: pulumi.decodeInput(map['kmsKeyId'], pulumi.decodeString),
      useAwsOwnedKey: pulumi.decodeInput(
        map['useAwsOwnedKey'],
        pulumi.decodeBool,
      ),
    );
  }
}
