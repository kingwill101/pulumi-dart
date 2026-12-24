// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of MasterUserSecret
class const MasterUserSecretResponse({
  /// The AWS KMS key identifier that is used to encrypt the secret.
  final pulumi.Input<String?>? kmsKeyId,

  /// The Amazon Resource Name (ARN) of the secret.
  final pulumi.Input<String?>? secretArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'kmsKeyId': ?kmsKeyId, 'secretArn': ?secretArn};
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
    );
  }
}
