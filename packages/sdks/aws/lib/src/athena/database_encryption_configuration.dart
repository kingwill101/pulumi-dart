// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DatabaseEncryptionConfiguration({
  /// Type of key; one of `SSE_S3`, `SSE_KMS`, `CSE_KMS`
  required final pulumi.Input<String> encryptionOption,

  /// KMS key ARN or ID; required for key types `SSE_KMS` and `CSE_KMS`.
  final pulumi.Input<String?>? kmsKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encryptionOption': encryptionOption,
      'kmsKey': ?kmsKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encryptionOption: pulumi.decodeInput(
        map['encryptionOption'],
        pulumi.decodeString,
      ),
      kmsKey: pulumi.decodeOptionalInput(map['kmsKey'], pulumi.decodeString),
    );
  }
}
