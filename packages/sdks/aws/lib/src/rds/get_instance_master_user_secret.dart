// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetInstanceMasterUserSecret({
  /// Amazon Web Services KMS key identifier that is used to encrypt the secret.
  required final pulumi.Input<String> kmsKeyId,

  /// ARN of the secret.
  required final pulumi.Input<String> secretArn,

  /// Status of the secret. Valid Values: `creating` | `active` | `rotating` | `impaired`.
  required final pulumi.Input<String> secretStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kmsKeyId': kmsKeyId,
      'secretArn': secretArn,
      'secretStatus': secretStatus,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kmsKeyId: pulumi.decodeInput(map['kmsKeyId'], pulumi.decodeString),
      secretArn: pulumi.decodeInput(map['secretArn'], pulumi.decodeString),
      secretStatus: pulumi.decodeInput(
        map['secretStatus'],
        pulumi.decodeString,
      ),
    );
  }
}
