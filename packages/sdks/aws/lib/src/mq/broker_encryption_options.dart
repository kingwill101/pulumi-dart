// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BrokerEncryptionOptions({
  /// ARN of KMS CMK to use for encryption at rest. Requires setting `useAwsOwnedKey` to `false`. To perform drift detection when AWS-managed CMKs or customer-managed CMKs are in use, this value must be configured.
  final pulumi.Input<String?>? kmsKeyId,

  /// Whether to enable an AWS-owned KMS CMK not in your account. Defaults to `true`. Setting to `false` without configuring `kmsKeyId` creates an AWS-managed CMK aliased to `aws/mq` in your account.
  final pulumi.Input<bool?>? useAwsOwnedKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kmsKeyId': ?kmsKeyId,
      'useAwsOwnedKey': ?useAwsOwnedKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kmsKeyId: pulumi.decodeOptionalInput(
        map['kmsKeyId'],
        pulumi.decodeString,
      ),
      useAwsOwnedKey: pulumi.decodeOptionalInput(
        map['useAwsOwnedKey'],
        pulumi.decodeBool,
      ),
    );
  }
}
