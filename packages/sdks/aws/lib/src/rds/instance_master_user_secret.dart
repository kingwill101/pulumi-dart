// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InstanceMasterUserSecret({
  /// ARN for the KMS encryption key. If creating an encrypted replica, set this to the destination KMS ARN.
  final pulumi.Input<String?>? kmsKeyId,

  /// ARN of the secret.
  final pulumi.Input<String?>? secretArn,

  /// Status of the secret. Valid Values: `creating` | `active` | `rotating` | `impaired`.
  final pulumi.Input<String?>? secretStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kmsKeyId': ?kmsKeyId,
      'secretArn': ?secretArn,
      'secretStatus': ?secretStatus,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kmsKeyId: pulumi.decodeOptionalInput(
        map['kmsKeyId'],
        pulumi.decodeString,
      ),
      secretArn: pulumi.decodeOptionalInput(
        map['secretArn'],
        pulumi.decodeString,
      ),
      secretStatus: pulumi.decodeOptionalInput(
        map['secretStatus'],
        pulumi.decodeString,
      ),
    );
  }
}
